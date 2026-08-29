CREATE VIEW vw_custo_por_regiao AS
SELECT
  d.regiao,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.regiao
ORDER BY custo_medio DESC;

CREATE VIEW vw_custo_por_fumante_sexo_idade AS
SELECT
  d.fumante, d.sexo, d.faixa_etaria,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS perfil_fumante
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.fumante, d.sexo, d.faixa_etaria
ORDER BY custo_medio DESC;

CREATE VIEW vw_custo_por_idade AS
SELECT
  d.faixa_etaria,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.faixa_etaria
ORDER BY custo_medio DESC;

CREATE VIEW vw_custo_por_imc_fumante AS
SELECT
  d.faixa_imc, d.fumante,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.faixa_imc, d.fumante
ORDER BY custo_medio DESC;

CREATE VIEW vw_custo_por_fumante_filhos AS
SELECT
  d.fumante, d.qts_filhos,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.fumante, d.qts_filhos
ORDER BY qts_filhos DESC;

CREATE VIEW vw_imc_custo_por_filhos AS
SELECT
  d.qts_filhos,
  ROUND(AVG(r.bmi), 2) AS imc_medio,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
JOIN raw_insurance r ON r.rowid = f.id_beneficiario
GROUP BY d.qts_filhos
ORDER BY d.qts_filhos;
