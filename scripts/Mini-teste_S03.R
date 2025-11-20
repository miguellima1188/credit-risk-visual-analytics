# Sua diretoria quer entender visualmente o perfil dos clientes Inadimplentes. Eles têm duas perguntas específicas:
# 1. "A distribuição de idade muda entre quem paga e quem não paga?" (São mais jovens? Mais velhos?)
# 2. "Existe uma relação clara entre Idade e Limite de Crédito?"

library(tidyverse)
library(janitor)
library(patchwork)

# Importar
url <- "https://azuremlexamples.blob.core.windows.net/datasets/credit_card/default_of_credit_card_clients.csv"
credito_df <- read.csv(url)

# Vamos mudar os nomes das colunas
novos_nomes_colunas <- as.character(credito_df[1, ])
colnames(credito_df) <- novos_nomes_colunas
credito_df <- credito_df[-1, ]


credito_df <- clean_names(credito_df) %>% 
  mutate(
    status = ifelse(default_payment_next_month == 1, "Inadimplente", "Adimplente"),
    status = as.factor(status) # Importante para cores
  )

# Transformando limit_bal e age em número
credito_df$limit_bal <- as.integer(credito_df$limit_bal)
credito_df$age <- as.integer(credito_df$age)

grafico_den <- ggplot(credito_df, aes(x = age, fill = status)) +
  geom_density(alpha = 0.3) +
  labs(title = "Distribuição de Idade",
       x = "Idade",
       y = "Densidade",
       fill = "Status") +
  theme_minimal()

grafico_point <- ggplot(credito_df, aes(x = age, y = limit_bal, color = status)) +
  geom_point(alpha = 0.3) + 
  labs(title = "Relação Idade x Limite x Risco",
       x = "Idade (Anos)",
       y = "Limite de Crédito",
       color = "Status") +
  theme_minimal() +
  # Mover a legenda para baixo
  theme(legend.position = "bottom")

grafico_final <- grafico_den / grafico_point
print(grafico_final)

# "A idade define quem paga e quem não paga?"

# O que o gráfico de Densidade mostra: As duas curvas (Adimplente e Inadimplente) estão 
# quase perfeitamente sobrepostas. Ambas têm um pico forte entre 25-35 anos e caem suavemente.

# Resposta: "Não. A idade não é um fator discriminante forte para o risco de crédito. 
# O perfil etário do mal pagador é praticamente idêntico ao do bom pagador. 
# Não podemos assumir que 'jovens são mais arriscados' apenas com base nesses dados."

# "Existe relação clara entre Idade e Limite?"

# O que o Scatter Plot mostra: Existe uma tendência muito leve de alta (pessoas mais velhas tendem a ter limites maiores), 
# mas a nuvem de pontos é extremamente dispersa. E o mais importante: os pontos de "Inadimplência" (vermelhos/cor diferente) 
# estão espalhados por todo o gráfico, tanto em limites baixos quanto altos.

# Resposta: "A relação é fraca. Embora o limite tenda a subir com a idade, 
# ter um limite alto ou ser mais velho não blinda o cliente contra a inadimplência.
# Encontramos inadimplentes com limites de 500k tanto quanto com 10k."