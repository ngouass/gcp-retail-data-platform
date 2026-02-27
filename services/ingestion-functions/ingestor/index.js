// index.js
// Simple HTTP Cloud Function (Node.js 20) that writes raw events to BigQuery.
//
// Required env vars:
//   PROJECT_ID   = your GCP project id
//   BQ_DATASET   = raw_dev (or raw)
//   BQ_TABLE     = orders_events (or navigation_events)
// Optional:
//   SOURCE       = "http" (default)

const { BigQuery } = require("@google-cloud/bigquery");

const bigquery = new BigQuery();

exports.main = async (req, res) => {
  try {
    if (req.method !== "POST") {
      return res.status(405).send("Use POST");
    }

    const projectId = process.env.PROJECT_ID;
    const datasetId = process.env.BQ_DATASET;
    const tableId = process.env.BQ_TABLE;

    if (!projectId || !datasetId || !tableId) {
      return res
        .status(500)
        .send("Missing env vars: PROJECT_ID, BQ_DATASET, BQ_TABLE");
    }

    // Accept JSON payload
    const payload = req.body;
    if (!payload || typeof payload !== "object") {
      return res.status(400).send("Body must be JSON");
    }

    const row = {
      event_id: payload.event_id || null,
      event_type: payload.event_type || null,
      event_ts: payload.event_ts || null, // store as STRING or TIMESTAMP in BQ schema
      ingestion_ts: new Date().toISOString(),
      source: process.env.SOURCE || "http",
      payload_json: JSON.stringify(payload), // raw payload as string
    };

    // Insert row
    await bigquery
      .dataset(datasetId)
      .table(tableId)
      .insert([row], { ignoreUnknownValues: true });

    return res.status(200).json({ ok: true });
  } catch (err) {
    // BigQuery insert errors are sometimes in err.name / err.errors
    console.error("Insert failed:", err);
    return res
      .status(500)
      .json({ ok: false, error: String(err.message || err) });
  }
};
