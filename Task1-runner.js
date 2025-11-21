import fs from 'fs';
import path from 'path';
import csv from 'csv-parser'; // npm install csv-parser

// Simple logger
const log = (message) => {
  const timestamp = new Date().toISOString();
  console.log(`${timestamp} - ${message}`);
};

// Paths
const RAW = path.join(process.cwd(), 'data', 'raw.csv');
const CLEAN_CSV = path.join(process.cwd(), 'data', 'clean.csv');
const EXPORT_JSON = path.join(process.cwd(), 'data', 'export.json');

// Basic cleaning helpers
const fixHeaders = (row) => {
  const fixed = {};
  Object.keys(row).forEach((k) => {
    const h = k.trim().toLowerCase().replace(/\s+/g, '_').replace(/[^a-z0-9_]/g, '');
    fixed[h] = row[k];
  });
  return fixed;
};

const normalizeTypes = (row) => {
  const out = {};
  Object.entries(row).forEach(([k, v]) => {
    if (v === null || v === undefined) {
      out[k] = null;
      return;
    }
    const s = String(v).trim();
    if (s === '' || s.toLowerCase() === 'null' || s.toLowerCase() === 'n/a') {
      out[k] = null;
      return;
    }
    // Numbers
    if (!Number.isNaN(Number(s)) && s !== '') {
      out[k] = Number(s);
      return;
    }
    // Booleans
    if (['true', 'false'].includes(s.toLowerCase())) {
      out[k] = s.toLowerCase() === 'true';
      return;
    }
    out[k] = s;
  });
  return out;
};

const writeCSV = (rows, dest) => {
  if (!rows.length) {
    fs.writeFileSync(dest, '');
    return;
  }
  const headers = Object.keys(rows[0]);
  const lines = [headers.join(',')];
  rows.forEach((r) => {
    const line = headers.map((h) => {
      const v = r[h];
      if (v === null || v === undefined) return '';
      const s = String(v).replace(/"/g, '""');
      return `"${s}"`;
    }).join(',');
    lines.push(line);
  });
  fs.writeFileSync(dest, lines.join('\n'));
};

// Main
async function main() {
  log('Starting Task1 runner...');

  if (!fs.existsSync(path.join(process.cwd(), 'data'))) {
    log('No data folder found. Create `data/raw.csv` and re-run.');
    return;
  }

  if (!fs.existsSync(RAW)) {
    log(`File not found: ${RAW}`);
    return;
  }

  const rows = [];
  const columnsSet = new Set();

  await new Promise((resolve, reject) => {
    fs.createReadStream(RAW)
      .pipe(csv())
      .on('data', (row) => {
        const fixed = fixHeaders(row);
        Object.keys(fixed).forEach((k) => columnsSet.add(k));
        rows.push(fixed);
      })
      .on('end', () => resolve())
      .on('error', (err) => reject(err));
  });

  log(`Loaded ${rows.length} rows and ${columnsSet.size} columns from ${RAW}.`);

  log('Preview of raw data (first 5 rows):');
  console.log(rows.slice(0, 5));

  // Normalize types and handle nulls
  const cleaned = rows.map((r) => normalizeTypes(r));

  // Write outputs
  try {
    writeCSV(cleaned, CLEAN_CSV);
    fs.writeFileSync(EXPORT_JSON, JSON.stringify(cleaned, null, 2));
    log(`Wrote cleaned CSV to ${CLEAN_CSV} and JSON to ${EXPORT_JSON}`);
  } catch (err) {
    log(`Error writing outputs: ${err.message}`);
  }
}

// Run when called directly
if (process.argv[1] && process.argv[1].endsWith('Task1-runner.js')) {
  main().catch((e) => console.error(e));
}

//this is a data set consisting of various attributes such as name , date, age, and score
