my_indicators <- c(
  # Income and economic conditions
  gdp_per_capita                       = "NY.GDP.PCAP.PP.KD",
  gdp_per_capita_growth                = "NY.GDP.PCAP.KD.ZG",
  inflation                            = "FP.CPI.TOTL.ZG",
  gdp_deflator_inflation               = "NY.GDP.DEFL.KD.ZG",
  terms_of_trade                       = "TT.PRI.MRCH.XD.WD",
  merchandise_export_volume            = "TX.QTY.MRCH.XD.WD",
  trade_share_gdp                      = "NE.TRD.GNFS.ZS",
  current_account_share_gdp            = "BN.CAB.XOKA.GD.ZS",
  fdi_inflows_share_gdp                = "BX.KLT.DINV.WD.GD.ZS",
  remittances_share_gdp                = "BX.TRF.PWKR.DT.GD.ZS",
  household_consumption_share_gdp      = "NE.CON.PRVT.ZS",
  government_consumption_share_gdp     = "NE.CON.GOVT.ZS",
  gross_capital_formation_share_gdp    = "NE.GDI.TOTL.ZS",
  agriculture_value_added_share        = "NV.AGR.TOTL.ZS",
  industry_value_added_share           = "NV.IND.TOTL.ZS",
  services_value_added_growth          = "NV.SRV.TOTL.KD.ZG",
  gni_per_capita_ppp_current           = "NY.GNP.PCAP.PP.CD",
  trade_in_services_share_gdp          = "BG.GSR.NFSV.GD.ZS",
  industry_value_added_growth          = "NV.IND.TOTL.KD.ZG",
  manufacturing_value_added_share      = "NV.IND.MANF.ZS",
  travel_share_of_service_exports      = "BX.GSR.TRVL.ZS",
  
  # Labour market
  unemployment                         = "SL.UEM.TOTL.ZS",
  youth_unemployment                   = "SL.UEM.1524.ZS",
  female_unemployment                  = "SL.UEM.TOTL.FE.ZS",
  youth_neet_share                     = "SL.UEM.NEET.ME.ZS",
  labour_force_participation           = "SL.TLF.CACT.ZS",
  female_to_male_labour_participation  = "SL.TLF.CACT.FM.ZS",
  vulnerable_employment                = "SL.EMP.VULN.ZS",
  wage_and_salaried_employment         = "SL.EMP.WORK.ZS",
  agricultural_employment              = "SL.AGR.EMPL.ZS",
  services_employment                  = "SL.SRV.EMPL.ZS",
  female_services_employment           = "SL.SRV.EMPL.FE.ZS",
  youth_labour_participation           = "SL.TLF.ACTI.1524.ZS",
  gdp_per_person_employed              = "SL.GDP.PCAP.EM.KD",
  female_contributing_family_workers_share = "SL.FAM.WORK.FE.ZS",
  
  # Institutions, representation and displacement
  political_stability                  = "GOV_WGI_PV_EST",
  voice_and_accountability             = "GOV_WGI_VA_EST",
  government_effectiveness             = "GOV_WGI_GE_EST",
  regulatory_quality                   = "GOV_WGI_RQ_EST",
  rule_of_law                          = "GOV_WGI_RL_EST",
  corruption                           = "GOV_WGI_CC_EST",
  women_in_parliament_share            = "SG.GEN.PARL.ZS",
  refugees_by_country_of_origin        = "SM.POP.RHCR.EO",
  asylum_seekers_by_country_of_origin  = "SM.POP.ASYS.EO",
  
  # Demography
  population_size                      = "SP.POP.TOTL",
  population_growth                    = "SP.POP.GROW",
  population_density                   = "EN.POP.DNST",
  urban_population                     = "SP.URB.TOTL.IN.ZS",
  urban_population_growth              = "SP.URB.GROW",
  net_migration                        = "SM.POP.NETM",
  fertility_rate                       = "SP.DYN.TFRT.IN",
  adolescent_fertility                 = "SP.ADO.TFRT",
  population_under_15_share            = "SP.POP.0014.TO.ZS",
  population_65_plus_share             = "SP.POP.65UP.TO.ZS",
  female_population_share              = "SP.POP.TOTL.FE.ZS",
  sex_ratio_at_birth                   = "SP.POP.BRTH.MF",
  crude_birth_rate                     = "SP.DYN.CBRT.IN",
  crude_death_rate                     = "SP.DYN.CDRT.IN",
  rural_population_growth              = "SP.RUR.TOTL.ZG",
  
  # Health
  life_expectancy                      = "SP.DYN.LE00.IN",
  infant_mortality                     = "SP.DYN.IMRT.IN",
  adult_male_mortality                 = "SP.DYN.AMRT.MA",
  adult_female_mortality               = "SP.DYN.AMRT.FE",
  mortality_ages_15_to_19              = "SH.DYN.1519",
  mortality_ages_20_to_24              = "SH.DYN.2024",
  tuberculosis_incidence               = "SH.TBS.INCD",
  tuberculosis_case_detection          = "SH.TBS.DTEC.ZS",
  dpt_immunisation                     = "SH.IMM.IDPT",
  measles_immunisation                 = "SH.IMM.MEAS",
  female_survival_to_65                = "SP.DYN.TO65.FE.ZS",
  male_survival_to_65                  = "SP.DYN.TO65.MA.ZS",
  
  # Education and basic services
  compulsory_education_years           = "SE.COM.DURS",
  preprimary_education_years           = "SE.PRE.DURS",
  secondary_education_years            = "SE.SEC.DURS",
  primary_school_starting_age          = "SE.PRM.AGES",
  internet_users                       = "IT.NET.USER.ZS",
  mobile_subscriptions_per_100         = "IT.CEL.SETS.P2",
  fixed_broadband_per_100              = "IT.NET.BBND.P2",
  secure_internet_servers_per_million  = "IT.NET.SECR.P6",
  basic_drinking_water_access          = "SH.H2O.BASW.ZS",
  electricity_access                   = "EG.ELC.ACCS.ZS",
  basic_sanitation_access              = "SH.STA.BASS.ZS",
  primary_education_years              = "SE.PRM.DURS",
  fixed_telephone_subscriptions_per_100 = "IT.MLT.MAIN.P2",
  
  # Environment, food systems and infrastructure
  forest_area_share                    = "AG.LND.FRST.ZS",
  agricultural_land_share              = "AG.LND.AGRI.ZS",
  arable_land_per_person               = "AG.LND.ARBL.HA.PC",
  food_production_index                = "AG.PRD.FOOD.XD",
  cereal_yield                         = "AG.YLD.CREL.KG",
  livestock_production_index           = "AG.PRD.LVSK.XD",
  aquaculture_production               = "ER.FSH.AQUA.MT",
  co2_emissions_per_capita             = "EN.GHG.CO2.PC.CE.AR5",
  methane_emissions_from_waste         = "EN.GHG.CH4.WA.MT.CE.AR5",
  fertiliser_use_per_hectare           = "AG.CON.FERT.ZS",
  clean_cooking_access                 = "EG.CFT.ACCS.ZS",
  rural_electricity_access             = "EG.ELC.ACCS.RU.ZS",
  open_defecation_share                = "SH.STA.ODFC.ZS",
  rural_clean_cooking_access           = "EG.CFT.ACCS.RU.ZS",
  permanent_cropland_share             = "AG.LND.CROP.ZS",
  transport_co2_emissions              = "EN.GHG.CO2.TR.MT.CE.AR5"
)

