-- Proposed SQLite schema; customer-level records are not in the supplied dataset.
PRAGMA foreign_keys=ON;
CREATE TABLE ad_performance (ad_id TEXT PRIMARY KEY, report_date TEXT NOT NULL, campaign_name TEXT NOT NULL, channel TEXT NOT NULL, spend REAL NOT NULL CHECK(spend>=0), clicks INTEGER NOT NULL CHECK(clicks>=0), conversions INTEGER NOT NULL CHECK(conversions>=0), revenue REAL NOT NULL);
CREATE TABLE customer (customer_key TEXT PRIMARY KEY);
CREATE TABLE purchase (purchase_id TEXT PRIMARY KEY, customer_key TEXT NOT NULL REFERENCES customer(customer_key), purchased_at TEXT NOT NULL, revenue REAL NOT NULL, attributed_ad_id TEXT REFERENCES ad_performance(ad_id));
CREATE INDEX purchase_customer_date ON purchase(customer_key,purchased_at,purchase_id);
CREATE VIEW channel_performance AS SELECT channel,SUM(spend) AS spend,SUM(conversions) AS conversions,SUM(revenue) AS revenue, SUM(spend)/NULLIF(SUM(conversions),0) AS cost_per_conversion,SUM(revenue)/NULLIF(SUM(spend),0) AS roas FROM ad_performance GROUP BY channel;
CREATE VIEW first_purchase AS SELECT * FROM (SELECT p.*,ROW_NUMBER() OVER (PARTITION BY customer_key ORDER BY purchased_at,purchase_id) AS rn FROM purchase p) WHERE rn=1;
CREATE VIEW acquisition_by_ad AS SELECT a.ad_id,a.spend,COUNT(f.purchase_id) AS attributed_first_purchases,a.spend/NULLIF(COUNT(f.purchase_id),0) AS cost_per_attributed_first_purchase FROM ad_performance a LEFT JOIN first_purchase f ON a.ad_id=f.attributed_ad_id GROUP BY a.ad_id,a.spend;
