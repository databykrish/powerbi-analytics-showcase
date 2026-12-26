# Representative DAX measures (synthetic-data showcase)

```dax
Total Sales = SUM ( FactSales[SalesAmount] )
Target Sales = SUM ( FactSales[TargetAmount] )
Achievement % = DIVIDE ( [Total Sales], [Target Sales] )
Sales LY = CALCULATE ( [Total Sales], SAMEPERIODLASTYEAR ( DimDate[Date] ) )
Growth YoY % = DIVIDE ( [Total Sales] - [Sales LY], [Sales LY] )
Sales MoM % =
VAR Prev = CALCULATE ( [Total Sales], DATEADD ( DimDate[Date], -1, MONTH ) )
RETURN DIVIDE ( [Total Sales] - Prev, Prev )
Contribution % =
DIVIDE ( [Total Sales], CALCULATE ( [Total Sales], ALL ( DimProduct ) ) )
Pareto Cumulative % =
VAR CurrentSales = [Total Sales]
RETURN
DIVIDE (
    CALCULATE ( [Total Sales],
        FILTER ( ALL ( DimDistributor ),
            CALCULATE ( [Total Sales] ) >= CurrentSales ) ),
    CALCULATE ( [Total Sales], ALL ( DimDistributor ) ) )
Productivity per Employee = DIVIDE ( [Total Sales], [Headcount] )
Billing Efficiency % = DIVIDE ( [Billed on Time], [Total Bills] )
```
