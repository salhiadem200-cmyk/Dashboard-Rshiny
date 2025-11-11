library(readxl)
library(tidyr)
library(dplyr)
library(shiny)
library(shinydashboard)
library(ggplot2)
library(reshape2)
library(DT)

# Load the data
file_path <- "Data_final2.xlsx"
file_path2 <- "Meta2.xlsx"
df <- read_excel(file_path)
data_2 <- read_excel(file_path2)

# Clean the column names
cleaned_colnames <- gsub("\\[.*\\]", "", colnames(df))
colnames(df) <- cleaned_colnames

# Define UI
ui <- dashboardPage(
  dashboardHeader(title = "Explorateur de Données par Pays", titleWidth = 800),
  dashboardSidebar(
    sidebarMenu(
      menuItem("Vue d'ensemble du problème", tabName = "overview", icon = icon("info-circle")),
      menuItem("Graphiques", tabName = "graphs", icon = icon("chart-bar")),
      actionButton("indicator_desc_btn", "Description de l'Indicateur", icon = icon("info")),
      menuItem("Meta Données", tabName = "data", icon = icon("table")),
      menuItem("Bibliographie", tabName = "bibliography", icon = icon("book")),
      menuItem("À propos", tabName = "about", icon = icon("address-card"))
    )
  ),
  
  dashboardBody(
    tags$head(
      tags$style(HTML("
        .content-wrapper, .right-side {
          background-color: #555555 !important;
        }
        .text-content {
          color: #FFFFFF;  
        }
        .custom-title {
          text-align: center;
          color: #87CEEB;
          font-size: 50px;
          font-weight: bold;
          margin-bottom: 20px;
        }
        .custom-subtitle {
          color: #FFFFFF;
          font-size: 30px;
          font-weight: bold;
          margin-top: 20px;
          margin-bottom: 10px;
        }
        .custom-text {
          color: #FFFFFF;
          font-size: 20px;
          line-height: 1.6;
          margin-bottom: 10px;
        }
        .custom-list {
          color: #FFFFFF;
          font-size: 20px;
          line-height: 1.6;
          margin-bottom: 10px;
          padding-left: 20px;
        }
      /* DataTable CSS */
        .dataTable tbody td {
          white-space: nowrap;
          overflow: hidden;
          text-overflow: ellipsis;
          max-width: 200px;
          line-height: 1.5em; /* Adjust this for row height */
          height: 1.5em; /* Same as line-height for single line */
        }
        .dataTable tbody td:hover {
          overflow: visible;
          white-space: normal;
          background-color: #357CA5; /* Optional: highlight cell on hover */
        }
        .dataTable tbody td::after {
          content: attr(title);
          position: absolute;
          background: #f9f9f9;
          border: 1px solid #ccc;
          padding: 5px;
          display: none;
          white-space: normal;
          z-index: 10;
        }
        .dataTable tbody td:hover::after {
          display: block;
        }
        /* DataTable specific style */
    .dataTables_wrapper .dataTable td {
      color: #EBF5FB; /* Change text color to white */
    }
      "))
    ),
    tabItems(
      tabItem(tabName = "overview",
              style = "background-color: #555555;", 
              div(class = "custom-title", "Les Objectifs de Développement Durable (ODD)"),
              div(class = "custom-text", 
                  "Faisant suite au Sommet de Johannesburg consacré au développement durable (2012), les États membres de l'ONU ont adopté le 25 septembre 2015 un nouveau programme de développement durable, qui comprend un ensemble de 17 objectifs mondiaux que les Etats s’engagent à atteindre d’ici à2030. Ils portent sur une multitude de domaines allant del'éradication, de la pauvreté de la lutte contre les inégalités età la protection de la planète, en passant par la garantie donnée à tous de pouvoir vivre en sécurité et dans la dignité. Ces objectifs font partie d'un programme de développement visant à aider en priorité les plus vulnérables."
              ),
              div(class = "custom-text",
                  "Les 17 Objectifs de développement durable (ODD) se basent sur les Objectifs du Millénaire pour le développement (OMD) tout en étant plus ambitieux et détaillés. Les 17 objectifs mondiaux sont déclinés en 169 cibles à atteindre à l’horizon 2030."
              ),div(class = "custom-text",
                    "La Tunisie a tout à gagner en concevant une politique de développement durable inspirée de cette feuille de route pour assurer et attirer des partenaires de développement en vue d’appuyer les investissements étrangers et l’assistance technique de la part des institutions des Nations Unies"
              ),
              div(class = "custom-text",
                  "La feuille de route des Nations Unies comporte 17 objectifs que l’on peut concevoir en Tunisie, d’une manière un peu différente mais qui reste toujours dans la même ligne de mire, à savoir :"
              ),
              div(class = "custom-subtitle", "Pauvreté :"),
              div(class = "custom-text",
                  "éradiquer la pauvreté sous toutes ses formes et partout dans le monde. L’objectif semble très diffi cile à atteindre même dans un pays très développé. Il pourrait quinze années à venir."
              ),
              div(class = "custom-subtitle", "Faim :"),
              div(class = "custom-text",
                  "éliminer la faim, assurer la Sécurité alimentaire ,améliorer la nutrition et promouvoir l’agriculture durable. Cet objectif qui doit être poursuivi, car il convient de veiller à ce qu’aucun tunisien ne meure de faim."
              ),
              div(class = "custom-subtitle", "Santé :"),
              div(class = "custom-text",
                  "permettre à tous de vivre en bonne santé. Notre pays a réalisé d’énormes progrès dans le domaine de la santé et de l’hygiène des citoyens. De nombreuses maladies ont été éradiquées et le pays a réussi à faire face à l’épidémie de maladie à coronavirus (COVID-19), qui a touché toute la planète entre fin 2019 et début 2022 et se poursuit avec un peu moins de virulence via divers variants du virus apparu à Wuhan en Chine fin 2019. Mais un effort reste à accomplir dans les régions de l’intérieur du pays au niveau de l’infrastructure hospitalière et de l’emploi des cadres médicaux et paramédicaux, qui hésitent encore à travailler en dehors des grandes villes côtières."
              ),
              div(class = "custom-subtitle", "Education :"),
              div(class = "custom-text",
                  "garantir une éducation de qualité et un apprentissage pour tous. Là aussi c’est un domaine où notre pays a beaucoup progressé durant les premières années de l’indépendance. Malheureusement la qualité de l’éducation a régressé ces dernières années. Or, l’éducation est sans aucun doute le pilier de tout développement. Investir dans ce domaine, c’est promouvoir la jeunesse tunisienne et la préparer à son rôle à l’avenir. Dans ce contexte, la Tunisie dispose de ressources humaines de qualité qu’elle entend associer à la relance du secteur éducatif à tous les niveaux d’enseignement."
              ),
              div(class = "custom-subtitle", "Egalité entre les sexes :"),
              div(class = "custom-text",
                  "parvenir à l’égalité entre les sexes et autonomiser les femmes et les filles. La Tunisie est sur la voie de l’égalité entre les sexes depuis son indépendance, car elle a promulgué en août 1956 un Code du statut personnel en avance sur son temps à l’époque,interdisant notamment la polygamie. Le pays ne cesse de perfectionner son système législatif et réglementaire en matière d’égalité entre les sexes et de non-discriminationet la Tunisie s’inscrit pleinement dans le cadre de la réalisation de cet objectif, même si des efforts doivent encore être consentis au niveau de l’autonomisation des femmes et des filles rurales."
              ),
              div(class = "custom-subtitle", "Energie :"),
              div(class = "custom-text",
                  "garantir à tous l’accès à une énergie propre et à un coût abordable. La réussite dans ce domaine résidedans le développement des énergies alternatives. Investirdans la Stratégie nationale de transition énergétique à l’horizon 2035 est une nécessité en vue d’atteindre un tauxde 30% d’approvisionnement en énergies alternatives."
              ),
              div(class = "custom-subtitle", "Travail décent et croissance économique :"),
              div(class = "custom-text",
                  "promouvoir la croissance économique continue pour offrir un emploi décent aux citoyens est l’un des premiers objectifs du soulèvement populaire qui a agité la Tunisie entre le 17décembre 2010 et le 14 janvier 2011. Un travail décentassure à l’homme sa dignité. Mais il n’est possible deréaliser cet objectif qu’avec une croissance économique continue et une politique favorisant la création des PMEd’une part et encourageant les activités agricoles durables afin de ne pas vider nos campagnes et contribuer à l’autosuffi sance alimentaire de la population."
              ),
              div(class = "custom-subtitle", "Industrie :"),
              div(class = "custom-text",
                  "bâtir une infrastructure résiliente, promouvoir une industrialisation durable et encourager l’innovation.Cet objectif est tributaire d’une politique d’éducationsolide qui favorise la maîtrise de la technologie et denouveaux outils. C’est aussi un domaine qui absorbe une masse importante de travailleurs."
              ),
              div(class = "custom-subtitle", "Inégalités :"),
              div(class = "custom-text",
                  "réduire les inégalités entre les régions. La solution a été proposée à maintes reprises et consiste à inverser les taux de crédits respectivement alloués au développement des régions intérieures et des zones côtières, mais ne semble pas voir le jour. L’effort en faveur du développement des régions démunies de l’intérieur avocation à se poursuivre."
              ),
              div(class = "custom-subtitle", "Villes et communautés :"),
              div(class = "custom-text",
                  "la population urbaine ne cesse decroître et les campagnes se vident au fil des jours. Enquête de travail, la jeunesse se résout à l’exode. L’objectif à atteindre est une gestion durable des espaces urbains,l’amélioration de la propreté des villes, la réhabilitation desbidonvilles, la construction de logements décents etabordables et la mise en place d’une mobilité urbaine adaptée à tous les publics. La mise en oeuvre de la Stratégie nationale de gestion des déchets ménagers."
              ),
              div(class = "custom-subtitle", "Consommation :"),
              div(class = "custom-text",
                  "gérer d’une manière efficace la consommation d’énergie et d’eau et encourager le recyclage des déchets industriels et ménagers. L’objectif final est une utilisation rationnelle des ressources etl’instauration d’une économie circulaire."
              ),
              div(class = "custom-subtitle", "Changements climatiques :"),
              div(class = "custom-text",
                  "prendre les mesures nécessaires pour lutter contre les effets des changements climatiques et les calamités naturelles. Les effets désastreux des inondations, surtout au Nord-ouest dupays, frappent chaque hiver une population sans défenseet la sécheresse sévit pendant de longues périodes. Dansle cadre de l’adaptation aux changements climatiques, un Plan national Genre et changements climatiques a été élaboré conjointement entre le Ministère del’environnement et le Ministère de la femme, de la famille et des personnes âgées et validé le jour de la célébration de la Fête de la femme en 2022 (13 août). Des actions pour renforcer la résilience et atténuer les effets des changements climatiques sont envisagées, notamment dans le cadre de la Stratégie nationale de réduction des risques de catastrophe à l’horizon 2030 et de la Stratégie nationale de développement neutre en carbone et résilientaux changements climatiques (SNDBC-RCC) à l’horizon 2050."
              ),
              div(class = "custom-subtitle", "Vie aquatique :"),
              div(class = "custom-text",
                  "conservation et exploitation durable de lamer et des ressources marines (pêche) et lutte contre lapollution des mers et océans. En tant qu’Etat côtierriverain de la Méditerranée, la Tunisie est signataire de la Convention de Barcelone et de la plupart de ses Protocoles additionnels, étant précisé qu’elle a ratifié en 2022 le Protocole sur la gestion intégrée des zones côtières, ce qui devrait contribuer à atteindre cet ODD."
              ),
              div(class = "custom-subtitle", "Vie terrestre :"),
              div(class = "custom-text",
                  "protéger et restaurer l’usage des écosystèmes terrestres, reboiser les espaces défrichés et lutter contre les incendies des forêts. L’effort est à poursuivre afin de limiter la Désertification 
partout dans le pays et dans ce sens, la Tunisie a établi un Programme national de lutte contre la Désertification 
2018-2030 faisant suite au premier PAN-LCD de 1998, résultat d’une collaboration entre les services compétents des ministères domaine d’intérêt national"
              ),
              div(class = "custom-subtitle", "Paix et justice :"),
              div(class = "custom-text",
                  "la Tunisie est aujourd’hui considérée comme une démocratie naissante et poursuit le processusdans ce sens."
              ),
              div(class = "custom-subtitle", "Partenariat :"),
              div(class = "custom-text",
                  "tous les efforts consentis pour assurer les 17 objectifs de développement durable nécessitent une large coopération Nord Sud et Sud-Sud, notamment une assistance technique et des investissements."
              ),
              div(class = "custom-text",
                  "En cohérence avec ses engagements, la Tunisie a présenté auxNations Unies avec l’appui du PNUD 
deux rapports nationaux volontaires de mise en oeuvre des Objectifs de développement durable relatifs respectivement aux années 2019 , 2021 et 2022."
              ),
              div(class = "custom-text",
                  "En outre, elle a inscrit plusieurs objectifs de développement durable dans le Plan 2023-2025, ce qui devrait permettre de mobiliser l’aide internationale et les investissements."
              )
              
      ),
      tabItem(tabName = "graphs",
              sidebarLayout(
                sidebarPanel(
                  selectInput("countries", "Sélectionnez les Pays:",
                              choices = unique(df$`Country Name`),
                              multiple = TRUE),
                  selectInput("odd", "Sélectionnez ODD:",
                              choices = unique(df$ODD)),
                  uiOutput("Cible"),
                  uiOutput("indicators"),
                  uiOutput("series")
                ),
                mainPanel(
                  plotOutput("plot")
                )
              )
      ),
      tabItem(tabName = "indicator_description",
              div(
                verbatimTextOutput("indicator_description"),
                style = "border: 1px solid #ccc; padding: 10px; border-radius: 5px;"
              )
      ),
      
      tabItem(tabName = "data",
              DTOutput("data_2_table")
      ),
      
      tabItem(tabName = "bibliography",
              div(class = "custom-title", "Bibliographie"),
              div(class = "custom-title", "Principaux documents exploités"),
              div(class = "custom-subtitle", "Ministère de l'Agriculture, des Ressources Hydrauliques et de la Pêche:"),
              div(class = "custom-list",
                  tags$ul(
                    tags$li("Bureau de la Planification et des Equilibres Hydrauliques- STUDI International : Elaboration de la vision et de la stratégie du secteur de l’eau à l’horizon 2050 pour la Tunisie, Etape 4, Elaboration de la vision et de la stratégie du secteur de l’eau à l’horizon 2050, juillet 2022."),
                    tags$li("Direction Générale du Génie Rural et de l’Exploitation des Eaux – BRL, Elaboration du Plan Directeur National de réutilisation des eaux usées traitées en Tunisie Phase 2 prospective de la filière à l’horizon 2050 – version 1.1, aout 2021."),
                    tags$li("Direction Générale des Barrages et des Grands Travaux Hydrauliques, Groupement Tractebel-Studi, Etude de faisabilité d’un transfert d’eau du Nord au Centre de la Tunisie, rapport phase 2.a, rapport définitif, avril 2022."),
                    tags$li("BPEH / GIZ : Aide-mémoire projet « Appui à la REforme du Secteur de l’Eau en Tunisie » (A-RESET), mars 2022."),
                    tags$li("BPEK / GIZ : Rapport d’activités du projet ARESET 2021."),
                    tags$li("Direction Générale de la Gestion du Budget par Objectifs : Rapport Annuel de Performances (RAP) 2021"),
                    tags$li("DGRE : Situation des ressources en eau, 2022."),
                    tags$li("DGRE : Réformes du système de contrôle du domaine public hydraulique en Tunisie, 2022."),
                    tags$li("DGRE : Rapport d’activités du BIRH 2021"),
                    tags$li("SONEDE : Indicateurs 2021."),
                    tags$li("SONEDE : Rapport annuel de maitrise d’énergie, 2021"),
                    tags$li("SONEDE : Avancement des grands projets, 2022"),
                    tags$li("SONEDE : Rapport statistiques année 2021, Juillet 2022"),
                    tags$li("SONEDE, KFW : Concept d’assainissement rural et approche de mise en oeuvre, 2020"),
                    tags$li("SONEDE, Programme d’Amélioration des Performances dans le réseau de la SONEDE, 2019 (PAP)"),
                    tags$li("SECADENORD : Rapport annuel de l’exploitation, 2021"),
                    tags$li("DGGREE, Rapport d’activité annuel, 2021"),
                    tags$li("DGGREE : Compte rendu de la réunion du comité de pilotage du projet Jumelage : Appui à la protection des ressources en eau et au contrôle du DPH – décembre 2021 et kit de documentation du projet (Workshop sur la réforme du système de contrôle du domaine public hydraulique en Tunisie - 14 septembre 2022)"),
                    tags$li("DGBGTH : Rapport d’activité annuel, 2021"),
                    tags$li("DGACTA : Rapport sectoriel 2022"),
                    tags$li("INRGREF : Rapport d’activités pour la RNE 2021"),
                    tags$li("IRESA : Liste des Projets et des Résultats de recherche dans le domaine de l’Eau - 2022")
                  )
              ),
              div(class = "custom-subtitle", "Ministère de l’Environnement:"),
              div(class = "custom-list",
                  tags$ul(
                    tags$li("DGEQV : Contribution Déterminée au Niveau National (CDN), 2022"),
                    tags$li("DGEQV ; Cartographie des projets bancables pour le Fonds Néerlandais pour le Climat et le Développement DFCD, 2022."),
                    tags$li("DGEQV : Programme Intégré de Résilience aux Catastrophes en Tunisie, 2022"),
                    tags$li("DGEQV : Elaboration du plan de gestion durable de Garâat Sejnen et de ses adjacents (Bassin-Versant de Sejnen et de l’Ichkeul) / Phase I : diagnostic global du bassin versant Garaat Sejnen et de ses zones adjacentes / janvier 2022"),
                    tags$li("ONAS : Indicateurs de l’utilisation de l’énergie électrique en 2021."),
                    tags$li("Rapport national du secteur de l’eau année - 2021"),
                    tags$li("ANPE : Note concernant le suivi de la pollution hydrique « Le contrôle de la pollution hydrique de l’ANPE », 2021"),
                    tags$li("ANPE : Tableau d’avancement et programme des projets 2021 - 2022"),
                    tags$li("Stratégie Nationale de Neutralité Carbone et de Résilience au Changement Climatique à l’horizon 2050 – GIZ - mars 2022"),
                    tags$li("Programme d’Action National de Lutte Contre la Désertification 2018 – 2030 (PAN-LCD) ; rapport 2020"),
                    tags$li("Etude d’Amélioration du débit et de la qualité des eaux de la Sebkha Sidi Ali El Mekki, livrable 2 : Diagnostic de l’état actuel et évaluation de la problématique de la sebkha - projet GEMWET / WWF North Africa / novembre 2021")
                  )
              ),
              div(class = "custom-subtitle", "Autres ministères / acteurs intervenant dans le secteur de l’eau:"),
              div(class = "custom-list",
                  tags$ul(
                    tags$li("DHMPE : Contrôle sanitaire des eaux effectué par la Direction de l’Hygiène du Milieu et de la Protection de l’Environnement durant l’année 2021 (Ministère de la Santé)"),
                    tags$li("Office National du Thermalisme et d’Hydrothérapie : Eaux de boisson conditionnées et thermalisme, rapport 2021 (Ministère de la Santé)"),
                    tags$li("Institut National de Météorologie : Contribution à la RNE 2021 ((Ministère du Transport) et résumé climatologique de l’année 2021 en Tunisie (présentation ppt)"),
                    tags$li("CERTE : Rapport d’activités 2021 (Ministère de l’Enseignement Supérieur et de la Recherche Scientifique)"),
                    tags$li("Union Européenne, LDK Consultants Global EEIG : Programme WES, Amélioration de l'efficacité de l'utilisation de l'eau en agriculture, 2021."),
                    tags$li("Association Nomad 08 / Observatoire Tunisien de l’eau : Rapport d’activités 2021"),
                    tags$li("Association Nakhla : Divers documents présentant l’association et ses projets"),
                    tags$li("Association Eau et développement : Compte-rendu des activités 2021"),
                    tags$li("Collectif “Gouvernance Citoyenne et Juste des Ressources Naturelles” : feuille de route politique – février 2021")
                  )
              ),
              div(class = "custom-subtitle", "République Tunisienne:"),
              div(class = "custom-list",
                  tags$ul(
                    tags$li("Deuxième Rapport National Volontaire (RNV) sur la mise en oeuvre des objectifs de développement durable en Tunisie – Nations Unies Tunisie - 2021")
                  )
              )
      ),
      tabItem(tabName = "about",
              fluidRow(
                box(
                  title = "À propos de nous",
                  width = 12,
                  status = "primary",
                  solidHeader = TRUE,
                  collapsible = FALSE,
                  p("Bienvenue sur notre application R Shiny!"),
                  h3("Notre Équipe"),
                  p("Salhi Adem : Étudiant en ingénierie à l'ESSAI."),
                  p("Chaima Khemiri : Étudiante en ingénierie à l'ESSAI."),
                  h3("Contactez-nous"),
                  p("Pour plus d'informations ou pour toute question, veuillez nous contacter à :"),
                  p("Salhi Adem : salhiadem200@gmail.com"),
                  p("Chaima Khemiri : chaima.khemirir@gmail.com"),
                  h3("Remerciements"),
                  p("Un grand merci à M. Ghazi Belmufti et toute l'equipe de la CNS pour leur encadrement et leur soutien tout au long de notre projet."),
                  p("Merci pour votre intérêt et votre soutien!")
                )
              )
      )
    )
  )
)

# Define server logic
server <- function(input, output, session) {
  
  
  
  # Show Indicator Description in Modal
  observeEvent(input$indicator_desc_btn, {
    req(input$indicators)
    
    description <- df %>%
      filter(Indicator == input$indicators) %>%
      pull(Description) %>%
      unique()
    
    if (length(description) > 0) {
      description_text <- paste(description, collapse = "\n")
    } else {
      description_text <- "No description available."
    }
    
    showModal(modalDialog(
      title = "Description de l'Indicateur",
      tags$p(description_text),
      easyClose = TRUE,
      footer = NULL
    ))
  })
  
  # Dynamic UI for Cible, Indicators, and Series
  output$Cible <- renderUI({
    req(input$odd)
    odd_data <- df %>% filter(ODD == input$odd)
    selectInput("Cible", "Sélectionnez la Cible:", choices = unique(odd_data$Cible))
  })
  
  output$indicators <- renderUI({
    req(input$odd, input$Cible)
    odd_Cible_data <- df %>% filter(ODD == input$odd, Cible == input$Cible)
    selectInput("indicators", "Sélectionnez l'Indicateur:", choices = unique(odd_Cible_data$Indicator))
  })
  
  output$series <- renderUI({
    req(input$odd, input$Cible, input$indicators)
    odd_indicator_data <- df %>% filter(ODD == input$odd, Cible == input$Cible, Indicator == input$indicators)
    selectInput("series", "Sélectionnez le sous-indicateur:", choices = unique(odd_indicator_data$`Series Name`))
  })
  
  # Graphs tab
  output$plot <- renderPlot({
    req(input$countries, input$odd, input$Cible, input$indicators, input$series)
    selected_data <- df %>% filter(`Series Name` == input$series, ODD == input$odd, Cible == input$Cible, Indicator == input$indicators, `Country Name` %in% input$countries)
    selected_data_melted <- melt(selected_data, id.vars = c("Country Name", "Country Code", "Series Name", "Series Code"))
    selected_data_melted$Year <- as.numeric(gsub("\\[.*\\]", "", selected_data_melted$variable))
    selected_data_melted$value <- as.numeric(selected_data_melted$value)
    selected_data_melted <- selected_data_melted %>% filter(!is.na(value))
    
    num_non_na <- selected_data_melted %>%
      group_by(`Country Name`) %>%
      summarize(num_values = sum(!is.na(value)))
    
    if (all(num_non_na$num_values < 5)) {
      # Render a bar plot if 5 or fewer non-NA values
      ggplot(selected_data_melted, aes(x = factor(Year), y = value, fill = `Country Name`)) +
        geom_bar(stat = "identity", position = position_dodge(width = 0.9), width = 0.5) +
        labs(title = paste("Distribution de", input$series),
             x = "Année",
             y = "Valeur") +
        theme_minimal() +
        theme(legend.position = "right") +
        scale_x_discrete(breaks = seq(min(selected_data_melted$Year), max(selected_data_melted$Year), by = 5))
    } else {
      # Render a line plot if more than 5 non-NA values
      ggplot(selected_data_melted, aes(x = Year, y = value, color = `Country Name`, group = `Country Name`)) +
        geom_line() +
        geom_point() +
        labs(title = paste("Évolution de", input$series),
             x = "Année",
             y = "Valeur") +
        theme_minimal() +
        theme(legend.position = "right") +
        scale_x_continuous(breaks = seq(min(selected_data_melted$Year), max(selected_data_melted$Year), by = 5))
    }
  })
  
  # Data tab
  output$data_2_table <- renderDT({
    datatable(data_2, options = list(
      pageLength = 5,
      autoWidth = TRUE,
      columnDefs = list(
        list(width = '200px', targets = "_all"),
        list(className = 'dt-center', targets = "_all")
      ),
      scrollX = TRUE
    ))
  })
}

# Run the application
shinyApp(ui = ui, server = server)

