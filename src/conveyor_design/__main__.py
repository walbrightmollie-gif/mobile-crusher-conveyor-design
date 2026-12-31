"""CLI: python -m conveyor_design --config config/design_parameters.json"""

import argparse
import json
from pathlib import Path

from .calculations import (
    calculate_capacity_mass_flow,
    calculate_folded_geometry,
    calculate_incline_geometry,
    validate_parameters,
)


def main() -> int:
    parser = argparse.ArgumentParser(description="Preliminary conveyor geometry calculator")
    parser.add_argument("--config", required=True, help="Path to design parameter JSON")
    args = parser.parse_args()
    data = json.loads(Path(args.config).read_text(encoding="utf-8"))
    errors = validate_parameters(data)
    if errors:
        for error in errors:
            print(f"ERROR: {error}")
        return 2

    conveyor = data["conveyor"]
    total = float(conveyor["drum_center_distance_mm"])
    fixed = float(conveyor["fixed_section_length_mm"])
    folding = float(conveyor["folding_section_length_mm"])
    fold_angle = float(conveyor["head_fold_angle_deg"])
    flow = calculate_capacity_mass_flow(float(conveyor["capacity_tph"]))
    print("PRELIMINARY RESULTS — NOT A DESIGN VERIFICATION")
    print(f"Mass flow: {flow['kilograms_per_second']:.3f} kg/s")
    for angle in (
        float(conveyor["incline_min_deg"]),
        float(conveyor["nominal_incline_deg"]),
        float(conveyor["incline_max_deg"]),
    ):
        result = calculate_incline_geometry(total, angle)
        print(
            f"Operating {angle:.1f} deg: horizontal={result['horizontal_projection_mm']:.1f} mm, "
            f"rise={result['vertical_rise_mm']:.1f} mm"
        )

    nominal = float(conveyor["nominal_incline_deg"])
    folded = calculate_folded_geometry(fixed, folding, nominal, fold_angle)
    print("Nominal folded-pose side elevation (tail drum axis is origin):")
    print(
        f"  Hinge: X={folded['hinge_x_mm']:.1f} mm, Y={folded['hinge_y_mm']:.1f} mm"
    )
    print(
        f"  Operating head axis: X={folded['operating_head_x_mm']:.1f} mm, "
        f"Y={folded['operating_head_y_mm']:.1f} mm"
    )
    print(
        f"  Folded head axis: X={folded['folded_head_x_mm']:.1f} mm, "
        f"Y={folded['folded_head_y_mm']:.1f} mm "
        f"(head section angle {folded['folded_section_angle_deg']:.1f} deg)"
    )
    print("NOTE: Folded pose is a rigid-line concept only; belt routing, slack, hinge clearance and interference are not checked.")
    print("NOTE: Throughput conversion is not a belt capacity check.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
