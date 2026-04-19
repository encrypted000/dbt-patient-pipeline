{% docs stg_patients %}
The `stg_patients` model is the foundational patient-level dataset in the 
patients pipeline. It sources data directly from `raw.patients` and applies 
light cleaning — standardising gender casing and postcode formatting.

This model is the single source of truth for patient demographic information 
and should be used as the base for all patient-level analysis.
{% enddocs %}

{% docs stg_visits %}
The `stg_visits` model contains one record per hospital visit.
It links patients to their attendance history across all hospital sites.
Diagnosis codes follow the ICD-10 classification system.
{% enddocs %}

{% docs stg_lab_results %}
The `stg_lab_results` model contains individual laboratory test results.
Key tests include eGFR and Creatinine which are critical indicators 
of kidney function in the RaDaR registry context.
{% enddocs %}