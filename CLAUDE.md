# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Overview

This is a **plant research data repository** for the YourEden hydroponic growing system. It contains comprehensive growth stage data, nutrient requirements, light specifications, and lifecycle information for 12 plant varieties to support an intelligent task reminder service.

## Repository Structure

```
plant-info/
├── md/                              # Research documentation
│   ├── README.md                    # Project overview and deliverables
│   ├── plant-research-spec.md       # Research methodology and requirements
│   ├── comprehensive-plant-data.md  # ~85KB detailed growth data for all 12 plants
│   ├── references.md                # Annotated bibliography (40+ sources)
│   └── image-collection-guide.md    # Image gathering strategy
├── plantinfo/                       # Structured JSON data files
│   ├── plantInfo.json              # Master plant list (12 varieties)
│   ├── pt0-detailed-info.json      # Detailed growth data per plant (pt0-pt11)
│   └── plantinfo-coverage.md       # Data coverage documentation
├── images/                          # Plant growth stage images
│   ├── DOWNLOAD-ALL-IMAGES.sh      # Image download script
│   ├── IMAGE-COLLECTION-STATUS.md  # Image collection progress
│   └── pt0-patio-aubergine/        # Subdirectories per plant (pt0-pt11)
└── references/                      # Optional downloaded research papers
```

## Plant Database

The repository tracks **12 plant varieties** with IDs pt0-pt11:

**Fruit/Vegetables (5):**
- pt0: Patio Aubergine
- pt2: Cherry Tomatoes
- pt3: Yellow Bell Pepper
- pt4: Alpine Strawberry

**Herbs (1):**
- pt1: Greek Basil

**Leafy Greens (6):**
- pt5: Red Frilly Mustard
- pt6: Cos Lettuce
- pt7: Arrow Head Lettuce
- pt8: Green Frilly Mustard
- pt9: Lolla Rossa
- pt10: Lolla Bionda
- pt11: Cos Lettuce 2

## Data Structure

### JSON Schema

Each plant has two data representations:

**1. Master List (`plantinfo/plantInfo.json`):**
```json
{
  "id": "pt0",
  "name": "Patio Aubergine",
  "imageRef": "baubergine",
  "description": "Small, patio aubergine",
  "catagory": "Fruit/Veg",
  "fulltext": "Small, patio aubergine"
}
```

**2. Detailed Growth Data (`plantinfo/pt{0-11}-detailed-info.json`):**
```json
{
  "id": "pt0",
  "name": "Patio Aubergine",
  "timeToGermination": { "min": 7, "typ": 10, "max": 14 },
  "timeToHarvest": { "min": 100, "typ": 110, "max": 120 },
  "needsPollination": true,
  "requiresPruning": false,
  "growthByTime": [[days, height_cm], ...],
  "growthStages": {
    "stageGermination": { "typ": { "days": 10, "height": 1 } },
    "stageNurseryExit": { "typ": { "days": 38, "height": 8 } },
    "stageHarvestReady": { "typ": { "days": 110, "height": 70 } }
  }
}
```

### Growth Stage Schema

Each plant has defined growth stages with timing and height data:
- `stageGermination`
- `stageFirstTrueLeaves`
- `stageSeedling`
- `stageNurseryExit` (critical: 8cm height threshold)
- `stageTransplantReady`
- `stageEarlyVegetative`
- `stageMatureVegetative`
- `stageFlowering` (fruiting plants only)
- `stageHarvestReady`

## YourEden System Parameters

**Physical Constraints:**
- Nursery maximum height: **8cm** (critical threshold for plant movement)
- Tray layers: Variable height capacity from 20cm to 100cm
- System: Hydroponic with controlled nutrients and lighting

**Key Thresholds:**
- Nursery exit at 8cm height
- Layer assignments based on mature height:
  - 20-40cm layer: Leafy greens, alpine strawberry
  - 40-60cm layer: Basil, juvenile peppers/tomatoes
  - 60-100cm layer: Mature fruiting crops

