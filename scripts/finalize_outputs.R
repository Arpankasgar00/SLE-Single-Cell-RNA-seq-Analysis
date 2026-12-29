library(Seurat)
library(dplyr)
library(ggplot2)

obj <- readRDS("data/processed/annotated_seurat_object.rds")

cluster_annotations <- unique(
  obj@meta.data[, c("seurat_clusters", "cluster_annotation")]
)
write.csv(cluster_annotations, "results/cluster_annotations.csv", row.names = FALSE)

cluster_props <- obj@meta.data %>%
  count(sample, condition, seurat_clusters) %>%
  group_by(sample) %>%
  mutate(proportion = n / sum(n)) %>%
  ungroup()

write.csv(cluster_props, "data/processed/cluster_proportions_by_sample.csv", row.names = FALSE)

dir.create("results/figures", recursive = TRUE, showWarnings = FALSE)
p <- ggplot(cluster_props, aes(x = sample, y = proportion, fill = seurat_clusters)) +
  geom_col(width = 0.8) +
  labs(title = "Cell Cluster Composition Across Individual Donors",
       x = "Donor", y = "Proportion of Cells", fill = "Cluster") +
  theme_classic()

ggsave("results/figures/cluster_composition_by_donor.png", p, width = 9, height = 6, dpi = 300)

writeLines(capture.output(sessionInfo()), "results/session_info.txt")
