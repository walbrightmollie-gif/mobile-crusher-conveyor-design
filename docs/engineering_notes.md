# Engineering notes and boundary conditions

## 1. Confirmed concept inputs
The 8000 mm dimension is confirmed as the distance measured **along the conveyor belt centerline path between the tail drum axis and the head drum axis**. The fixed section is 6000 mm and the folding head section is 2000 mm, summing to 8000 mm along that path.

The JSON file is the single source of truth for the initial concept inputs.

## 2. Geometry and calculation scope
The basic horizontal-projection and vertical-rise calculations use the 8000 mm centerline path length and assume the conveyor is fully unfolded in its conveying position, with the entire path treated as straight at the selected operating incline. These calculations do not represent the folded transport pose or the local belt path around the folding hinge.

At 8 m straight centerline length, nominal 20° rise is approximately 2736 mm; 15° and 25° are approximately 2071 mm and 3381 mm. These values are geometric projections only and depend on the straight, fully-unfolded pose assumption.

## 3. Capacity and material data
250 t/h converts to 69.444 kg/s. This is a mass-flow conversion only. A capacity check requires, at minimum, material bulk density by material, belt speed, trough geometry, surcharge angle, loading condition and suitable loading/impact assumptions. Construction waste is especially variable and must be characterized.

## 4. Fold section
The VBA sketch depicts a conceptual 90° downward fold relative to the fixed-section direction. Verify the actual hinge axis, rotation convention, clearance envelope, belt slack/take-up strategy, transition idlers, belt support, mechanical stops, transport locking and belt path through the hinge. A geometric sketch is not a kinematic or interference study.

## 5. Hydraulic and structural design
Cylinder mounting coordinates, stroke, force, buckling, pin bearing, pressure, relief settings, hose routing and synchronization are not supplied. No actuator sizing is performed. No structural stress, weld, local buckling, fatigue, transport, lifting or stability calculation is performed. Q355B is recorded as the proposed frame material only.

## 6. Required next engineering inputs
Provide belt speed and trough/idler arrangement; provide bulk density and surcharge/gradation data for each material; define duty cycle and impact/start/stop cases; provide component masses and center-of-gravity envelope; define hydraulic system pressure and packaging constraints; establish belt slack/take-up and hinge-transition details; and establish applicable machinery safety and transport requirements.
