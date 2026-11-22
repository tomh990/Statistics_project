
library(WDI)

options(timeout = 1800)

# Choose the indicators (each has a code)
my_indicators <- c(
  gdp_per_capita   = "NY.GDP.PCAP.PP.KD",    # GDP per capita (PPP, constant $)
  life_expectancy  = "SP.DYN.LE00.IN",       # Life expectancy at birth
  infant_mortality = "SP.DYN.IMRT.IN",       # Infant deaths per 1,000 births
  internet_users   = "IT.NET.USER.ZS",       # % of population using internet
  unemployment     = "SL.UEM.TOTL.ZS",       # Unemployment rate
  urban_population = "SP.URB.TOTL.IN.ZS",    # % living in cities
  health_spending  = "SH.XPD.CHEX.GD.ZS",    # Health spending, % of GDP
  inflation        = "FP.CPI.TOTL.ZG",       # Inflation rate
  corruption       = "CC.EST",               # Control of corruption (governance)
  rule_of_law      = "RL.EST"                # Rule of law (governance)
)

additional_indicators <- c(
  # Economy and inequality
  gdp_per_capita_growth              = "NY.GDP.PCAP.KD.ZG",
  household_consumption_share        = "NE.CON.PRVT.ZS",
  gross_capital_formation_share      = "NE.GDI.TOTL.ZS",
  government_consumption_share       = "NE.CON.GOVT.ZS",
  trade_openness                     = "NE.TRD.GNFS.ZS",
  net_fdi_inflows_share              = "BX.KLT.DINV.WD.GD.ZS",
  private_sector_credit_share        = "FS.AST.PRVT.GD.ZS",
  gini                               = "SI.POV.GINI",
  remittances_received_share         = "BX.TRF.PWKR.DT.GD.ZS",
  manufacturing_share                = "NV.IND.MANF.ZS",
  
  # Labour market
  labour_force_participation         = "SL.TLF.CACT.ZS",
  female_labour_participation        = "SL.TLF.CACT.FE.ZS",
  youth_unemployment                 = "SL.UEM.1524.ZS",
  vulnerable_employment              = "SL.EMP.VULN.ZS",
  wage_and_salaried_employment       = "SL.EMP.WORK.ZS",
  services_employment                = "SL.SRV.EMPL.ZS",
  agriculture_employment             = "SL.AGR.EMPL.ZS",
  gdp_per_person_employed            = "SL.GDP.PCAP.EM.KD",
  employers_share                    = "SL.EMP.MPYR.ZS",
  youth_labour_participation         = "SL.TLF.ACTI.1524.ZS",
  
  # Health and demography
  maternal_mortality                 = "SH.STA.MMRT",
  fertility_rate                     = "SP.DYN.TFRT.IN",
  adolescent_fertility               = "SP.ADO.TFRT",
  population_65_plus_share           = "SP.POP.65UP.TO.ZS",
  population_under_15_share          = "SP.POP.0014.TO.ZS",
  population_growth                  = "SP.POP.GROW",
  population_density                 = "EN.POP.DNST",
  measles_immunisation               = "SH.IMM.MEAS",
  out_of_pocket_health_spending_share = "SH.XPD.OOPC.CH.ZS",
  physicians_per_1000                = "SH.MED.PHYS.ZS",
  
  # Infrastructure and environment
  electricity_access                 = "EG.ELC.ACCS.ZS",
  clean_cooking_access               = "EG.CFT.ACCS.ZS",
  basic_drinking_water_access        = "SH.H2O.BASW.ZS",
  basic_sanitation_access            = "SH.STA.BASS.ZS",
  mobile_subscriptions_per_100       = "IT.CEL.SETS.P2",
  broadband_subscriptions_per_100    = "IT.NET.BBND.P2",
  pm25_exposure                      = "EN.ATM.PM25.MC.M3",
  co2_per_capita                     = "EN.GHG.CO2.PC.CE.AR5",
  renewable_energy_share             = "EG.FEC.RNEW.ZS",
  forest_area_share                  = "AG.LND.FRST.ZS",
  
  # Education, safety and migration
  primary_completion                 = "SE.PRM.CMPT.ZS",
  lower_secondary_completion         = "SE.SEC.CMPT.LO.ZS",
  gross_tertiary_enrolment           = "SE.TER.ENRR",
  gross_secondary_enrolment          = "SE.SEC.ENRR",
  secondary_enrolment_gender_parity  = "SE.ENR.SECO.FM.ZS",
  education_spending_share           = "SE.XPD.TOTL.GD.ZS",
  homicide_rate                      = "VC.IHR.PSRC.P5",
  road_traffic_mortality             = "SH.STA.TRAF.P5",
  net_migration                      = "SM.POP.NETM",
  suicide_mortality                  = "SH.STA.SUIC.P5"
)

my_indicators <- c(my_indicators, additional_indicators)

# Download for all countries, 2011 to 2024

years <- seq(2011, 2024)
# Change to match your happiness data
by_year <- setNames(vector("list", length(years)), years)

for (yr in years) {
  message("Downloading ", yr)
  
  by_year[as.character(yr)] <- list(
    tryCatch(
      WDI::WDI(
        country = "all",
        indicator = my_indicators,
        start = yr,
        end = yr,
        extra = TRUE
      ),
      error = function(e) {
        message("Failed for ", yr, ": ", conditionMessage(e))
        NULL
      }
    )
  )
}

econ <- dplyr::bind_rows(by_year)
failed_years <- years[vapply(by_year, is.null, logical(1))]
failed_years

# Retrying the failed years

retry <- tryCatch(
  withCallingHandlers(
    WDI::WDI(
      country = "all",
      indicator = my_indicators,
      start = 2016,
      end = 2017,
      extra = TRUE
    ),
    warning = function(w) {
      message("WDI warning: ", conditionMessage(w))
      invokeRestart("muffleWarning")
    }
  ),
  error = function(e) e
)

if (inherits(retry, "error")) {
  message("WDI error: ", conditionMessage(retry))
} else {
  for (yr in intersect(failed_years, 2016:2017)) {
    year_data <- retry[retry$year %in% yr, , drop = FALSE]
    if (nrow(year_data) > 0L) {
      by_year[[as.character(yr)]] <- year_data
    }
  }
  
  econ <- dplyr::bind_rows(by_year)
  failed_years <- years[vapply(by_year, is.null, logical(1))]
  
  print(table(factor(econ$year, levels = 2016:2017)))
  print(setdiff(names(my_indicators), names(retry)))
}

# Save

saveRDS(econ, "raw_dataset.R")
