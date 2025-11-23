#!/bin/bash
# Master Download Script for All Plant Images
# YourEden Plant Research Project
# Created: 2025-11-21

echo "================================================"
echo "YourEden Plant Images - Master Download Script"
echo "================================================"
echo ""

# Color codes for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Track statistics
TOTAL_IMAGES=0
DOWNLOADED=0
FAILED=0

download_image() {
    local url=$1
    local output=$2
    local description=$3

    TOTAL_IMAGES=$((TOTAL_IMAGES + 1))

    echo -n "Downloading: $description... "

    if wget -q -O "$output" "$url" 2>/dev/null; then
        echo -e "${GREEN}✓${NC}"
        DOWNLOADED=$((DOWNLOADED + 1))
    else
        echo -e "${RED}✗${NC}"
        FAILED=$((FAILED + 1))
        rm -f "$output" 2>/dev/null
    fi
}

# Navigate to images directory
cd "$(dirname "$0")"

echo -e "${YELLOW}Starting download of all plant images...${NC}"
echo ""

# ====================
# PATIO AUBERGINE (pt0)
# ====================
echo "=== Patio Aubergine (pt0) ==="
cd pt0-patio-aubergine

download_image "https://geekygreenhouse.com/wp-content/uploads/2024/10/Eggplant-plant-stages.jpg" \
    "01-header-overview.jpg" "Overview"

download_image "https://geekygreenhouse.com/wp-content/uploads/2024/10/Eggplant-plant-in-raised-bed-sm.jpg" \
    "02-seedling-transplanted.jpg" "Seedling transplanted"

download_image "https://geekygreenhouse.com/wp-content/uploads/2024/10/Young-Eggplant-plant-sm.jpg" \
    "03-young-vegetative.jpg" "Young vegetative"

download_image "https://geekygreenhouse.com/wp-content/uploads/2022/12/Eggplant-flower.jpeg" \
    "04-flowering.jpg" "Flowering"

download_image "https://geekygreenhouse.com/wp-content/uploads/2022/12/Eggplant-with-early-fruits.jpeg" \
    "05-early-fruiting.jpg" "Early fruiting"

download_image "https://geekygreenhouse.com/wp-content/uploads/2022/12/Small-early-eggplant-fruit-on-plant.jpeg" \
    "06-fruit-developing.jpg" "Fruit developing"

download_image "https://geekygreenhouse.com/wp-content/uploads/2022/12/Eggplant-growing-on-plant.jpeg" \
    "07-harvest-ready.jpg" "Harvest ready"

download_image "https://geekygreenhouse.com/wp-content/uploads/2022/12/Overripe-eggplant.jpeg" \
    "08-overripe.jpg" "Overripe"

cd ..
echo ""

# ====================
# GREEK BASIL (pt1)
# ====================
echo "=== Greek Basil (pt1) ==="
cd pt1-greek-basil

download_image "https://thegrow.net/wp-content/uploads/2024/03/basil-sprouts-have-sprouted-in-the-ground-.jpg" \
    "01-sprouts-germination.jpg" "Germination"

download_image "https://thegrow.net/wp-content/uploads/2024/03/basil-seedlings-growing-in-pots.jpg" \
    "02-seedlings-in-pots.jpg" "Seedlings in pots"

download_image "https://thegrow.net/wp-content/uploads/2024/03/close-up-picture-of-organic-basil-seedlings-selective-focus-.jpg" \
    "03-seedlings-closeup.jpg" "Seedlings closeup"

download_image "https://thegrow.net/wp-content/uploads/2024/03/young-basil-grows-in-vegetable-garden-close-up-.jpg" \
    "04-young-vegetative.jpg" "Young vegetative"

download_image "https://thegrow.net/wp-content/uploads/2024/03/sweet-basil-green-plants-with-flowers-growing-texture.jpg" \
    "05-flowering-stage.jpg" "Flowering stage"

download_image "https://thegrow.net/wp-content/uploads/2024/03/harvesting-basil.jpg" \
    "06-harvesting.jpg" "Harvesting"

cd ..
echo ""

# ====================
# CHERRY TOMATOES (pt2)
# ====================
echo "=== Cherry Tomatoes (pt2) ==="
cd pt2-cherry-tomatoes

download_image "https://thegardeningfix.com/wp-content/uploads/2023/11/Cherry-Tomato-Growth-Stages.jpg" \
    "01-overview.jpg" "Growth stages overview"

cd ..
echo ""

# ====================
# YELLOW BELL PEPPER (pt3)
# ====================
echo "=== Yellow Bell Pepper (pt3) ==="
cd pt3-yellow-bell-pepper

download_image "https://peppergeek.com/wp-content/uploads/2023/04/bell-pepper-plant-growing-stages.jpg" \
    "01-header-overview.jpg" "Overview"

download_image "https://peppergeek.com/wp-content/uploads/2023/04/Bell-pepper-seedlings-in-pot.jpeg" \
    "02-seedlings-in-pot.jpg" "Seedlings"

download_image "https://peppergeek.com/wp-content/uploads/2023/04/Bell-pepper-growth-stage.jpg" \
    "03-young-plant.jpg" "Young plant"

download_image "https://peppergeek.com/wp-content/uploads/2023/04/Pepper-garden-in-July.jpg" \
    "04-garden-maturing.jpg" "Garden maturing"

download_image "https://peppergeek.com/wp-content/uploads/2020/05/flowers2.jpg" \
    "05-early-fruits-removal.jpg" "Early fruits"

download_image "https://peppergeek.com/wp-content/uploads/2021/06/Scotch-bonnet-flowers-2.jpg" \
    "06-flowers-opening.jpg" "Flowers opening"

