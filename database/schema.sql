-- Proposed SQLite relational structure, schema version 1.
PRAGMA foreign_keys = ON;

CREATE TABLE command_receipt (
  workspace_id TEXT NOT NULL, command_id TEXT NOT NULL, actor_id TEXT NOT NULL,
  payload_sha256 TEXT NOT NULL, result_json TEXT NOT NULL, revision INTEGER NOT NULL,
  PRIMARY KEY (workspace_id, command_id)
);
CREATE TABLE audit_event (
  sequence INTEGER PRIMARY KEY, workspace_id TEXT NOT NULL, command_id TEXT NOT NULL,
  occurred_utc_ms INTEGER NOT NULL, kind TEXT NOT NULL, subject_id TEXT NOT NULL,
  details_json TEXT NOT NULL,
  FOREIGN KEY (workspace_id, command_id) REFERENCES command_receipt(workspace_id, command_id)
);
CREATE TABLE publication (
  publication_id TEXT PRIMARY KEY, input_revision_id TEXT NOT NULL,
  payload_json TEXT NOT NULL, payload_sha256 TEXT NOT NULL,
  manifest_sha256 TEXT, export_status TEXT NOT NULL
    CHECK (export_status IN ('PENDING','READY','FAILED'))
);
CREATE TABLE job (
  job_id TEXT PRIMARY KEY, input_revision_id TEXT NOT NULL, kind TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('QUEUED','RUNNING','CANCELLED','FAILED','VALIDATED','SELECTED')),
  progress INTEGER NOT NULL CHECK (progress BETWEEN 0 AND 100), result_id TEXT
);

CREATE TABLE style_revision (
  style_revision_id TEXT PRIMARY KEY, style_id TEXT NOT NULL,
  predecessor_id TEXT REFERENCES style_revision(style_revision_id),
  base_size_id TEXT NOT NULL, digest TEXT NOT NULL, definition_json TEXT NOT NULL
);
CREATE TABLE size_entry (
  style_revision_id TEXT NOT NULL REFERENCES style_revision(style_revision_id), size_id TEXT NOT NULL,
  display_order INTEGER NOT NULL, label TEXT NOT NULL,
  PRIMARY KEY (style_revision_id, size_id), UNIQUE (style_revision_id, display_order)
);
CREATE TABLE measurement_point (
  style_revision_id TEXT NOT NULL REFERENCES style_revision(style_revision_id), point_id TEXT NOT NULL,
  kind TEXT NOT NULL CHECK (kind IN ('GRADED','DERIVED')), definition_json TEXT NOT NULL,
  tolerance_minus INTEGER NOT NULL CHECK (tolerance_minus >= 0),
  tolerance_plus INTEGER NOT NULL CHECK (tolerance_plus >= 0),
  PRIMARY KEY (style_revision_id, point_id)
);
CREATE TABLE grade_step (
  style_revision_id TEXT NOT NULL, point_id TEXT NOT NULL, lower_size_id TEXT NOT NULL,
  upper_size_id TEXT NOT NULL, units INTEGER NOT NULL,
  PRIMARY KEY (style_revision_id, point_id, lower_size_id, upper_size_id),
  CHECK (lower_size_id <> upper_size_id),
  FOREIGN KEY (style_revision_id, point_id) REFERENCES measurement_point(style_revision_id, point_id),
  FOREIGN KEY (style_revision_id, lower_size_id) REFERENCES size_entry(style_revision_id, size_id),
  FOREIGN KEY (style_revision_id, upper_size_id) REFERENCES size_entry(style_revision_id, size_id)
);
CREATE TABLE override_revision (
  override_id TEXT PRIMARY KEY, style_revision_id TEXT NOT NULL, size_id TEXT NOT NULL, point_id TEXT NOT NULL,
  units INTEGER NOT NULL, reviewer_id TEXT NOT NULL, reason TEXT NOT NULL, raw_target_digest TEXT NOT NULL,
  UNIQUE (style_revision_id, size_id, point_id),
  FOREIGN KEY (style_revision_id, size_id) REFERENCES size_entry(style_revision_id, size_id),
  FOREIGN KEY (style_revision_id, point_id) REFERENCES measurement_point(style_revision_id, point_id)
);
CREATE TABLE sample_observation (
  observation_revision_id TEXT PRIMARY KEY, sample_id TEXT NOT NULL,
  predecessor_id TEXT REFERENCES sample_observation(observation_revision_id),
  style_revision_id TEXT NOT NULL, size_id TEXT NOT NULL, point_id TEXT NOT NULL,
  observed_units INTEGER, digest TEXT NOT NULL,
  FOREIGN KEY (style_revision_id, size_id) REFERENCES size_entry(style_revision_id, size_id),
  FOREIGN KEY (style_revision_id, point_id) REFERENCES measurement_point(style_revision_id, point_id)
);
CREATE TABLE fit_decision (
  decision_id TEXT PRIMARY KEY, style_revision_id TEXT NOT NULL REFERENCES style_revision(style_revision_id),
  observation_revision_id TEXT NOT NULL REFERENCES sample_observation(observation_revision_id),
  predecessor_id TEXT REFERENCES fit_decision(decision_id), reviewer_id TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('APPROVED','CHANGES_REQUIRED','ACCEPTED_EXCEPTION')),
  point_digest TEXT NOT NULL, target_digest TEXT NOT NULL, tolerance_digest TEXT NOT NULL,
  observation_digest TEXT NOT NULL, reason TEXT NOT NULL
);

PRAGMA user_version = 1;
