# Plant Research Specification
## YourEden Task Reminder Service - Growth Data Collection

### Project Overview
This document outlines the comprehensive research requirements for implementing a task reminder service that helps YourEden users maintain optimal growing conditions and perform timely maintenance tasks for their hydroponic garden system.

---

## Objective
Collect detailed growth stage data for all plant varieties in the YourEden plant database to enable automated task reminders for:
- **Move Plants**: Optimize plant location based on growth stage and height
- **Remove Plant**: Recommend removal timing based on plant lifecycle
- **Pollinate**: Advise when and how to pollinate specific varieties
- **Harvest**: Guide optimal harvest timing and techniques
- **Growth Stage Notes**: Provide informational guidance at each stage

---

## System Parameters

### Physical Constraints
- **Nursery**: 8cm maximum growth height
- **Tray Layers**: Variable height capacity from 20cm to 100cm
- **Growth Medium**: Hydroponic system with controlled nutrients and lighting

### Environmental Variables
- Light intensity (adjustable)
- Nutrient solution strength (adjustable)
- Growth location (nursery → layer placement based on height)

---

## Data Collection Requirements

### For Each Plant Variety (12 total plants)

#### 1. Growth Timeline Data
**Collect data for BOTH hydroponic AND soil-based growing systems**

- **Germination Phase**
  - Germination conditions (temperature, humidity, light requirements)
  - Time to germination (days) - hydroponic vs soil comparison
  - Time from germination to 4cm height - both systems
  - Time from germination to 8cm height (nursery threshold) - both systems

- **Vegetative Growth Stages**
  - Age-to-height relationship (weekly measurements preferred) - both systems
  - Time to reach 20cm, 40cm, 60cm, 80cm, 100cm (as applicable) - both systems
  - Expected mature plant height - both systems
  - Growth rate patterns (exponential, linear, etc.) - both systems
  - **Growth rate differential**: Document percentage difference in growth speed between hydroponic and soil systems

- **Reproductive Stage** (for fruiting/flowering plants)
  - Days to flowering - both systems
  - Pollination requirements (self-pollinating, hand-pollination needed, etc.)
  - Pollination techniques and timing
  - Days from pollination to harvest - both systems

#### 2. Light Requirements by Growth Stage
- Germination light intensity (μmol/m²/s or lux)
- Seedling/early vegetative light intensity
- Mature vegetative light intensity
- Flowering/fruiting light intensity
- Photoperiod requirements (hours of light per day)

#### 3. Nutrient Requirements by Growth Stage
- Germination nutrient strength (EC/ppm)
- Seedling nutrient strength
- Vegetative growth nutrient strength
- Flowering/fruiting nutrient strength
- NPK ratio preferences by stage
- Micronutrient requirements

#### 4. Harvest Information
- Days to first harvest - both hydroponic and soil systems
- Harvest indicators (visual cues, size, color)
- Harvest techniques (cut and come again, single harvest, continuous harvest)
- Multiple harvest cycles (if applicable)
- Yield differences between hydroponic and soil systems (if data available)

#### 5. Plant Removal Timing
- Expected productive lifespan in hydroponic system
- Signs of declining productivity
- Recommended removal triggers (age, disease susceptibility, reduced yield)

#### 6. Visual Documentation
**Images can be from either hydroponic or soil-based systems**

- Images of each distinct growth stage:
  - Seeds/germination
  - Seedling (2-4 true leaves)
  - Early vegetative
  - Mid vegetative
  - Mature vegetative
  - Flowering (if applicable)
  - Early fruiting (if applicable)
  - Harvest-ready stage
  - Multiple stages showing height progression
- Note the growing system (hydroponic/soil) for each image when known

---

## Plant Database (12 Varieties)

1. **Patio Aubergine** (pt0) - Fruit/Veg
2. **Greek Basil** (pt1) - Herb
3. **Cherry Tomatoes** (pt2) - Fruit/Veg
4. **Yellow Bell Pepper** (pt3) - Fruit/Veg
5. **Alpine Strawberry** (pt4) - Fruit/Veg
6. **Red Frilly Mustard** (pt5) - Leafy Green
7. **Cos Lettuce** (pt6) - Leafy Green
8. **Arrow Head Lettuce** (pt7) - Leafy Green
9. **Green Frilly Mustard** (pt8) - Leafy Green
10. **Lolla Rossa** (pt9) - Leafy Green
11. **Lolla Bionda** (pt10) - Leafy Green
12. **Cos Lettuce 2** (pt11) - Leafy Green

