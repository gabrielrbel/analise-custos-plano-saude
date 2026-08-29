-- Exemplo de transformação: faixa etária e faixa de IMC via CASE WHEN
-- (usadas na carga da dim_beneficiario, ver 03_carga_dados.sql)

SELECT
  age,
  CASE
    WHEN age BETWEEN 18 AND 24 THEN '18 a 24 anos'
    WHEN age BETWEEN 25 AND 34 THEN '25 a 34 anos'
    WHEN age BETWEEN 35 AND 44 THEN '35 a 44 anos'
    WHEN age BETWEEN 45 AND 54 THEN '45 a 54 anos'
    WHEN age BETWEEN 55 AND 64 THEN '55 a 64 anos'
  END AS faixa_etaria,
  bmi,
  CASE
    WHEN bmi < 18.5 THEN 'Abaixo do peso'
    WHEN bmi >= 18.5 AND bmi < 25 THEN 'Peso normal (saudável)'
    WHEN bmi >= 25 AND bmi < 30 THEN 'Sobrepeso'
    WHEN bmi >= 30 AND bmi < 35 THEN 'Obesidade classe I'
    WHEN bmi >= 35 AND bmi < 40 THEN 'Obesidade classe II'
    WHEN bmi >= 40 THEN 'Obesidade classe III (Grave ou Mórbida)'
  END AS faixa_imc
FROM raw_insurance;
