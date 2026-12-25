# Colours and theme shared by all the plots of the project
# Load it after the packages: source(here("config/colors_config.R"))
# Rule: one colour, one meaning. figuras/ciclo_estudios.tex and ciclo_menstrual.svg use the same hex codes

# Neutrals: text, technical plots and what does not change
col_ink   <- "#1D2D35"   # text, borders and main data
col_grey  <- "#9AA5AB"   # secondary data
col_ns    <- "#D3D3D3"   # not significant
col_cloud <- "#F0EFEA"   # panel titles

# Direction of the change
col_up   <- "#D9553A"    # coral: goes up. Also the trend lines and the key contrast
col_down <- "#2A5F95"    # blue: goes down

# Cycle stage: one hue per main phase, darker as the phase advances
# Menstrual = wine, proliferative (estradiol) = ochre, secretory (progesterone) = teal
pal_stage <- c(menstrual           = "#AA3656",
               early_proliferative = "#F8DD8E",
               mid_proliferative   = "#E0A526",
               late_proliferative  = "#B27510",
               early_secretory     = "#86CFCB",
               mid_secretory       = "#2A9D96",
               late_secretory      = "#08323C")
# One shape per main phase
shape_stage <- c(menstrual = 23,
                 early_proliferative = 21, mid_proliferative = 21, late_proliferative = 21,
                 early_secretory = 24, mid_secretory = 24, late_secretory = 24)

# In vitro decidualization (GSE114296) = violet, darker with time
col_3d <- "#B08CC9"
col_8d <- "#56307A"

# Condition in GSE86491 and GSE114296 (02). The biopsies have the colour of their stage
pal_condition <- c(proliferative       = pal_stage[["mid_proliferative"]],
                   implantation_window = pal_stage[["mid_secretory"]],
                   control             = "#C9CED0",
                   decidualized_3d     = col_3d,
                   decidualized_8d     = col_8d)
shape_condition <- c(proliferative = 21, implantation_window = 22,
                     control = 23, decidualized_3d = 24, decidualized_8d = 25)

# Stage of maximum expression in the STRING network (06)
pal_block <- c("Menstrual"        = pal_stage[["menstrual"]],
               "Proliferativa"    = pal_stage[["mid_proliferative"]],
               "Ventana"          = pal_stage[["mid_secretory"]],
               "Secretora tardía" = pal_stage[["late_secretory"]])

# Differential expression (03, 04) and Fisher test (05)
pal_direction <- c(up = col_up, down = col_down, ns = col_ns)
pal_signif    <- c("Suben (FDR < 0,05)" = col_up, "Bajan (FDR < 0,05)" = col_down,
                   "No significativo" = col_grey)

# Technical variables: only neutrals
pal_kept   <- c(`TRUE` = col_ink, `FALSE` = "#C9CED0")
pal_study  <- c(GSE86491 = col_ink, GSE114296 = col_3d)
pal_method <- c(limma_tmm = col_ink, edger_cqn = col_grey)

# GO annotation of the eutherian genes (05), with the colour of the phase where they peak
pal_group    <- c("Ciclo celular" = pal_stage[["mid_proliferative"]],
                  "Inmunitario"   = pal_stage[["menstrual"]],
                  "Otros"         = col_grey)
# Result in vitro of the genes that go up in late secretory (05)
pal_in_vitro <- c("Sube también" = col_up, "Se evalúa, pero no sube" = col_grey,
                  "No se expresa lo suficiente" = col_ink)

# Donors and batches: 7 levels without order, here the colours have no meaning
pal_7 <- c("#AA3656", "#E0A526", "#2A9D96", "#8DBBE3", "#7A5BB0", "#D9553A", "#F8DD8E")

# Continuous scales
grad_diverging <- c(low = col_down, mid = "#F7F6F2", high = col_up)   # z-score
grad_r2        <- c(low = "#F7F6F2", high = col_ink)                  # adjusted R2

# Common theme: white background, dark text and soft grid
theme_teal <- function(base_size = 11) {
  theme_bw(base_size = base_size) +
    theme(text             = element_text(colour = col_ink),
          axis.text        = element_text(colour = col_ink),
          strip.text       = element_text(colour = col_ink),
          strip.background = element_rect(fill = col_cloud, colour = NA),
          panel.border     = element_rect(fill = NA, colour = "#B8C0C2"),
          panel.grid.major = element_line(colour = "#ECEEEE", linewidth = 0.3),
          panel.grid.minor = element_blank())
}