---

## Deliverables

### 1. Comprehensive Data Table
A master table containing all collected data points for each plant variety, including:
- Timeline metrics (germination, growth milestones, harvest) - **separate columns for hydroponic and soil data**
- Height progression by age - **both systems**
- Growth rate differentials between systems (percentage faster/slower)
- Light intensity requirements by stage
- Nutrient strength requirements by stage
- Pollination requirements
- Harvest guidelines - **both systems**
- Removal recommendations
- Comparative analysis notes on hydroponic vs soil performance

### 2. Reference Documentation
Individual reference documents for each plant variety containing:
- Annotated list of sources with descriptions of why each was selected
- Key insights from each source
- Conflicting information noted and resolved
- Hydroponic-specific guidance where available
- Soil-based growing data for comparison
- Documented studies or data on growth rate differences between systems

### 3. Image Library
Organized collection of growth stage images stored in `plant-info/images/` with:
- Subdirectories by plant variety
- Images labeled by growth stage
- Source attribution for each image
- Clear visual progression showing height changes

### 4. Data Validation Notes
Documentation of:
- Data gaps where information wasn't readily available
- Assumptions made (especially for removal timing in hydroponic systems)
- Recommendations for future empirical data collection
- Variations between sources and chosen values with justification
- **Comparative analysis**: Documented differences in growth rates between hydroponic and soil systems for each plant
- General trends in hydroponic vs soil performance (faster growth, shorter time to harvest, height differences, etc.)

---

## Research Approach

### Priority Information
1. **Critical**: Germination conditions, height-by-age data, harvest timing
2. **High Priority**: Light and nutrient requirements by stage, pollination needs
3. **Important**: Visual growth stage documentation, removal timing
4. **Nice to Have**: Specific cultivar variations, advanced optimization techniques

### Source Quality Criteria
- Hydroponic growing guides (highest priority for primary data)
- University extension publications (both hydroponic and soil-based)
- Commercial hydroponic grower resources
- Botanical databases
- Scientific papers on plant growth and comparative studies
- Reputable gardening sources with measurements (both systems)
- **Comparative studies**: Research papers or articles comparing hydroponic vs soil growth rates

### Data Collection Strategy
**Collect data from BOTH growing systems:**
- **Hydroponic data**: Primary focus for YourEden system implementation
- **Soil-based data**: For comparison and to fill gaps where hydroponic data is unavailable
- **Comparative data**: Actively search for studies documenting growth rate differences
- **Images**: Accept from either system, noting the source when known

### Expected Growth System Differences
Research and document these common variations:
- Hydroponic systems typically show 20-50% faster growth rates
- Time to harvest often reduced in hydroponic systems
- Plant heights may differ between systems
- Nutrient uptake efficiency differences
- Water stress impact variations
- Disease susceptibility differences

---

## Expected Outcomes

This research will enable the task reminder service to:
1. Automatically suggest when to move plants between nursery and tray layers based on actual height
2. Provide timely pollination reminders with technique guidance
3. Alert users to optimal harvest windows
4. Recommend plant removal based on age and productivity lifecycle
5. Offer growth stage notes to help users understand what to expect
6. Optimize light and nutrient settings for each growth phase

---

## Notes on Implementation

The collected data will be structured to support:
- Database schema for plant growth stage metadata
- Rule-based task generation system
- User notification/reminder system
- Integration with existing plant tracking in the YourEden system
- Future machine learning models for personalized recommendations based on actual user data

---

**Document Version**: 1.1
**Created**: 2025-11-21
**Updated**: 2025-11-21
**Status**: Research specification ready for execution

### Revision History
- **v1.1**: Added requirement to collect both hydroponic and soil-based growth data for comparison; added comparative analysis requirements; expanded to include growth rate differential research
- **v1.0**: Initial specification