download_image "https://peppergeek.com/wp-content/uploads/2019/09/090107.jpg" \
    "07-green-peppers-forming.jpg" "Green peppers forming"

download_image "https://peppergeek.com/wp-content/uploads/2022/10/Two-green-bell-peppers-held-in-hand.jpeg" \
    "08-mature-green-peppers.jpg" "Mature green peppers"

download_image "https://peppergeek.com/wp-content/uploads/2023/01/Green-and-red-bell-peppers.jpeg" \
    "09-color-progression.jpg" "Color progression"

download_image "https://peppergeek.com/wp-content/uploads/2023/01/Red-bell-pepper-on-plant.jpeg" \
    "10-ripe-on-plant.jpg" "Ripe on plant"

cd ..
echo ""

# ====================
# ALPINE STRAWBERRY (pt4)
# ====================
echo "=== Alpine Strawberry (pt4) ==="
cd pt4-alpine-strawberry

download_image "https://www.epicgardening.com/wp-content/uploads/2021/03/A-shot-of-several-red-colored-fruits-called-the-alpine-strawberries.jpg" \
    "01-multiple-ripe-fruits.jpg" "Multiple ripe fruits"

download_image "https://www.epicgardening.com/wp-content/uploads/2021/03/A-close-up-shot-of-a-red-colored-fruit-alongside-its-leaves-and-white-flower-in-a-well-lit-area-outdoors.jpg" \
    "02-fruit-flower-leaves.jpg" "Fruit, flower, leaves"

download_image "https://www.epicgardening.com/wp-content/uploads/2021/03/A-shot-of-several-developing-small-red-fruits-and-its-leaves-outdoors.jpg" \
    "03-developing-fruits.jpg" "Developing fruits"

download_image "https://www.epicgardening.com/wp-content/uploads/2021/03/A-close-up-shot-of-developing-small-fruits-of-a-plant-in-a-well-lit-area-outdoors.jpg" \
    "04-immature-berries-closeup.jpg" "Immature berries"

download_image "https://www.epicgardening.com/wp-content/uploads/2021/03/A-shot-of-a-container-with-a-developing-perennial-in-a-well-lit-area-outdoors.jpg" \
    "05-seedling-in-container.jpg" "Seedling in container"

download_image "https://www.epicgardening.com/wp-content/uploads/2021/03/A-shot-of-developing-fruits-of-a-plant-basking-in-bright-sunlight-outdoors.jpg" \
    "06-fruits-in-sunlight.jpg" "Fruits in sunlight"

cd ..
echo ""

# ====================
# COS LETTUCE (pt6)
# ====================
echo "=== Cos Lettuce (pt6) ==="
cd pt6-cos-lettuce

download_image "http://botanicvista.com/wp-content/uploads/2024/07/romain-lettuce-infoo_11zon.jpg" \
    "01-infographic-all-stages.jpg" "Infographic all stages"

download_image "http://botanicvista.com/wp-content/uploads/2024/07/germination-stage_11zon-4-1.jpg" \
    "02-germination-stage.jpg" "Germination"

download_image "http://botanicvista.com/wp-content/uploads/2024/07/seedling-stage_11zon-1-1.jpg" \
    "03-seedling-stage.jpg" "Seedling"

download_image "http://botanicvista.com/wp-content/uploads/2024/07/vegetative_11zon.jpg" \
    "04-vegetative-stage.jpg" "Vegetative"

download_image "http://botanicvista.com/wp-content/uploads/2024/07/Heading-Stage-2_11zon.jpg" \
    "05-heading-stage.jpg" "Heading"

download_image "http://botanicvista.com/wp-content/uploads/2024/07/harvesting-stage_11zon-2.jpg" \
    "06-harvesting-stage.jpg" "Harvesting"

download_image "https://botanicvista.com/wp-content/uploads/2024/07/feature-img-22_11zon-1200x900.jpg" \
    "07-feature-image.jpg" "Feature image"

cd ..
echo ""

# ====================
# Summary and other varieties
# ====================
echo "=== Other Varieties (pt5, pt7, pt8, pt9, pt10, pt11) ==="
echo -e "${YELLOW}Note: Remaining varieties need variety-specific images.${NC}"
echo "  - pt5: Red Frilly Mustard"
echo "  - pt7: Arrow Head Lettuce"
echo "  - pt8: Green Frilly Mustard"
echo "  - pt9: Lolla Rossa"
echo "  - pt10: Lolla Bionda"
echo "  - pt11: Cos Lettuce 2 (use pt6 images)"
echo "See individual sources.txt files for search guidance."
echo ""

# ====================
# Final Summary
# ====================
echo "================================================"
echo "Download Summary"
echo "================================================"
echo -e "Total images attempted: ${YELLOW}$TOTAL_IMAGES${NC}"
echo -e "Successfully downloaded: ${GREEN}$DOWNLOADED${NC}"
echo -e "Failed downloads: ${RED}$FAILED${NC}"
echo ""

if [ $FAILED -eq 0 ]; then
    echo -e "${GREEN}✓ All images downloaded successfully!${NC}"
else
    echo -e "${YELLOW}⚠ Some downloads failed. Check individual sources.txt files.${NC}"
fi

echo ""
echo "Next steps:"
echo "1. Review downloaded images for quality"
echo "2. Search for missing variety-specific images"
echo "3. Photograph your YourEden plants for missing stages"
echo "4. Update image-collection-guide.md with progress"
echo ""
echo "Image collection status saved in: IMAGE-COLLECTION-STATUS.md"
echo "================================================"
