# 📈 Projeto de ETL Avançado: Padronização e Ranking de Vendas

Este é o meu segundo projeto prático de Engenharia de Dados utilizando **R**. O objetivo aqui foi elevar o nível de complexidade do pipeline, lidando com inconsistências reais do dia a dia de um Analista de Dados (Case Sensitivity, Outliers extremos e status de cancelamento) e finalizando com a exportação (Load) do dado limpo.

## 🛠️ Tecnologias e Ferramentas Aplicadas
* **Linguagem:** R
* **Pacotes:** `dplyr`
* **Conceitos de Qualidade de Dados:** Tratamento de Case Sensitivity, Filtros Compostos, Remoção de Nulos (NAs), Tratamento de Outliers, Ordenação de Dados (Ranking) e Exportação de CSV.

## ⚙️ Arquitetura do Pipeline

O script `01_ETL_Avancado.R` executa as seguintes etapas na esteira de dados:
  
1. **Extração (E):** Importação da base bruta (`read.csv`).
2. **Transformação e Saneamento (T):**
  * **Padronização de Strings:** Uso de `tolower()` para unificar itens cadastrados com letras maiúsculas e minúsculas misturadas.
  * **Filtros Avançados:** Remoção simultânea de pedidos com quantidade nula (`!is.na()`) e pedidos cancelados (`status == "Concluido"`).
  * **Correção de Anomalias:** Identificação e correção condicional de erros crassos de digitação em preços utilizando `ifelse`.
  * **Feature Engineering:** Cálculo de Faturamento Total por linha.
3. **Análise e Ordenação:**
  * Agrupamento por item (`group_by`) e soma de volume e receita (`summarise`).
  * Aplicação de `arrange(desc())` para gerar um ranking decrescente automático da "Vaca Leiteira" do negócio.
4. **Carga (L):**
  * Exportação segura do dataframe final limpo para `vendas_mes_limpo.csv` utilizando `write.csv()`, pronto para consumo em ferramentas de BI (Power BI/Tableau).

## 👨‍💻 Autor

**Fabio de Oliveira**  
  *Graduando em Análise e Desenvolvimento de Sistemas (ADS)*  
  * Em transição de carreira para Engenharia e Ciência de Dados
* LinkedIn: [fabioliveira87](https://www.linkedin.com/in/fabioliveira87)
* Email: fabioliveira.dev@gmail.com