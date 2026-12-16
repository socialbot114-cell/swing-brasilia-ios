#!/usr/bin/env python3
"""Valida o conteúdo offline do app Swing Brasília antes de enviar para CI/App Store."""
import json
import re
import plistlib
from pathlib import Path
from urllib.parse import urlparse

ROOT = Path(__file__).parents[1]
CATALOG_PATH = ROOT / "iosApp/Resources/Catalog/venues.json"
IMAGES_PATH = ROOT / "iosApp/Resources/Images"
APPICON_PATH = ROOT / "iosApp/Resources/Assets.xcassets/AppIcon.appiconset"
INFOPLIST_PATH = ROOT / "iosApp/Info.plist"
PRIVACY_PATH = ROOT / "iosApp/Resources/PrivacyInfo.xcprivacy"
CREDITS_PATH = ROOT / "docs/content/image-credits.json"

CATEGORIES = {"Casa liberal", "Motel e suíte", "Sex shop e boutique"}
THEMES = {"red", "ivory"}
SLUG_PATTERN = re.compile(r"^[a-z0-9]+(?:-[a-z0-9]+)*$")

REQUIRED_FIELDS = {
    "slug", "name", "region", "area", "category", "summary", "coordinates",
    "theme", "status", "updatedAt", "sourceLabel", "sourceUrl",
    "newcomerFriendly", "gallery", "editorialSignals", "notes",
}
OPTIONAL_FIELDS = {"logo", "featured"}
OFFICIAL_SOURCE_LABELS = {"Site oficial", "Instagram oficial"}
INSTAGRAM_HOSTS = {"instagram.com", "www.instagram.com"}
APPROVED_SOURCE_HOSTS = {
    "afrodithsexshop.com.br",
    "amordeluxo.com.br",
    "fantasydf.com.br",
    "funhaus.com.br",
    "insidesuites.com.br",
    "motelflamingodf.com.br",
    "omotel.com.br",
    "www.a2suites.com.br",
    "www.blissmoteldf.com.br",
    "www.dropsbrasilia.com.br",
    "www.erotikasexshop.com.br",
    "www.instagram.com",
    "www.magiadoamor.com.br",
    "www.motelcolorado.com.br",
    "www.motelparkway.com.br",
    "www.viasulmotel.com.br",
}
SEARCH_HOSTS = {
    "google.com", "www.google.com", "google.com.br", "www.google.com.br",
    "bing.com", "www.bing.com", "duckduckgo.com", "www.duckduckgo.com",
    "search.yahoo.com",
}


def require(condition, message):
    if not condition:
        raise AssertionError(message)


def require_text(value, label):
    require(isinstance(value, str) and value.strip() and value.strip() == value, f"{label} deve ser texto não vazio e sem espaços externos")


def load_catalog():
    require(CATALOG_PATH.is_file(), f"Catálogo ausente: {CATALOG_PATH}")
    try:
        data = json.loads(CATALOG_PATH.read_text(encoding="utf-8"))
    except json.JSONDecodeError as error:
        raise AssertionError(f"JSON inválido: {error}") from error
    require(isinstance(data, dict), "A raiz deve ser um objeto")
    require(data.get("version") == 1, "A raiz deve ter version 1")
    require(isinstance(data.get("venues"), list) and data["venues"], "venues deve ser uma lista não vazia")
    return data["venues"]


