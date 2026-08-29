-- H1: Perfil de fumante (sexo + faixa etária) x custo médio
SELECT
  d.fumante, d.sexo, d.faixa_etaria,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.fumante, d.sexo, d.faixa_etaria
ORDER BY custo_medio DESC;

-- H2: Região x custo médio
SELECT
  d.regiao,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.regiao
ORDER BY custo_medio DESC;

-- H3: Faixa etária x custo médio
SELECT
  d.faixa_etaria,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.faixa_etaria
ORDER BY custo_medio DESC;

-- H4: Faixa de IMC + tabagismo x custo médio
SELECT
  d.faixa_imc, d.fumante,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.faixa_imc, d.fumante
ORDER BY custo_medio DESC;

-- H5a: IMC médio (bruto) por número de filhos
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

-- H5b: Custo médio por tabagismo e número de filhos
SELECT
  d.fumante, d.qts_filhos,
  ROUND(AVG(f.charges), 2) AS custo_medio,
  COUNT(*) AS qtd_beneficiarios
FROM fato_custos f
JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
GROUP BY d.fumante, d.qts_filhos
ORDER BY qts_filhos DESC;
