// ============================================================
// Power Query (M) — Inventory Snapshot transformation
// Source: data/inventory_snapshot.csv
// Adds: Aging Bucket, Months of Cover, Stock Status
// ============================================================
let
    Source = Csv.Document(
        File.Contents("data/inventory_snapshot.csv"),
        [Delimiter = ",", Columns = 9, Encoding = 65001, QuoteStyle = QuoteStyle.None]
    ),
    PromotedHeaders = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    ChangedTypes = Table.TransformColumnTypes(PromotedHeaders, {
        {"sku", type text},
        {"category", type text},
        {"warehouse", type text},
        {"stock_qty", Int64.Type},
        {"unit_cost_inr", type number},
        {"stock_value_inr", type number},
        {"last_movement_date", type date},
        {"days_since_movement", Int64.Type},
        {"avg_monthly_demand", Int64.Type}
    }),

    // Aging bucket based on days since last movement
    AddedAgingBucket = Table.AddColumn(ChangedTypes, "aging_bucket", each
        if [days_since_movement] <= 30 then "0-30 days"
        else if [days_since_movement] <= 60 then "31-60 days"
        else if [days_since_movement] <= 90 then "61-90 days"
        else "90+ days",
        type text
    ),

    // How many months the current stock will last
    AddedMonthsOfCover = Table.AddColumn(AddedAgingBucket, "months_of_cover", each
        if [avg_monthly_demand] = 0 then 999
        else Number.Round([stock_qty] / [avg_monthly_demand], 1),
        type number
    ),

    // Simple stock health status for conditional formatting
    AddedStatus = Table.AddColumn(AddedMonthsOfCover, "stock_status", each
        if [days_since_movement] > 90 then "Dead / Slow"
        else if [days_since_movement] > 60 then "Slow"
        else if [days_since_movement] > 30 then "Watch"
        else "Healthy",
        type text
    )
in
    AddedStatus
