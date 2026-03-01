const { BigQuery } = require("@google-cloud/bigquery");
const bigquery = new BigQuery();

exports.main = async (event) => {
  try {
    const datasetId = process.env.BQ_DATASET;
    const tableId = process.env.BQ_TABLE;

    // Decode Pub/Sub message
    const messageBuffer = Buffer.from(event.data, "base64");
    const payload = JSON.parse(messageBuffer.toString());

    const row = {
      event_id: payload.event_id ?? null,
      event_type: payload.event_type ?? null,
      event_ts: new Date(payload.event_ts) ?? null,
      ingestion_ts: new Date().toISOString(),
      payload: JSON.stringify(payload),
    };

    await bigquery.dataset(datasetId).table(tableId).insert([row]);

    console.log("Inserted event:", payload.event_id);
  } catch (err) {
    console.error("Error processing event:", err);
    throw err; // important for retry
  }
};
