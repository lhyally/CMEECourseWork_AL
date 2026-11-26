#!/usr/bin/env python3
"""Assertion-based tests for the Silwood tree survey cleaner."""

import csv
import subprocess
import sys
from pathlib import Path

from clean_silwood_trees import (
    FIELDS,
    ISSUE_FIELDS,
    OAK_COUNT_FIELDS,
    parse_number,
    validate_record,
    process_records,
    summarise_oaks,
    write_csv,
)

PROJECT_ROOT = Path(__file__).resolve().parents[1]


def make_record(record_id="ST001", **changes):
    """Create a valid survey record and optionally modify fields."""
    row = {
        "record_id": record_id,
        "location": "Silwood Bottom",
        "genus": "Quercus",
        "species": "robur",
        "distance_m": "10",
        "angle_degrees": "45",
    }
    row.update(changes)
    return row


def test_valid_record():
    """A valid record should be accepted and normalised."""
    row = make_record(
        location=" silwood bottom ",
        genus=" quercus ",
        species=" ROBUR ",
    )
    cleaned, issue = validate_record(row, 2, set())

    assert issue is None
    assert cleaned["record_id"] == "ST001"
    assert cleaned["location"] == "Silwood Bottom"
    assert cleaned["genus"] == "Quercus"
    assert cleaned["species"] == "robur"
    assert cleaned["distance_m"] == 10.0
    assert cleaned["angle_degrees"] == 45.0


def test_invalid_record():
    """An invalid measurement should reject the record."""
    row = make_record(distance_m="-5")
    cleaned, issue = validate_record(row, 3, set())

    assert cleaned is None
    assert issue["source_row"] == 3
    assert "distance_m out of range" in issue["reasons"]


def test_boundary_values():
    """Check inclusive and exclusive measurement limits."""
    cleaned, issue = validate_record(
        make_record(distance_m="100", angle_degrees="89.9"),
        2, set()
    )
    assert cleaned is not None
    assert issue is None

    for changes in (
        {"distance_m": "0"},
        {"distance_m": "100.1"},
        {"angle_degrees": "0"},
        {"angle_degrees": "90"},
    ):
        cleaned, issue = validate_record(
            make_record(**changes), 2, set()
        )
        assert cleaned is None
        assert issue is not None


def test_missing_and_unrecognised_values():
    """Reject missing fields and unrecognised taxa or locations."""
    for changes in (
        {"location": ""},
        {"location": "Unknown Wood"},
        {"genus": ""},
        {"genus": "Unknown"},
        {"species": ""},
        {"species": "unknown"},
        {"distance_m": ""},
        {"angle_degrees": ""},
        {"genus": "Acer", "species": "robur"},
    ):
        cleaned, issue = validate_record(
            make_record(**changes), 2, set()
        )
        assert cleaned is None
        assert issue is not None


def test_numeric_errors():
    """Reject nonnumeric and nonfinite measurements."""
    assert parse_number("12.5") == 12.5
    assert parse_number("") is None
    assert parse_number("abc") is None
    assert parse_number("nan") is None
    assert parse_number("inf") is None

    for value in ("abc", "nan", "inf"):
        cleaned, issue = validate_record(
            make_record(distance_m=value), 2, set()
        )
        assert cleaned is None
        assert "invalid distance_m" in issue["reasons"]


def test_duplicate_id():
    """An ID already accepted must not be accepted again."""
    cleaned, issue = validate_record(
        make_record(), 3, {"ST001"}
    )
    assert cleaned is None
    assert "duplicate record_id" in issue["reasons"]


def test_multiple_errors():
    """A rejected row should report all detected problems."""
    row = make_record(
        location="Unknown Wood",
        distance_m="-1",
        angle_degrees="90",
    )
    cleaned, issue = validate_record(row, 4, set())

    assert cleaned is None
    reasons = issue["reasons"].split(";")
    assert "invalid location" in reasons
    assert "distance_m out of range" in reasons
    assert "angle_degrees out of range" in reasons


def test_processing_and_oak_summary():
    """Rejected oaks must not contribute to oak counts."""
    rows = [
        make_record("ST001"),
        make_record("ST002", distance_m="-5"),
        make_record("ST003", species="petraea"),
        make_record(
            "ST004",
            genus="Acer",
            species="pseudoplatanus",
        ),
    ]

    original_rows = [row.copy() for row in rows]
    accepted, issues = process_records(rows)

    assert len(accepted) == 3
    assert len(issues) == 1
    assert {row["record_id"] for row in accepted} == {
        "ST001", "ST003", "ST004"
    }
    assert issues[0]["record_id"] == "ST002"
    assert rows == original_rows

    counts = summarise_oaks(accepted)
    assert counts == [
        {"species": "petraea", "count": 1},
        {"species": "robur", "count": 1},
    ]


def test_near_match_and_no_oaks():
    """A near match must not count as a valid oak species."""
    rows = [
        make_record("ST001", species="roburx"),
        make_record(
            "ST002",
            genus="Betula",
            species="pendula",
        ),
    ]
    accepted, issues = process_records(rows)

    assert len(accepted) == 1
    assert len(issues) == 1
    assert summarise_oaks(accepted) == []


def test_repeatability():
    """Processing identical inputs twice should give identical results."""
    rows = [
        make_record("ST001"),
        make_record("ST002", distance_m="0"),
    ]
    assert process_records(rows) == process_records(rows)


def test_write_csv(tmp_dir):
    """Verify headers and representative rows in all three tables."""
    accepted, issues = process_records([
        make_record("ST001"),
        make_record("ST002", distance_m="-1"),
    ])
    counts = summarise_oaks(accepted)

    outputs = (
        ("clean.csv", FIELDS, accepted),
        ("issues.csv", ISSUE_FIELDS, issues),
        ("oaks.csv", OAK_COUNT_FIELDS, counts),
    )

    for filename, fields, records in outputs:
        path = tmp_dir / filename
        write_csv(path, fields, records)
        with path.open(newline="", encoding="utf-8") as file:
            reader = csv.DictReader(file)
            assert reader.fieldnames == fields
            saved = list(reader)
            assert len(saved) == len(records)

    with (tmp_dir / "clean.csv").open(newline="") as file:
        clean_rows = list(csv.DictReader(file))
    assert clean_rows[0]["record_id"] == "ST001"

    with (tmp_dir / "issues.csv").open(newline="") as file:
        issue_rows = list(csv.DictReader(file))
    assert issue_rows[0]["record_id"] == "ST002"

    with (tmp_dir / "oaks.csv").open(newline="") as file:
        oak_rows = list(csv.DictReader(file))
    assert oak_rows == [{"species": "robur", "count": "1"}]


def test_import_does_not_run_main():
    """Importing the cleaner must not start the processing workflow."""
    result = subprocess.run(
        [sys.executable, "-c", "import clean_silwood_trees"],
        cwd=PROJECT_ROOT / "code",
        capture_output=True,
        text=True,
        check=True,
    )
    assert result.stdout == ""


def main():
    """Run all tests and report success."""
    import tempfile

    test_valid_record()
    test_invalid_record()
    test_boundary_values()
    test_missing_and_unrecognised_values()
    test_numeric_errors()
    test_duplicate_id()
    test_multiple_errors()
    test_processing_and_oak_summary()
    test_near_match_and_no_oaks()
    test_repeatability()
    test_import_does_not_run_main()

    with tempfile.TemporaryDirectory() as directory:
        test_write_csv(Path(directory))

    print("All Silwood tree survey tests passed.")


if __name__ == "__main__":
    main()
