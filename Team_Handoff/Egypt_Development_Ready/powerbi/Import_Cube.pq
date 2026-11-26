let
    // Set this to the extracted package folder, ending in a backslash.
    Folder = "C:\YourFolder\Egypt_Development_Ready\",
    Source = Csv.Document(File.Contents(Folder & "aggregates\dashboard_cube_quarterly.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    IntegerColumns = {"period_key","year","quarter","governorate_id","sex_code","residence_code","education_group_code","age_group_code","records_all_ages","records_age15plus","records_employed_15plus","records_unemployed_15plus","records_labor_force_15plus","low_labor_force_sample_flag"},
    DecimalColumns = {"population_15plus","employed_15plus","unemployed_15plus","labor_force_15plus","outside_labor_force_15plus","population_all_ages_survey_estimate","unemployment_rate_pct","participation_rate_pct","employment_to_population_pct","kish_effective_n_labor_force"},
    Typed = Table.TransformColumnTypes(Headers, List.Combine({List.Transform(IntegerColumns, each {_, Int64.Type}), List.Transform(DecimalColumns, each {_, type number})}), "en-US")
in
    Typed
