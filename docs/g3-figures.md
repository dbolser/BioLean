# G3 figures (generated, do not edit)

Written by `uv run python scripts/coverage/g3.py --write-figures`; `tests/test_g3_figures.py` fails if it
is stale. Regenerate it after any change to a disease model, checklist, mapping or evidence; never edit
it by hand. Per disease: the lowest of the four shares (G3's measure), the checklist that sets it, then
each checklist as covered of total (percent). The history of how each figure moved is in
`docs/g3-history.md`.

Headline: 0 of 10 large diseases at 90 percent or more, 5 of 100 small.

## Large diseases (10 of 10 have a checklist)

- Parkinson's disease (`parkinsons`): lowest 70.7 percent, set by symptoms; symptoms 41 of 58 (70.7), genes 28 of 39 (71.8), treatments 22 of 27 (81.5), steps 35 of 38 (92.1).
- Alzheimer's disease (`alzheimers`): lowest 70.6 percent, set by genes; symptoms 35 of 43 (81.4), genes 36 of 51 (70.6), treatments 7 of 7 (100.0), steps 26 of 31 (83.9).
- Type 2 diabetes (`type_2_diabetes`): lowest 13.6 percent, set by genes; symptoms 2 of 3 (66.7), genes 33 of 243 (13.6), treatments 22 of 41 (53.7), steps 8 of 13 (61.5).
- Type 1 diabetes (`type_1_diabetes`): lowest 41.9 percent, set by genes; symptoms 6 of 8 (75.0), genes 13 of 31 (41.9), treatments 6 of 6 (100.0), steps 10 of 13 (76.9).
- Rheumatoid arthritis (`rheumatoid_arthritis`): lowest 76.4 percent, set by genes; symptoms 28 of 36 (77.8), genes 55 of 72 (76.4), treatments 26 of 33 (78.8), steps 13 of 16 (81.2).
- Multiple sclerosis (`multiple_sclerosis`): lowest 53.3 percent, set by genes; symptoms 21 of 22 (95.5), genes 8 of 15 (53.3), treatments 22 of 27 (81.5), steps 10 of 13 (76.9).
- Asthma (`asthma`): lowest 27.4 percent, set by genes; symptoms 6 of 8 (75.0), genes 34 of 124 (27.4), treatments 17 of 35 (48.6), steps 10 of 10 (100.0).
- Coronary artery disease (`coronary_artery_disease`): lowest 14.9 percent, set by genes; symptoms 9 of 13 (69.2), genes 23 of 154 (14.9), treatments 1 of 2 (50.0), steps 6 of 7 (85.7).
- Tuberculosis (`tuberculosis`): lowest 0.0 percent, set by symptoms and treatments and steps (incomplete: a checklist is missing); symptoms 0 of 5 (0.0), genes no checklist, treatments 0 of 15 (0.0), steps 0 of 13 (0.0).
- Colorectal cancer (`colorectal_cancer`): lowest 43.6 percent, set by genes; symptoms 25 of 54 (46.3), genes 24 of 55 (43.6), treatments 7 of 16 (43.8), steps 7 of 13 (53.8).

## Small diseases (21 of 100 have a checklist)

- chronic granulomatous disease (`chronic_granulomatous_disease`): lowest 50.0 percent, set by symptoms; symptoms 30 of 60 (50.0), genes 6 of 6 (100.0), treatments 1 of 1 (100.0), steps 8 of 8 (100.0).
- atypical hemolytic-uremic syndrome (`atypical_hemolytic_uremic_syndrome`): lowest 90.5 percent, set by symptoms, at 90 or more; symptoms 19 of 21 (90.5), genes 7 of 7 (100.0), treatments 1 of 1 (100.0), steps 8 of 8 (100.0).
- Malaria (`malaria`): lowest 93.3 percent, set by symptoms, at 90 or more; symptoms 14 of 15 (93.3), genes 1 of 1 (100.0), treatments 18 of 18 (100.0), steps 14 of 14 (100.0).
- Cystic fibrosis (`cystic_fibrosis`): lowest 90.5 percent, set by symptoms, at 90 or more; symptoms 19 of 21 (90.5), genes 1 of 1 (100.0), treatments 11 of 11 (100.0), steps 27 of 29 (93.1).
- Sickle cell disease (`sickle_cell_disease`): lowest 96.4 percent, set by symptoms, at 90 or more; symptoms 27 of 28 (96.4), genes 1 of 1 (100.0), treatments 7 of 7 (100.0), steps 7 of 7 (100.0).
- Hemophilia A (`hemophilia_a`): lowest 37.5 percent, set by symptoms; symptoms 9 of 24 (37.5), genes 1 of 1 (100.0), treatments 17 of 19 (89.5), steps 4 of 6 (66.7).
- Phenylketonuria (`phenylketonuria`): lowest 77.8 percent, set by symptoms; symptoms 28 of 36 (77.8), genes 1 of 1 (100.0), treatments 2 of 2 (100.0), steps 16 of 17 (94.1).
- Huntington disease (`huntington_disease`): lowest 74.5 percent, set by symptoms; symptoms 35 of 47 (74.5), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 17 of 21 (81.0).
- Chronic obstructive pulmonary disease (`copd`): lowest 34.5 percent, set by genes; symptoms 15 of 19 (78.9), genes 10 of 29 (34.5), treatments 18 of 19 (94.7), steps 11 of 16 (68.8).
- Duchenne muscular dystrophy (`duchenne_muscular_dystrophy`): lowest 89.5 percent, set by steps; symptoms 37 of 39 (94.9), genes 1 of 1 (100.0), treatments 9 of 9 (100.0), steps 17 of 19 (89.5).
- Smith-Magenis syndrome (`smith_magenis_syndrome`): lowest 22.0 percent, set by symptoms; symptoms 24 of 109 (22.0), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 4 of 5 (80.0).
- neurofibromatosis type 1 (`neurofibromatosis_type_1`): lowest 38.2 percent, set by symptoms; symptoms 29 of 76 (38.2), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 11 of 12 (91.7).
- cerebrotendinous xanthomatosis (`cerebrotendinous_xanthomatosis`): lowest 50.7 percent, set by symptoms; symptoms 34 of 67 (50.7), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 11 of 11 (100.0).
- Gaucher disease (`gaucher_disease`): lowest 50.3 percent, set by symptoms; symptoms 74 of 147 (50.3), genes 1 of 1 (100.0), treatments 5 of 5 (100.0), steps 19 of 21 (90.5).
- Fabry disease (`fabry_disease`): lowest 74.6 percent, set by symptoms; symptoms 50 of 67 (74.6), genes 1 of 1 (100.0), treatments 4 of 4 (100.0), steps 18 of 18 (100.0).
- alpha-mannosidosis (`alpha_mannosidosis`): lowest 32.6 percent, set by symptoms; symptoms 30 of 92 (32.6), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 5 of 5 (100.0).
- achondroplasia (`achondroplasia`): lowest 81.0 percent, set by symptoms; symptoms 51 of 63 (81.0), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 10 of 11 (90.9).
- Rett syndrome (`rett_syndrome`): lowest 54.3 percent, set by symptoms; symptoms 25 of 46 (54.3), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 10 of 10 (100.0).
- adrenoleukodystrophy (`adrenoleukodystrophy`): lowest 31.5 percent, set by symptoms; symptoms 29 of 92 (31.5), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 10 of 10 (100.0).
- cystinosis (`cystinosis`): lowest 90.2 percent, set by symptoms, at 90 or more; symptoms 83 of 92 (90.2), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 7 of 7 (100.0).
- Friedreich ataxia (`friedreich_ataxia`): lowest 42.1 percent, set by symptoms; symptoms 24 of 57 (42.1), genes 1 of 1 (100.0), treatments 1 of 1 (100.0), steps 7 of 9 (77.8).
