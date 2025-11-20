# Projeto: Visualização de Risco de Crédito (Semana 3)

> **Foco:** Data Visualization, Storytelling e Dashboards com R.

Este projeto faz parte da **Semana 3 do Treinamento R + Relatórios**. O objetivo principal foi deixar de analisar dados apenas via tabelas e passar a utilizar a "Gramática dos Gráficos" (`ggplot2`) para identificar padrões visuais e comunicar insights de negócio para a diretoria.

---

## Objetivos de Aprendizado

Durante esta semana, foram aplicados os seguintes conceitos:

1.  **Gramática em Camadas:** Entendimento de `data` + `aes()` (mapeamento estético) + `geom_*()` (formas geométricas).
2.  **Visualização Univariada vs. Multivariada:**
    * Histogramas e Densidades (`geom_density`) para distribuições.
    * Boxplots (`geom_boxplot`) para comparações estatísticas.
    * Dispersão (`geom_point`) para correlações entre duas variáveis numéricas.
3.  **Composição de Dashboards:** Uso do pacote `patchwork` para combinar múltiplos gráficos em uma única imagem executiva.
4.  **Estética:** Uso de temas (`theme_minimal`) e rótulos claros (`labs`) para relatórios profissionais.

---

## O Desafio de Negócio (Mini-Teste)

A diretoria da Fintech solicitou uma análise visual para entender o perfil dos clientes inadimplentes. As perguntas norteadoras foram:

1.  **Perfil Etário:** A distribuição de idade muda entre quem paga e quem não paga? Os jovens são mais arriscados?
2.  **Relação Idade x Limite:** Existe uma correlação clara entre idade e limite? O risco está concentrado em algum quadrante específico?

### A Solução Técnica

Para responder a essas perguntas, foi desenvolvido um painel composto por dois gráficos:

* **Gráfico Superior (Densidade):** Compara a curva de distribuição de idade dos dois grupos (Adimplentes vs. Inadimplentes).
* **Gráfico Inferior (Scatter Plot):** Cruza Idade (X) com Limite (Y), colorindo os pontos pelo status de pagamento para identificar clusters de risco.

---

## Data Storytelling & Insights

Após a geração dos gráficos, chegamos às seguintes conclusões estratégicas:

> **1. Demografia não é Destino**
> Ao contrário do senso comum, as curvas de densidade de idade são praticamente idênticas e sobrepostas. **A idade não é um fator discriminante forte para o risco.** Não devemos restringir crédito baseando-nos apenas na idade do solicitante.

> **2. O Risco é Vertical**
> O gráfico de dispersão mostrou que, embora o limite de crédito tenda a subir levemente com a idade, **clientes inadimplentes estão espalhados por todo o espectro**. Encontramos inadimplência tanto em limites baixos quanto em limites altos (clientes "VIP").
