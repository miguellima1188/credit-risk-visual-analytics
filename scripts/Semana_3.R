library(tidyverse)
library(janitor)
library(patchwork) 

# Carregar
url <- "https://azuremlexamples.blob.core.windows.net/datasets/credit_card/default_of_credit_card_clients.csv"
credito_df <- read.csv(url)

# Vamos mudar os nomes das colunas
novos_nomes_colunas <- as.character(credito_df[1, ])
colnames(credito_df) <- novos_nomes_colunas
credito_df <- credito_df[-1, ]

# Limpar
credito_df <- clean_names(credito_df) %>%
  mutate(
    status_pagamento = ifelse(default_payment_next_month == 1, "Inadimplente", "Adimplente"),
    educacao_cat = case_when(
      education == 1 ~ "Pos-Graduacao",
      education == 2 ~ "Universidade",
      education == 3 ~ "Ensino Medio",
      TRUE ~ "Outros"
    )
  )

# Transformando limit_bal e age em número
credito_df$limit_bal <- as.integer(credito_df$limit_bal)
credito_df$age <- as.integer(credito_df$age)

# A base (apenas eixos)
ggplot(data = credito_df, aes(x = limit_bal))

# Adicionando a geometria (Histograma)
ggplot(credito_df, aes(x = limit_bal)) + geom_histogram()

# Melhorando o Histograma (Visualização Univariada)
grafico_hist <- ggplot(credito_df, aes(x = limit_bal)) +
  geom_histogram(fill = "steelblue", color = "white", bins = 30) +
  labs(title = "Distribuição dos Limites de Crédito",
       x = "Limite ($)",
       y = "Contagem de Clientes") +
  theme_minimal()

print(grafico_hist)

# Note: X é a categoria (Discreto), Y é o valor (Contínuo)
grafico_box <- ggplot(credito_df, aes(x = status_pagamento, y = limit_bal, fill = status_pagamento)) +
  geom_boxplot() +
  labs(title = "Limite de Crédito por Status",
       y = "Limite ($)") +
  theme_light() # Um tema diferente para testar

print(grafico_box)

# Visualizar duas variáveis numéricas simultaneamente (Scatter Plot).
ggplot(credito_df, aes(x = age, y = limit_bal)) +
  geom_point(alpha = 0.1) # alpha deixa os pontos transparentes para ver onde acumula mais

# Ver onde estão os inadimplentes nessa relação Idade vs. Limite.
# Podemos usar a cor dos pontos para representar uma variável categórica.
grafico_disp <- ggplot(credito_df, aes(x = age, y = limit_bal, color = status_pagamento)) +
  geom_point(alpha = 0.3) +
  # Vamos adicionar uma linha de tendência (suavização)
  geom_smooth(method = "lm", se = FALSE, color = "black") + 
  labs(title = "Relação Idade x Limite x Risco",
       x = "Idade (Anos)",
       y = "Limite de Crédito",
       color = "Status") +
  theme_minimal() +
  # Mover a legenda para baixo
  theme(legend.position = "bottom")

print(grafico_disp)

# Visualizar a média de limite por Nível Educacional
# 1. Preparar os dados (DPLYR)
resumo_educacao <- credito_df %>%
  group_by(educacao_cat) %>%
  summarise(media_limite = mean(limit_bal))

# 2. Plotar (GGPLOT) - Usamos geom_col() quando já temos o valor calculado
grafico_barras <- ggplot(resumo_educacao, aes(x = reorder(educacao_cat, media_limite), y = media_limite)) +
  geom_col(fill = "darkgreen") +
  coord_flip() + # Vira o gráfico para ficar horizontal (melhor para ler rótulos)
  labs(title = "Limite Médio por Educação",
       x = "", # Remove o label do eixo X pois é óbvio
       y = "Média de Limite") +
  theme_minimal()

print(grafico_barras)

# Criar um painel executivo com os gráficos que criamos.
# Layout: Histograma e Barras em cima, Dispersão em baixo ocupando tudo
painel_final <- (grafico_hist + grafico_barras) / grafico_disp

# Adicionar anotações ao painel inteiro
painel_final <- painel_final + 
  plot_annotation(
    title = "Dashboard de Análise de Crédito",
    subtitle = "Visão geral de distribuições e relacionamentos",
    caption = "Fonte: Dataset Default of Credit Card Clients"
  )

print(painel_final)

