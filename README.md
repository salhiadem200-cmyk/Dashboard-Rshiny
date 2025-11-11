# 📊 Dashboard R Shiny — Analyse et Échantillonnage des Données

An interactive **R Shiny dashboard** for **data exploration**, **statistical sampling**, and **population proportion comparison** across hierarchical administrative levels (Région → Gouvernorat → Délégation → Secteur → Bloc).  

This project was developed to provide a **user-friendly visual interface** for analyzing large datasets and performing stratified or standard sampling in real time.

---

## 🚀 Project Overview
The dashboard allows users to:
- Import and filter datasets interactively  
- Perform **standard (SAS)** and **stratified sampling**  
- Compare **population proportions** between selected levels  
- Visualize sampling distributions and statistical summaries  

---

## 🧩 Key Features
- 📁 **Dynamic Data Upload** — Support for Excel/CSV data import  
- 🎚️ **Hierarchical Filtering** — Drill down from region to sector/block  
- 📉 **Sampling Module** — Choose between:
  - *Standard sampling* (simple random selection)
  - *Stratified sampling* based on user-defined strata  
- 📊 **Statistical Comparison** — Population proportion and frequency comparison across levels  
- 🖼️ **Interactive Visualizations** — Histograms, pie charts, and proportion barplots  

---

## 🛠️ Tech Stack
| Category | Tools |
|-----------|-------|
| **Language** | R |
| **Framework** | Shiny |
| **Libraries** | dplyr, ggplot2, readxl, shinyWidgets, DT |
| **Visualization** | ggplot2, plotly |
| **UI Styling** | shinydashboard, bslib |


---

## 💻 Running the App
### Option 1 — From RStudio
```r
# Install dependencies
install.packages(c("shiny", "shinydashboard", "dplyr", "readxl", "DT", "ggplot2", "plotly", "shinyWidgets"))

# Run the app
shiny::runApp("path/to/your/app")


