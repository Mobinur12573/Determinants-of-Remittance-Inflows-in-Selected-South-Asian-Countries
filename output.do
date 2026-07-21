encode Country, gen(country_id)
xtset country_id Year

reg Remittances GDP Foreigndirectinvestmentneti Trade Exports Consumption Imports GovernmentConsumption

xtreg Remittances GDP Foreigndirectinvestmentneti Trade Exports Consumption Imports GovernmentConsumption , fe
xtreg Remittances GDP Foreigndirectinvestmentneti Trade Exports Consumption Imports GovernmentConsumption , fe vce(robust)

xtreg Remittances GDP Foreigndirectinvestmentneti Trade Exports Consumption Imports GovernmentConsumption , re
xtreg Remittances GDP Foreigndirectinvestmentneti Trade Exports Consumption Imports GovernmentConsumption , re vce(robust)

xtreg Remittances GDP Foreigndirectinvestmentneti Trade Exports Consumption Imports GovernmentConsumption , fe
est store fe

xtreg Remittances GDP Foreigndirectinvestmentneti Trade Exports Consumption Imports GovernmentConsumption , re
est store re

hausman fe re 

xtreg Remittances GDP Foreigndirectinvestmentneti Trade Exports Consumption Imports GovernmentConsumption, fe vce(cluster Country)

xtunitroot fisher Remittances, dfuller lags(1)
xtunitroot fisher GDP, dfuller lags(1)
xtunitroot fisher Foreigndirectinvestmentneti, dfuller lags(1)
xtunitroot fisher Exports, dfuller lags(1)
xtunitroot fisher Trade, dfuller lags(1)
xtunitroot fisher Imports, dfuller lags(1)
xtunitroot fisher Consumption, dfuller lags(1)
xtunitroot fisher GovernmentConsumption, dfuller lags(1)

gen d_Remittances = D.Remittances
xtunitroot fisher d_Remittances, dfuller lags(1)
gen d_GDP = D.GDP
xtunitroot fisher d_GDP, dfuller lags(1)
gen d_Foreigndirectinvestmentneti = D.Foreigndirectinvestmentneti
xtunitroot fisher d_Foreigndirectinvestmentneti, dfuller lags(1)
gen d_Trade = D.Trade
xtunitroot fisher d_Trade, dfuller lags(1)
gen d_Exports = D.Exports
xtunitroot fisher d_Exports, dfuller lags(1)
gen d_Consumption = D.Consumption
xtunitroot fisher d_Consumption, dfuller lags(1)
gen d_Imports = D.Imports
xtunitroot fisher d_Imports, dfuller lags(1)
gen d_GovernmentConsumption = D.GovernmentConsumption
xtunitroot fisher d_GovernmentConsumption, dfuller lags(1)

reg d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Imports d_GovernmentConsumption

xtreg d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Imports d_GovernmentConsumption , fe
xttest3
xtreg d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Imports d_GovernmentConsumption , fe vce(robust)

xtreg d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Imports d_GovernmentConsumption , re
xtreg d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Imports d_GovernmentConsumption , re vce(robust)

xtreg d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Imports d_GovernmentConsumption , fe
est store fe
xtreg d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Imports d_GovernmentConsumption , re
est store re
hausman fe re 

xtserial d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Import d_GovernmentConsumption
xtscc  d_Remittances d_GDP d_Foreigndirectinvestmentneti d_Trade d_Exports d_Consumption d_Import d_GovernmentConsumption, fe



