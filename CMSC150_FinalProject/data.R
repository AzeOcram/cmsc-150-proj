#Collection of data needed

#1. Project Names
projectNames <- c(
  "Large Solar Park",
  "Small Solar Installations",
  "Wind Farm",
  "Gas-to-renewables conversion",
  "Boiler Retrofit",
  "Catalytic Converters for Buses",
  "Diesel Bus Replacement",
  "Traffic Signal/Flow Upgrade",
  "Low-Emission Stove Program",
  "Residential Insulation/Efficiency",
  "Industrial Scrubbers",
  "Waste Methane Capture System",
  "Landfill Gas-to-energy",
  "Reforestation (acre-package)",
  "Urban Tree Canopy Program (street trees)",
  "Industrial Energy Efficiency Retrofit",
  "Natural Gas Leak Repair",
  "Agricultural Methane Reduction",
  "Clean Cookstove & Fuel Switching (community scale)",
  "Rail Electrification",
  "EV Charging Infrastructure",
  "Biochar for soils (per project unit)",
  "Industrial VOC",
  "Heavy-Duty Truck Retrofit",
  "Port/Harbor Electrification",
  "Black Carbon reduction",
  "Wetlands restoration",
  "Household LPG conversion program",
  "Industrial process change",
  "Behavioral demand-reduction program"
)

#2. Cost of Projects
projectCosts <- c(
  4000, 1200, 3800, 3200, 1400, 2600, 5000, 1000, 180, 900,
  4200, 3600, 3400, 220, 300, 1600, 1800, 2800, 450, 6000,
  2200, 1400, 2600, 4200, 4800, 600, 1800, 700, 5000, 400
)

#3. Pollutant names
pollutantNames <- c(
  "CO2", "NOx", "SO2", "PM2.5", "CH4",
  "VOC", "CO", "NH3", "BC", "N2O"
)

#4. Pollution reduction matrix
# Each row i = project i
# Each column j = pollutant j
pollutants <- matrix(c(
  # CO2  NOx  SO2 PM25 CH4 VOC  CO  NH3 BC   N2O
  60,  0,   0,   0,   0,  0,   0,   0,  0,  0,        # 1
  18,  0,   0,   0,   0,  0,   0,   0,  0,  0,        # 2
  55,  0,   0,   0,   0,  0,   0,   0,  0,  0,        # 3
  25,  1, 0.2, 0.1, 1.5,0.5,  2, 0.05,0.01,0.3,       # 4
  20,0.9, 0.4, 0.2,0.1,0.05,1.2,0.02,0.01,0.05,       # 5
  30,2.8, 0.6, 0.8,  0,0.5,  5, 0.01,0.05,0.02,       # 6
  48,3.2, 0.9,   1,  0,0.7,  6, 0.02,0.08,0.03,       # 7
  12,0.6, 0.1, 0.4,0.05,0.2, 3, 0.02,0.02,0.01,       # 8
  2,0.02,0.01,0.7,  0,0.01,1.5,0.03, 0.2,   0,       # 9
  15,0.1,0.05,0.05,0.02,0.02,0.5,  0,   0,0.01,       # 10
  6,0.4,   6, 0.4,  0,0.1,0.6,0.01,0.01,  0,        # 11
  28,0.2, 0.1,0.05,  8,0.2,0.1,  0,   0,0.05,        # 12
  24,0.15,0.05,0.03,6.5,0.1,0.05, 0,   0,0.03,       # 13
  3.5,0.04,0.02,0.01,0.8,0.03,0.1,0.01,0.005,0.005,   # 14
  4.2,0.06,0.01,0.03,0.6,0.02,0.15,0.005,0.02,0.002,  # 15
  22,0.5, 0.3,0.15,0.2,0.1,   1,0.01,0.01,0.03,      # 16
  10,0.05,0.01,0.01,  4,0.02,0.02,  0,   0,0.01,      # 17
  8,0.02,0.01,0.02,7.2,0.05,0.02,0.1,   0,0.05,      # 18
  3.2,0.04,0.02,0.9, 0.1,0.02,  2,0.05,0.25,  0,       # 19
  80,  2, 0.4, 1.2,  0,0.6, 10,0.02,0.1,0.05,        # 20
  20,0.3,0.05,0.1,   0,0.05,0.5,0.01,0.01,0.01,      # 21
  6,0.01,  0,0.01,2.5,0.01,0.01,0.2,   0,0.02,      # 22
  2,0.01,  0,   0,  0, 6.5,0.1,  0,   0,  0,        # 23
  36,2.2,0.6,0.6,   0,0.3,4.2,0.01,0.04,0.02,        # 24
  28,1.9,0.8,0.7,   0,0.2,3.6,0.01,0.03,0.02,        # 25
  1.8,0.02,0.01,0.6,0.05,0.01,  1,0.02,0.9,   0,      # 26
  10,0.03,0.02,0.02,3.2,0.01,0.05,0.15,0.02,0.04,    # 27
  2.5,0.03,0.01,0.4,0.05,0.02,1.2,0.03,0.1,   0,      # 28
  3,0.02,0.01,  0,   0,  0,  0,  0,   0,1.5,        # 29
  9,0.4,0.05,0.05,0.01,0.3,2.5,0.01,0.01,0.01       # 30
), nrow = 30, byrow = TRUE)

#5. Target Reduction Vector
targets <- c(
  1000, # CO2
  35,   # NOx
  25,   # SO2
  20,   # PM2.5
  60,   # CH4
  45,   # VOC
  80,   # CO
  12,   # NH3
  6,    # BC
  10    # N2O
)

#6. Bounds [0,20] for all projects
upper_bounds <- 20

#7. Number of constraints
numConstraints <- length(targets)