# Deterministic synthetic test inputs; not GSE60450 biological data.
set.seed(60450)
dir.create("data", showWarnings=FALSE)
ids <- paste0("demo", sprintf("%02d", 1:12))
cell <- rep(c("Basal","Luminal"), each=6)
status <- rep(rep(c("Virgin","Lactating"), each=3),2)
counts <- matrix(rnbinom(600*12, mu=80, size=8), nrow=600)
counts[1:100,cell=="Basal"] <- counts[1:100,cell=="Basal"] + 200L
counts[101:200,status=="Lactating"] <- counts[101:200,status=="Lactating"] + 150L
counts[551:600,] <- 0L
colnames(counts) <- ids
tab <- data.frame(EntrezGeneID=seq_len(nrow(counts)), Length=rep(1000,nrow(counts)), counts, check.names=FALSE)
corrected <- data.frame(SampleName=ids, CellType=cell, Status=status)
original <- corrected
original$CellType[c(1,7)] <- original$CellType[c(7,1)]
write.table(tab, "data/GSE60450_Lactation-GenewiseCounts.txt", sep="\t", row.names=FALSE, quote=FALSE)
write.table(original[rev(seq_len(nrow(original))),], "data/SampleInfo.txt", sep="\t", row.names=FALSE, quote=FALSE)
write.table(corrected, "data/SampleInfo_Corrected.txt", sep="\t", row.names=FALSE, quote=FALSE)
