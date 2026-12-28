library(dagitty)
library(ggdag)

dag <- dagitty("dag {
  accessibility [exposure]
  call_rate [outcome]

  poverty_rate -> accessibility
  poverty_rate -> call_rate

  pct_65_plus -> accessibility
  pct_65_plus -> call_rate

  accessibility -> call_rate
}")

ggdag(dag, text = FALSE, node = FALSE) +
  geom_dag_label() +
  theme_dag()

adjustmentSets(dag)