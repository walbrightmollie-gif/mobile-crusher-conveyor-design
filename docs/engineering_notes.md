# Engineering notes and boundary conditions

## 1. Known concept inputs
The JSON file is the single source of truth for the initial concept inputs. The 6 m fixed section plus 2 m folding section currently sums to 8 m.

## 2. Geometry assumption requiring confirmation
The input field named `drum_center_distance_mm` is provisionally interpreted as total straight conveyor centerline length. This interpretation is only a calculation convention for the current prototype. Confirm whether 8000 mm actually means:
- straight belt centerline length;
- horizontal projection between pulley axes;
- pulley-axis center distance measured along a specified datum; or
- another installation dimension.

The calculated rise values are valid only under the first interpretation. At 8 m straight length, nominal 20° rise is approximately 2736 mm; 15° and 25° are approximately 2071 mm and 3381 mm.

## 3. Capacity and material data
250 t/h converts to 69.444 kg/s. This is a mass-flow conversion only. A capacity check requires, at minimum, material bulk density by material, belt speed, trough geometry, surcharge angle, loading condition and suitable loading/impact assumptions. Construction waste is especially variable and must be characterized.

## 4. Fold section
The VBA sketch depicts a conceptual 90° downward fold relative to the fixed-section direction. Verify the actual hinge axis, rotation convention, clearance envelope, belt slack/take-up strategy, transition idlers, belt support, mechanical stops and transport locking. A geometric sketch is not a kinematic or interference study.

## 5. Hydraulic and structural design
Cylinder mounting coordinates, stroke, force, buckling, pin bearing, pressure, relief settings, hose routing and synchronization are not supplied. No actuator sizing is performed. No structural stress, weld, local buckling, fatigue, transport, lifting or stability calculation is performed. Q355B is recorded as the proposed frame material only.

## 6. Required next engineering inputs
Confirm the 8000 mm dimension definition; provide belt speed and trough/idler arrangement; provide bulk density and surcharge/gradation data for each material; define duty cycle and impact/start/stop cases; provide component masses and center-of-gravity envelope; define hydraulic system pressure and packaging constraints; and establish applicable machinery safety and transport requirements.