stopifnot(length(my_indicators) == 100L, !anyDuplicated(my_indicators))



years <- 2011:2024
options(timeout = 900)  # Two minutes per request

keys <- c("iso3c", "year")

country_metadata <- as.data.frame(WDI::WDI_data$country) %>%
  filter(region != "Aggregates", !is.na(iso3c), iso3c != "") %>%
  distinct(iso3c, .keep_all = TRUE)

country_years <- expand.grid(
  iso3c = country_metadata$iso3c,
  year = years,
  stringsAsFactors = FALSE
) %>%
  left_join(country_metadata, by = "iso3c")

download_one <- function(indicator_name, max_attempts = 3L) {
  for (attempt in seq_len(max_attempts)) {
    warning_messages <- character()
    message("Downloading ", indicator_name, " (attempt ", attempt, ")")
    
    result <- tryCatch({
      data <- withCallingHandlers(
        WDI::WDI(
          country = "all",
          indicator = my_indicators[indicator_name],
          start = min(years),
          end = max(years),
          extra = FALSE
        ),
        warning = function(w) {
          warning_messages <<- c(warning_messages, conditionMessage(w))
          message("  WARNING: ", conditionMessage(w))
          invokeRestart("muffleWarning")
        }
      )
      
      data <- data %>%
        select(all_of(c(keys, indicator_name))) %>%
        semi_join(country_years, by = keys)
      
      if (anyDuplicated(data[keys])) {
        stop("The response contains duplicate country-year rows.")
      }
      
      data
    }, error = function(e) e)
    
    if (!inherits(result, "error")) {
      n_observed <- sum(!is.na(result[[indicator_name]]))
      status <- case_when(
        length(warning_messages) > 0L ~ "WARNING",
        n_observed == 0L              ~ "NO VALUES",
        TRUE                          ~ "OK"
      )
      
      message("  ", status, ": ", n_observed, " values present")
      return(list(
        data = result,
        log = tibble(
          indicator = indicator_name,
          status = status,
          n_observed = n_observed,
          detail = paste(warning_messages, collapse = " | ")
        )
      ))
    }
    
    message("  ERROR: ", conditionMessage(result))
    if (attempt < max_attempts) Sys.sleep(2^attempt)
  }
  
  list(
    data = NULL,
    log = tibble(
      indicator = indicator_name,
      status = "ERROR",
      n_observed = 0L,
      detail = conditionMessage(result)
    )
  )
}

downloads <- setNames(lapply(names(my_indicators), download_one),
                      names(my_indicators))


download_log <- bind_rows(lapply(downloads, `[[`, "log"))

raw_data <- country_years

for (indicator_name in names(downloads)) {
  data <- downloads[[indicator_name]]$data
  
  if (is.null(data)) {
    raw_data[[indicator_name]] <- NA_real_
  } else {
    raw_data <- left_join(raw_data, data, by = keys)
  }
}

raw_data_not_low <- raw_data %>%
  filter(income %in% c("Lower middle income", "Upper middle income", "High income"))

download_log %>%
  filter(status != "OK") %>%
  View()


saveRDS(raw_data, "raw_dataset2.R")
