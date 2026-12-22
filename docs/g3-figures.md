# G3 figures (generated, do not edit)

Written by `uv run python scripts/coverage/g3.py --write-figures`; `tests/test_g3_figures.py` fails if it
is stale. Regenerate it after any change to a disease model, checklist, mapping or evidence; never edit
it by hand. Per disease: the lowest of the four shares (G3's measure), the checklist that sets it, then
each checklist as covered of total (percent). The history of how each figure moved is in
`docs/g3-history.md`.

Headline: 0 of 10 large diseases at 90 percent or more, 4 of 100 small.

## Large diseases (10 of 10 have a checklist)

- Parkinson's disease (`parkinsons`): lowest 69.2 percent, set by genes; symptoms 41 of 58 (70.7), genes 27 of 39 (69.2), treatments 22 of 27 (81.5), steps 35 of 38 (92.1).
- Alzheimer's disease (`alzheimers`): lowest 62.8 percent, set by symptoms; symptoms 27 of 43 (62.8), genes 33 of 51 (64.7), treatments 7 of 7 (100.0), steps 26 of 31 (83.9).
- Type 2 diabetes (`type_2_diabetes`): lowest 12.8 percent, set by genes; symptoms 2 of 3 (66.7), genes 31 of 243 (12.8), treatments 22 of 41 (53.7), steps 8 of 13 (61.5).
- Type 1 diabetes (`type_1_diabetes`): lowest 9.7 percent, set by genes; symptoms 2 of 8 (25.0), genes 3 of 31 (9.7), treatments 6 of 6 (100.0), steps 4 of 13 (30.8).
- Rheumatoid arthritis (`rheumatoid_arthritis`): lowest 76.4 percent, set by genes; symptoms 28 of 36 (77.8), genes 55 of 72 (76.4), treatments 26 of 33 (78.8), steps 13 of 16 (81.2).
- Multiple sclerosis (`multiple_sclerosis`): lowest 6.7 percent, set by genes; symptoms 3 of 22 (13.6), genes 1 of 15 (6.7), treatments 13 of 27 (48.1), steps 1 of 13 (7.7).
- Asthma (`asthma`): lowest 24.2 percent, set by genes; symptoms 4 of 8 (50.0), genes 30 of 124 (24.2), treatments 17 of 35 (48.6), steps 10 of 10 (100.0).
- Coronary artery disease (`coronary_artery_disease`): lowest 3.9 percent, set by genes; symptoms 3 of 13 (23.1), genes 6 of 154 (3.9), treatments 1 of 2 (50.0), steps 1 of 7 (14.3).
- Tuberculosis (`tuberculosis`): lowest 0.0 percent, set by symptoms and treatments and steps (incomplete: a checklist is missing); symptoms 0 of 5 (0.0), genes no checklist, treatments 0 of 15 (0.0), steps 0 of 13 (0.0).
- Colorectal cancer (`colorectal_cancer`): lowest 37.0 percent, set by symptoms; symptoms 20 of 54 (37.0), genes 23 of 55 (41.8), treatments 7 of 16 (43.8), steps 7 of 13 (53.8).

## Small diseases (21 of 100 have a checklist)

- chronic granulomatous disease (`chronic_granulomatous_disease`): lowest 33.3 percent, set by symptoms; symptoms 20 of 60 (33.3), genes 6 of 6 (100.0), treatments 1 of 1 (100.0), steps 8 of 8 (100.0).
- atypical hemolytic-uremic syndrome (`atypical_hemolytic_uremic_syndrome`): lowest 90.5 percent, set by symptoms, at 90 or more; symptoms 19 of 21 (90.5), genes 7 of 7 (100.0), treatments 1 of 1 (100.0), steps 8 of 8 (100.0).
- Malaria (`malaria`): lowest 93.3 percent, set by symptoms, at 90 or more; symptoms 14 of 15 (93.3), genes 1 of 1 (100.0), treatments 18 of 18 (100.0), steps 14 of 14 (100.0).
- Cystic fibrosis (`cystic_fibrosis`): lowest 90.5 percent, set by symptoms, at 90 or more; symptoms 19 of 21 (90.5), genes 1 of 1 (100.0), treatments 11 of 11 (100.0), steps 27 of 29 (93.1).
- Sickle cell disease (`sickle_cell_disease`): lowest 96.4 percent, set by symptoms, at 90 or more; symptoms 27 of 28 (96.4), genes 1 of 1 (100.0), treatments 7 of 7 (100.0), steps 7 of 7 (100.0).
- Hemophilia A (`hemophilia_a`): lowest 20.8 percent, set by symptoms; symptoms 5 of 24 (20.8), genes 1 of 1 (100.0), treatments 17 of 19 (89.5), steps 3 of 6 (50.0).
- Phenylketonuria (`phenylketonuria`): lowest 69.4 percent, set by symptoms; symptoms 25 of 36 (69.4), genes 1 of 1 (100.0), treatments 2 of 2 (100.0), steps 16 of 17 (94.1).
- Huntington disease (`huntington_disease`): lowest 46.8 percent, set by symptoms; symptoms 22 of 47 (46.8), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 14 of 21 (66.7).
- Chronic obstructive pulmonary disease (`copd`): lowest 34.5 percent, set by genes; symptoms 13 of 19 (68.4), genes 10 of 29 (34.5), treatments 18 of 19 (94.7), steps 11 of 16 (68.8).
- Duchenne muscular dystrophy (`duchenne_muscular_dystrophy`): lowest 76.9 percent, set by symptoms; symptoms 30 of 39 (76.9), genes 1 of 1 (100.0), treatments 9 of 9 (100.0), steps 16 of 19 (84.2).
- Smith-Magenis syndrome (`smith_magenis_syndrome`): lowest 12.8 percent, set by symptoms; symptoms 14 of 109 (12.8), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 4 of 5 (80.0).
- neurofibromatosis type 1 (`neurofibromatosis_type_1`): lowest 17.1 percent, set by symptoms; symptoms 13 of 76 (17.1), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 9 of 12 (75.0).
- cerebrotendinous xanthomatosis (`cerebrotendinous_xanthomatosis`): lowest 17.9 percent, set by symptoms; symptoms 12 of 67 (17.9), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 7 of 11 (63.6).
- Gaucher disease (`gaucher_disease`): lowest 45.6 percent, set by symptoms; symptoms 67 of 147 (45.6), genes 1 of 1 (100.0), treatments 4 of 5 (80.0), steps 18 of 21 (85.7).
- Fabry disease (`fabry_disease`): lowest 70.1 percent, set by symptoms; symptoms 47 of 67 (70.1), genes 1 of 1 (100.0), treatments 4 of 4 (100.0), steps 18 of 18 (100.0).
- alpha-mannosidosis (`alpha_mannosidosis`): lowest 25.0 percent, set by symptoms; symptoms 23 of 92 (25.0), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 5 of 5 (100.0).
- achondroplasia (`achondroplasia`): lowest 63.5 percent, set by symptoms; symptoms 40 of 63 (63.5), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 10 of 11 (90.9).
- Rett syndrome (`rett_syndrome`): lowest 47.8 percent, set by symptoms; symptoms 22 of 46 (47.8), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 10 of 10 (100.0).
- adrenoleukodystrophy (`adrenoleukodystrophy`): lowest 21.7 percent, set by symptoms; symptoms 20 of 92 (21.7), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 9 of 10 (90.0).
- cystinosis (`cystinosis`): lowest 85.9 percent, set by symptoms; symptoms 79 of 92 (85.9), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 7 of 7 (100.0).
- Friedreich ataxia (`friedreich_ataxia`): lowest 33.3 percent, set by symptoms; symptoms 19 of 57 (33.3), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 7 of 9 (77.8).
