# Engineering notes and boundary conditions

## 1. Confirmed concept inputs
The 8000 mm dimension is confirmed as the distance measured **along the conveyor belt centerline path between the tail drum axis and the head drum axis** in the fully unfolded conveying pose. The fixed section is 6000 mm and the folding head section is 2000 mm, summing to 8000 mm along that path.

The frame material is Q355B, with a **preliminary 5 mm plate thickness** selected as the current modeling input. This is a concept-stage assumption only; it is not a verified structural sizing result. The JSON file is the single source of truth for the initial concept inputs.

## 2. Operating and folded reference geometry
The side-elevation reference uses the tail drum axis as the origin. In the fully unfolded operating pose, both sections are collinear at the selected conveyor incline. In the folded concept pose, the fixed section remains at that incline and the 2000 mm head section rotates downward by 90° about the hinge at the end of the 6000 mm fixed section.

At nominal 20° incline, the straight 8 m operating centerline has a horizontal projection of approximately 7517.5 mm and a rise of approximately 2736.2 mm. The hinge is at approximately (5638.2, 2052.1) mm. After the conceptual 90° fold, the head drum axis is at approximately (6322.2, 172.7) mm in the side-elevation coordinate system. These are rigid-line geometric coordinates only, not verified transport-envelope dimensions.

The folded pose does not preserve the same straight 8 m line between drum axes in Euclidean space; the 8 m remains the sum of the two centerline segment lengths along the conveyor path. Actual belt path length through the hinge, belt slack/take-up, transition idlers and belt support must be designed separately.

## 3. Capacity and material data
250 t/h converts to 69.444 kg/s. This is a mass-flow conversion only. A capacity check requires, at minimum, material bulk density by material, belt speed, trough geometry, surcharge angle, loading condition and suitable loading/impact assumptions. Construction waste is especially variable and must be characterized.

## 4. Fold section
The SOLIDWORKS VBA macro draws the shared fixed section plus two alternative head-section centerlines: fully unfolded operating position and conceptual 90° downward-folded position. The lines are reference geometry only. Verify the actual hinge axis, rotation convention, clearance envelope, belt slack/take-up strategy, transition idlers, belt support, mechanical stops, transport locking and belt path through the hinge. This sketch is not a kinematic or interference study.

## 5. Hydraulic and structural design
Cylinder mounting coordinates, stroke, force, buckling, pin bearing, pressure, relief settings, hose routing and synchronization are not supplied. No actuator sizing is performed. No structural stress, weld, local buckling, fatigue, transport, lifting or stability calculation is performed. The 5 mm plate assumption must be checked against frame span/support spacing, distributed and impact loads, start/stop dynamics, folded-position loads, weld details and local buckling before detailed design or manufacture. Q355B is recorded as the proposed frame material only.

## 6. Required next engineering inputs
Provide belt speed and trough/idler arrangement; provide bulk density and surcharge/gradation data for each material; define duty cycle and impact/start/stop cases; provide component masses and center-of-gravity envelope; define hydraulic system pressure and packaging constraints; establish belt slack/take-up and hinge-transition details; and establish applicable machinery safety and transport requirements.
