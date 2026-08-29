SHOW TABLES;
DESCRIBE taxonomy;
DESCRIBE rfamseq;
DESCRIBE full_region;
DESCRIBE family;

SELECT COUNT(DISTINCT species) AS acacia_plant_types
FROM taxonomy
WHERE species LIKE '%Acacia%';

SELECT
    tx.species AS wheat_type,
    rf.length AS dna_sequence_length
FROM taxonomy AS tx
JOIN rfamseq AS rf
    ON tx.ncbi_id = rf.ncbi_id
WHERE tx.species LIKE '%wheat%'
   OR tx.species LIKE '%Triticum%'
ORDER BY rf.length DESC
LIMIT 1;

SELECT
    f.rfam_acc AS family_accession,
    f.rfam_id AS family_name,
    MAX(rf.length) AS max_sequence_length
FROM family AS f
JOIN full_region AS fr
    ON f.rfam_acc = fr.rfam_acc
JOIN rfamseq AS rf
    ON fr.rfamseq_acc = rf.rfamseq_acc
GROUP BY
    f.rfam_acc,
    f.rfam_id
HAVING MAX(rf.length) > 1000000
ORDER BY max_sequence_length DESC
LIMIT 15 OFFSET 120;





