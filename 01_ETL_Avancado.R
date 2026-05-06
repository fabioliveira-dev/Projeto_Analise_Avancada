# ---Projeto Analise Avancada ---


# Importando Dados --------------------------------------------------------

# Importando tabela csv
# Chamando nossas ferramentas de ETL
df_mes <- read.csv("vendas_mes_bruto.csv")
library(dplyr)

# Trabalhando todos os dados e aplicando ETL
df_mes_limpo <- df_mes |>
  filter(status == "Concluido", !is.na(quantidade)) |>
  mutate(item = tolower(item), data_venda = as.Date(data_venda),
         valor_unitario = ifelse(valor_unitario == 2500, 25, valor_unitario),
         faturamento_total = valor_unitario * quantidade
  )

# Ordenando e classificando pratos mais vendidos
ranking_pratos <- df_mes_limpo |>
  group_by(item) |>
  summarise(
    receita_total = sum(faturamento_total),
    volume_vendido = sum(quantidade)
  ) |>
  # O arrange entra AQUI, depois de a tabela resumida já estar calculada!
  arrange(desc(receita_total))

# Mostrando resultado no console
ranking_pratos

write.csv(df_mes_limpo, "vendas_mes_limpo.csv", row.names = FALSE)
