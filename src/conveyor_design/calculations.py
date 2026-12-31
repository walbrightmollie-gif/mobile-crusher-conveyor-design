"""Transparent preliminary calculations; no unprovided material properties are assumed."""

from __future__ import annotations

import math
from typing import Any


def validate_parameters(data: dict[str, Any]) -> list[str]:
    """Return validation errors; an empty list means required geometry is self-consistent."""
    errors: list[str] = []
    try:
        c = data["conveyor"]
        width = float(c["belt_width_mm"])
        total = float(c["drum_center_distance_mm"])
        fixed = float(c["fixed_section_length_mm"])
        folding = float(c["folding_section_length_mm"])
        nominal = float(c["nominal_incline_deg"])
        low = float(c["incline_min_deg"])
        high = float(c["incline_max_deg"])
        capacity = float(c["capacity_tph"])
        max_lump = float(c["maximum_lump_size_mm"])
    except (KeyError, TypeError, ValueError) as exc:
        return [f"Missing or invalid required parameter: {exc}"]

    if min(width, total, fixed, folding, capacity, max_lump) <= 0:
        errors.append("Lengths, capacity and maximum lump size must be positive.")
    if not 0 <= low <= nominal <= high < 90:
        errors.append("Incline angles must satisfy 0 <= min <= nominal <= max < 90 degrees.")
    if not math.isclose(fixed + folding, total, rel_tol=0.0, abs_tol=1e-6):
        errors.append("Fixed section plus folding section must equal the configured total length.")
    return errors


def calculate_capacity_mass_flow(capacity_tph: float) -> dict[str, float]:
    """Convert rated mass throughput; this does not verify belt cross-section capacity."""
    if capacity_tph <= 0:
        raise ValueError("capacity_tph must be positive")
    return {
        "tonnes_per_hour": float(capacity_tph),
        "kilograms_per_second": float(capacity_tph) * 1000.0 / 3600.0,
    }


def calculate_incline_geometry(length_mm: float, angle_deg: float) -> dict[str, float]:
    """Resolve a straight centerline length into horizontal projection and vertical rise."""
    if length_mm <= 0:
        raise ValueError("length_mm must be positive")
    if not 0 <= angle_deg < 90:
        raise ValueError("angle_deg must be in [0, 90)")
    angle = math.radians(angle_deg)
    return {
        "centerline_length_mm": float(length_mm),
        "angle_deg": float(angle_deg),
        "horizontal_projection_mm": float(length_mm) * math.cos(angle),
        "vertical_rise_mm": float(length_mm) * math.sin(angle),
    }
