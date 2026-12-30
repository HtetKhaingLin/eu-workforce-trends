# Run from the repository root with Rscript analysis.R (base R only).
d <- read.csv("eu27.csv")
stopifnot(identical(d$year,2014:2024), all(complete.cases(d[1:10,])),
          sum(is.na(d))==1, is.na(d$fertility[11]))
# Keep the same years for each comparison. Do not impute missing fertility.
common <- na.omit(d)
compare <- function(key) {
  x <- common[[key]]
  y <- common$employment
  data.frame(indicator=key, levels=cor(x,y), changes=cor(diff(x),diff(y)))
}
results <- do.call(rbind,lapply(c("share65","dependency","fertility"),compare))
print(results)
write.csv(results,"correlations.csv",row.names=FALSE)
png("trends.png",width=1680,height=980,res=155,bg="#F5F8FA")
par(mfrow=c(2,2),mar=c(3,3.8,3.2,2),oma=c(1.7,0,0,0),
    col.axis="#475E72",col.main="#102F46",family="sans",las=1)
panel <- function(key,title,color) {
  x <- d$year
  y <- d[[key]]
  last <- max(which(!is.na(y)))
  plot(x,y,type="n",axes=FALSE,xlab="",ylab="",xlim=c(2013.8,2025.4),
       ylim=range(y,na.rm=TRUE)+c(-1,1)*diff(range(y,na.rm=TRUE))*.11)
  title(title,adj=0,cex.main=1.04)
  ticks <- axTicks(2)
  abline(h=ticks,col="#D9E3EA")
  axis(2,at=ticks,tick=FALSE,cex.axis=.82)
  axis(1,at=seq(2014,2024,2),tick=FALSE,cex.axis=.82)
  lines(x,y,col=color,lwd=3,type="o",pch=16,cex=.7)
  text(x[last],y[last],y[last],pos=4,col=color,font=2)
}
panel("employment","Employment rate, ages 20-64 (%)","#006E72")
panel("share65","Population aged 65+ (%)","#295799")
panel("dependency","People aged 65+ per 100 aged 15-64","#295799")
panel("fertility","Total fertility rate (children per woman)","#A34B25")
mtext("EU-27   /   Eurostat   /   Fertility data end in 2023",side=1,outer=TRUE,adj=.04,col="#475E72",cex=.8)
dev.off()