def validate_venue(venue, index, image_files, source_errors):
    label = f"venues[{index}]"
    require(isinstance(venue, dict), f"{label} deve ser um objeto")
    missing = REQUIRED_FIELDS - venue.keys()
    unknown = venue.keys() - REQUIRED_FIELDS - OPTIONAL_FIELDS
    require(not missing, f"{label} não contém: {sorted(missing)}")
    require(not unknown, f"{label} contém campos desconhecidos: {sorted(unknown)}")

    for field in ("slug", "name", "region", "area", "summary", "status", "updatedAt", "sourceLabel", "sourceUrl"):
        require_text(venue[field], f"{label}.{field}")
    parsed_source = urlparse(venue["sourceUrl"])
    require(parsed_source.scheme == "https" and parsed_source.hostname, f"{label}.sourceUrl deve usar HTTPS")
    source_host = parsed_source.hostname.lower()
    require(venue["sourceLabel"] in OFFICIAL_SOURCE_LABELS, f"{label}.sourceLabel deve identificar um site ou perfil oficial")
    if source_host in SEARCH_HOSTS:
        source_errors.append(f"{label} ({venue['name']}): URL de mecanismo de busca {venue['sourceUrl']}")
    elif source_host not in APPROVED_SOURCE_HOSTS:
        source_errors.append(f"{label} ({venue['name']}): host não revisado {source_host}")
    if venue["sourceLabel"] == "Instagram oficial":
        require(source_host in INSTAGRAM_HOSTS, f"{label}: Instagram oficial deve apontar para instagram.com")
    else:
        require(source_host not in INSTAGRAM_HOSTS, f"{label}: perfil de rede social deve usar o rótulo Instagram oficial")

    require(SLUG_PATTERN.fullmatch(venue["slug"]), f"{label}.slug deve ser um slug ASCII")
    require(venue["category"] in CATEGORIES, f"{label}.category inválida: {venue['category']!r}")
    require(venue["theme"] in THEMES, f"{label}.theme inválido: {venue['theme']!r}")
    require(isinstance(venue["newcomerFriendly"], bool), f"{label}.newcomerFriendly deve ser booleano")

    coord = venue["coordinates"]
    require(isinstance(coord, dict) and set(coord) == {"latitude", "longitude"}, f"{label}.coordinates deve conter latitude e longitude")
    require(isinstance(coord["latitude"], (int, float)) and isinstance(coord["longitude"], (int, float)), f"{label}.coordinates devem ser numéricas")
    require(-90 <= coord["latitude"] <= 90 and -180 <= coord["longitude"] <= 180, f"{label}.coordinates fora dos limites")

    require(isinstance(venue["gallery"], list) and venue["gallery"], f"{label}.gallery deve ser uma lista não vazia")
    require(isinstance(venue["editorialSignals"], list) and venue["editorialSignals"], f"{label}.editorialSignals deve ser uma lista não vazia")
    require(isinstance(venue["notes"], list) and venue["notes"], f"{label}.notes deve ser uma lista não vazia")

    referenced = list(venue["gallery"])
    if venue.get("logo"):
        referenced.append(venue["logo"])
    for filename in referenced:
        require(Path(filename).name == filename, f"{label} referencia caminho inválido: {filename!r}")
        require(filename in image_files, f"{label} referencia imagem inexistente: {filename}")

def validate_images():
    require(IMAGES_PATH.is_dir(), f"Diretório de imagens ausente: {IMAGES_PATH}")
    return {path.name for path in IMAGES_PATH.iterdir() if path.is_file()}


def validate_credits():
    require(CREDITS_PATH.is_file(), f"Créditos de imagens ausentes: {CREDITS_PATH}")
    credits = json.loads(CREDITS_PATH.read_text(encoding="utf-8"))
    require(credits.get("status") == "approved", "Créditos de imagens ainda não foram aprovados")
    for item in credits.get("items", []):
        image_id = item.get("id", "<sem id>")
        require(item.get("author"), f"Autor ausente para a imagem {image_id}")
        require(item.get("source"), f"Fonte ausente para a imagem {image_id}")
        require(item.get("license"), f"Licença ausente para a imagem {image_id}")
        require(item.get("reviewStatus") == "approved", f"Imagem não aprovada: {image_id}")


def validate_app_icon():
    require(APPICON_PATH.is_dir(), f"AppIcon ausente: {APPICON_PATH}")
    for size in (1024, 180, 120):
        require((APPICON_PATH / f"AppIcon-{size}.png").is_file(), f"AppIcon-{size}.png ausente")


def validate_plists():
    require(INFOPLIST_PATH.is_file(), f"Info.plist ausente: {INFOPLIST_PATH}")
    with open(INFOPLIST_PATH, "rb") as file:
        plistlib.load(file)

    require(PRIVACY_PATH.is_file(), f"PrivacyInfo.xcprivacy ausente: {PRIVACY_PATH}")
    with open(PRIVACY_PATH, "rb") as file:
        privacy = plistlib.load(file)
    require(privacy.get("NSPrivacyTracking") is False, "NSPrivacyTracking deve ser false")
    require(privacy.get("NSPrivacyCollectedDataTypes") == [], "Não deve haver dados coletados")


def main():
    venues = load_catalog()
    image_files = validate_images()
    validate_credits()
    validate_app_icon()
    validate_plists()

    seen_slugs = set()
    seen_names = set()
    source_errors = []
    for index, venue in enumerate(venues):
        validate_venue(venue, index, image_files, source_errors)
        require(venue["slug"] not in seen_slugs, f"Slug duplicado: {venue['slug']}")
        require(venue["name"].casefold() not in seen_names, f"Nome duplicado: {venue['name']}")
        seen_slugs.add(venue["slug"])
        seen_names.add(venue["name"].casefold())

    require(
        not source_errors,
        "sourceUrl deve apontar para um host oficial previamente revisado:\n- "
        + "\n- ".join(source_errors),
    )

    houses = sum(1 for v in venues if v["category"] == "Casa liberal")
    motels = sum(1 for v in venues if v["category"] == "Motel e suíte")
    shops = sum(1 for v in venues if v["category"] == "Sex shop e boutique")
    print(f"Conteúdo válido: {len(venues)} locais ({houses} casas, {motels} motéis, {shops} sex shops), {len(image_files)} imagens")
    print("Todos os checks passaram.")


if __name__ == "__main__":
    main()