## Research Data Quality

**High Confidence:**
- Germination times
- Days to harvest
- pH/EC/PPM ranges
- General PPFD/DLI requirements
- Hydroponic vs soil comparisons

**Moderate Confidence:**
- Week-by-week height progression
- Variety-specific details

**Requires Empirical Validation:**
- Plant removal timing (system-dependent)
- Exact heights at specific milestones
- YourEden-specific performance

## Key Research Findings

**Hydroponic Growth Advantages:**
- Leafy greens: 40-50% faster growth, 11x higher yields
- Herbs (basil): 25-50% faster, 3x yield
- Fruiting crops: 30-50% faster, 3-30x yield
- Overall: Harvest times reduced by 20-60 days vs soil

**Pollination Requirements:**
- Hand pollination needed: Aubergine, Alpine Strawberry (indoors)
- Self-pollinating: Tomatoes, Peppers (minimal assistance)
- Not applicable: Leafy greens, herbs (harvested pre-flowering)

**Light Requirements Range:**
- Seedlings: 80-300 μmol/m²/s
- Leafy greens: 150-300 μmol/m²/s
- Herbs: 180-500 μmol/m²/s
- Fruiting crops: 400-800 μmol/m²/s

**Nutrient Requirements Range:**
- Leafy greens: EC 1.2-1.8 mS/cm
- Herbs: EC 1.0-1.6 mS/cm
- Fruiting crops: EC 2.0-3.5 mS/cm (increases with maturity)

## Working with This Repository

### Adding New Plant Data

1. Add entry to `plantinfo/plantInfo.json` with next available ID (pt12+)
2. Create detailed file `plantinfo/pt{N}-detailed-info.json` using existing schema
3. Update `md/comprehensive-plant-data.md` with full research data
4. Create image subdirectory `images/pt{N}-plant-name/`
5. Add references to `md/references.md`

### Updating Existing Plant Data

1. JSON files in `plantinfo/` are the canonical structured data
2. Markdown files in `md/` contain detailed research and context
3. Keep both synchronized when making updates
4. Document data sources in `md/references.md`

### Image Management

- Images organized by plant variety in `images/pt{N}-plant-name/`
- Each directory should contain `sources.txt` with attribution
- Download script available: `images/DOWNLOAD-ALL-IMAGES.sh`
- Track progress in `images/IMAGE-COLLECTION-STATUS.md`

### Data Validation

When adding or updating data:
- Cross-reference multiple sources (documented in `md/references.md`)
- Provide min/typ/max ranges for variable parameters
- Document confidence level in `md/comprehensive-plant-data.md`
- Note gaps and assumptions explicitly
- Compare hydroponic vs soil-based growing data

## Common Tasks

**View plant overview:**
```bash
cat plantinfo/plantInfo.json
```

**View detailed growth data for a plant:**
```bash
cat plantinfo/pt0-detailed-info.json  # Replace pt0 with desired plant ID
```

**Download collected plant images:**
```bash
cd images/
./DOWNLOAD-ALL-IMAGES.sh
```

**Search for specific plant data in markdown:**
```bash
grep -r "Patio Aubergine" md/
```

## Important Notes

- **Plant ID Format:** Always use lowercase "pt" + number (e.g., pt0, pt1, pt11)
- **Height Units:** All heights in centimeters (cm)
- **Temperature:** Celsius preferred, Fahrenheit in parentheses
- **Time Units:** Days from seed/transplant
- **Typo in JSON:** Note "catagory" instead of "category" in plantInfo.json (maintain consistency)
- **Hydroponic Focus:** Primary data is for hydroponic systems; soil data included for comparison
- **8cm Threshold:** The nursery exit height is a critical system constraint

## Future Integration

This research supports development of:
- Task reminder service for plant care
- Automated movement notifications (nursery → layers)
- Pollination timing alerts
- Harvest window notifications
- Growth stage tracking
- Environmental parameter optimization
- Machine learning models for personalized recommendations
