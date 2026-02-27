flats <- read.csv2("/Users/piotranonim/r/lab2/flats.csv")
head(flats)
#b)
head(flats, 6)
#c)
mean_floorspace <- mean(flats$Floorspace)
mean_price <- mean(flats$Price)
mean_floorspace
mean_price
#d)
flats$price_per_m2 <- flats$Price / flats$Floorspace
head(flats)
#e)
psie_pole_flats <- subset(flats, District == "Psie Pole" & Price < 400000)
head(psie_pole_flats)
#f)
srodmiescie_flats <- subset(flats, District == "Srodmiescie" & Floorspace > 60)
head(srodmiescie_flats)
#g)
count_flats <- nrow(subset(flats, Floorspace > 60 & Price < 350000))
count_flats