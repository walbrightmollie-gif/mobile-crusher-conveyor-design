import json
from pathlib import Path

import pytest

from conveyor_design.calculations import (
    calculate_capacity_mass_flow,
    calculate_incline_geometry,
    validate_parameters,
)


CONFIG = Path(__file__).parents[1] / "config" / "design_parameters.json"


def test_project_configuration_is_consistent():
    data = json.loads(CONFIG.read_text(encoding="utf-8"))
    assert validate_parameters(data) == []


def test_capacity_conversion():
    result = calculate_capacity_mass_flow(250)
    assert result["kilograms_per_second"] == pytest.approx(69.4444444)


@pytest.mark.parametrize(
    ("angle", "expected_rise"),
    [(15, 2070.552), (20, 2736.161), (25, 3380.946)],
)
def test_vertical_rise_for_8m_centerline(angle, expected_rise):
    result = calculate_incline_geometry(8000, angle)
    assert result["vertical_rise_mm"] == pytest.approx(expected_rise, abs=0.01)


def test_fixed_and_folding_lengths_must_sum_to_total():
    data = json.loads(CONFIG.read_text(encoding="utf-8"))
    data["conveyor"]["folding_section_length_mm"] = 1900
    assert any("must equal" in e for e in validate_parameters(data))


def test_invalid_inputs_raise():
    with pytest.raises(ValueError):
        calculate_capacity_mass_flow(0)
    with pytest.raises(ValueError):
        calculate_incline_geometry(8000, 90)
