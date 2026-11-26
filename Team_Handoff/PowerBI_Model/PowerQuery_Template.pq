// Optional import helper. See POWER_BI_AR.md; basic Text/CSV import works too.
// Query1 named DataFolder: replace with the extracted PowerBI_Model/data directory.
"C:\YOUR_EXTRACTED_FOLDER\PowerBI_Model\data"

// Query2 named fxReadCsv: create a separate Blank Query and paste this function.
(TableName as text) as table =>
let
    Source = Csv.Document(File.Contents(DataFolder & "\" & TableName & ".csv"),
        [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    GovType = if List.Contains(Table.ColumnNames(Headers), "governorate_id")
        then Table.TransformColumnTypes(Headers, {{"governorate_id", Int64.Type}}, "en-US")
        else Headers
in
    GovType

// Separate query3 named DimGovernorate, for example:
let Source = fxReadCsv("DimGovernorate") in Source

// Create a query for each required table, replacing its name above.
// The helper types only governorate_id. Set remaining numeric/date/text types
// using column_types_and_aggregation.csv before Close & Apply.
