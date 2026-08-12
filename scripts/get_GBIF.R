#Veronica Klawender
#vklawender@arizona.edu
#Created: August 11th, 2026
#Last Modified: August 11th, 2026

#Retrieve occurence data for dragonflies (Odonata) on/near the Santa Cruz River
#since 2020

#install.packages("rgbif")
library(rgbif)
library(httr)

#GBIF user information - I KNOW I NEED TO TAKE THIS OUT B4 PUSH
user <- "vklawender"
pwd <- "Irish2026"
email <- "vklawender@gmail.com"

x <- name_backbone("Odonata")
x$usageKey

(gbif_download <- occ_download(
  pred("taxonKey", x$usageKey),
  pred("country", "US"),
  pred("hasGeospatialIssue", FALSE),
  pred("hasCoordinate", TRUE),
  pred("occurrenceStatus", "PRESENT"),
  pred_gte("year", 2020),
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