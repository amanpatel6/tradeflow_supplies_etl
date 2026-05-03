import marimo

__generated_with = "0.23.4"
app = marimo.App(width="medium")


@app.cell
def _():
    import marimo as mo
    import duckdb
    import pandas as pd

    conn = duckdb.connect("tradeflow_supplies.duckdb")

    return duckdb, mo, pd


@app.cell
def _(duckdb, mo, pd):
    def _():
        conn = duckdb.connect("tradeflow_supplies.duckdb")

        checks = [
            ("Order items with no matching order", "SELECT COUNT(*) FROM main.dq_order_items_missing_orders"),
            ("Orders with no matching order items", "SELECT COUNT(*) FROM main.dq_orders_missing_from_order_items"),
            ("Order items with no matching product", "SELECT COUNT(*) FROM main.dq_order_items_missing_products"),
            ("Duplicate order IDs", "SELECT COUNT(*) FROM main.dq_duplicate_order_ids"),
            ("Duplicate customer IDs", "SELECT COUNT(*) FROM main.dq_duplicate_customer_ids"),
            ("Orders where total amount does not match order items", "SELECT COUNT(*) FROM main.dq_order_amount_mismatch"),
        ]

        rows = []
        for name, query in checks:
            count = conn.execute(query).fetchone()[0]
            rows.append(dict(check=name, failing_records=count))

        dq_summary = pd.DataFrame(rows)
        conn.close()
        return mo.ui.table(dq_summary)


    _()
    return


if __name__ == "__main__":
    app.run()
