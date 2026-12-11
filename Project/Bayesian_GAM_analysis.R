
# Import the data and the predictor shortlist 

data <- readRDS("bms_data.RDS")

main_formula <- readRDS("main_formula.RDS")
smooth_shortlist_formula <- readRDS("smooth_terms_short.RDS")
year_cols <- readRDS("year_cols.RDS")

restore_libraries <- function(){
  library(dplyr)
  library(readr)
  library(knitr)
  library(magrittr)
  library(WDI)
}

restore_libraries()


s <- as.integer(commandArgs(trailingOnly = TRUE)[1])
set.seed(s)

  
  fit <- modelSelection::modelSelection(
    main_formula,
    data = data,
    includevars = year_cols,
    smoothterms = smooth_shortlist_formula,
    priorCoef  = modelSelection::zellnerprior(taustd = 1),
    priorGroup = modelSelection::zellnerprior(taustd = 1),
    family = "normal",
    nknots = 6,
    enumerate = FALSE,
    niter = 50000,
    burnin = 3000,
    XtXprecomp = FALSE,
    thinning = 1
  )
  
  
  saveRDS(fit$postSample, paste0("chain_",as.character(s),"_draws.rds"))
  rm(fit)
  gc()
  print(paste("Finished chain with seed", s))
