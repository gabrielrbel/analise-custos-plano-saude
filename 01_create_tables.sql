-- Tabela de staging (dado bruto, sem transformação)
CREATE TABLE raw_insurance(
    age INTEGER,
    sex TEXT,
    bmi REAL,
    children INTEGER,
    smoker TEXT,
    region TEXT,
    charges REAL
);

-- Dimensão: atributos descritivos do beneficiário
CREATE TABLE dim_beneficiario(
  id_beneficiario INTEGER PRIMARY KEY,
  sexo VARCHAR(10),
  regiao VARCHAR(50),
  faixa_etaria TEXT,
  faixa_imc TEXT,
  fumante BOOLEAN,
  qts_filhos INT
);

-- Fato: medida de custo, ligada ao beneficiário
CREATE TABLE fato_custos(
    id_custo INTEGER PRIMARY KEY,
    id_beneficiario INTEGER REFERENCES dim_beneficiario(id_beneficiario),
    charges FLOAT
);
