-- Popular dim_beneficiario a partir da raw_insurance, já transformada
INSERT INTO dim_beneficiario (sexo, regiao, faixa_etaria, faixa_imc, fumante, qts_filhos)
SELECT
  sex,
  region,
  CASE
    WHEN age BETWEEN 18 AND 24 THEN '18 a 24 anos'
    WHEN age BETWEEN 25 AND 34 THEN '25 a 34 anos'
    WHEN age BETWEEN 35 AND 44 THEN '35 a 44 anos'
    WHEN age BETWEEN 45 AND 54 THEN '45 a 54 anos'
    WHEN age BETWEEN 55 AND 64 THEN '55 a 64 anos'
  END,
  CASE
    WHEN bmi < 18.5 THEN 'Abaixo do peso'
    WHEN bmi >= 18.5 AND bmi < 25 THEN 'Peso normal (saudável)'
    WHEN bmi >= 25 AND bmi < 30 THEN 'Sobrepeso'
    WHEN bmi >= 30 AND bmi < 35 THEN 'Obesidade classe I'
    WHEN bmi >= 35 AND bmi < 40 THEN 'Obesidade classe II'
    WHEN bmi >= 40 THEN 'Obesidade classe III (Grave ou Mórbida)'
  END,
  CASE WHEN smoker = 'yes' THEN 1 ELSE 0 END,
  children
FROM raw_insurance;

-- Popular fato_custos, vinculando ao id_beneficiario correto via rowid
INSERT INTO fato_custos (id_beneficiario, charges)
SELECT rowid, charges FROM raw_insurance;

-- Checagem de integridade: não deve haver registros órfãos
SELECT COUNT(*) AS registros_orfaos
FROM fato_custos f
LEFT JOIN dim_beneficiario d ON f.id_beneficiario = d.id_beneficiario
WHERE d.id_beneficiario IS NULL;
