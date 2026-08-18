#Veronica Klawender
#vklawender@arizona.edu
#Created: August 11th, 2026
#Last Modified: August 18th, 2026

#install.packages("rgbif")
library(rgbif)
library(httr)

#GBIF user information
user <- "vklawender"
pwd <- 
email <- "vklawender@gmail.com"

#Retrieve occurences for dragonflies along the SCR since 2015
x <- name_backbone("Odonata")
x$usageKey
print(x$usageKey)

(gbif_download <- occ_download(
  pred("taxonKey", x$usageKey),
  pred("country", "US"),
  pred("hasGeospatialIssue", FALSE),
  pred("hasCoordinate", TRUE),
  pred("occurrenceStatus", "PRESENT"),
  pred_gte("year", 2015),
  pred_within(
    "POLYGON((
    -111.10061 32.34006,
   -110.99109 32.23582,
   -110.99412 32.21354,
   -111.00282 32.1049,
   -110.98728 32.10673,
   -110.97962 32.18921,
   -110.97808 32.23186,
   -111.06702 32.3418,
   -111.10061 32.34006
    ))"
  ),
  user=user, pwd=pwd, email=email,
  format = "SIMPLE_CSV"
))

occ_download_wait(gbif_download)

myData <- occ_download_get(gbif_download) |>
  occ_download_import()

summary(myData)


#Retrieve occurences for all butterflies along SCR since 2015
butterfly_families <- c("Hesperiidae", "Lycaenidae", "Nymphalidae", 
                        "Papilionidae", "Pieridae", "Riodinidae")
backbone <- name_backbone_checklist(butterfly_families)
butterfly_keys <- backbone$usageKey

#count number of records in 2015
 occ_search(
  taxonKey = butterfly_keys,
  country = "US",
  hasGeospatialIssue = FALSE,
  hasCoordinate = TRUE,
  occurrenceStatus = "PRESENT",
  year = c(2015),
  geometry =
    "POLYGON((
    -111.10061 32.34006,
   -110.99109 32.23582,
   -110.99412 32.21354,
   -111.00282 32.1049,
   -110.98728 32.10673,
   -110.97962 32.18921,
   -110.97808 32.23186,
   -111.06702 32.3418,
   -111.10061 32.34006
    ))"
)

(gbif_download <- occ_download(
  pred_in("taxonKey", butterfly_keys),
  pred("country", "US"),
  pred("hasGeospatialIssue", FALSE),
  pred("hasCoordinate", TRUE),
  pred("occurrenceStatus", "PRESENT"),
  pred_gte("year", 2015),
  pred_within(
    "POLYGON((
    -111.10061 32.34006,
   -110.99109 32.23582,
   -110.99412 32.21354,
   -111.00282 32.1049,
   -110.98728 32.10673,
   -110.97962 32.18921,
   -110.97808 32.23186,
   -111.06702 32.3418,
   -111.10061 32.34006
    ))"
  ),
  user=user, pwd=pwd, email=email,
  format = "SIMPLE_CSV"
))

occ_download_wait(gbif_download)

myData <- occ_download_get(gbif_download) |>
  occ_download_import()

summary(myData)
