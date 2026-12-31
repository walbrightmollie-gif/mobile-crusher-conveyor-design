' SOLIDWORKS 2021 VBA — preliminary operating/folded side-elevation layout
' Import this module into a SOLIDWORKS VBA macro and run Main.
' Units: metres. Reference geometry only; not a production model.

Option Explicit

Dim swApp As SldWorks.SldWorks
Dim swModel As SldWorks.ModelDoc2
Dim swSketchMgr As SldWorks.SketchManager

Sub Main()
    Dim fixedLength As Double
    Dim foldingLength As Double
    Dim inclineDeg As Double
    Dim foldDeg As Double
    Dim fixedAngle As Double
    Dim foldedAngle As Double
    Dim hingeX As Double
    Dim hingeY As Double
    Dim operatingHeadX As Double
    Dim operatingHeadY As Double
    Dim foldedHeadX As Double
    Dim foldedHeadY As Double
    Dim markSize As Double
    Dim status As Boolean

    ' Keep synchronized with config/design_parameters.json.
    fixedLength = 6#
    foldingLength = 2#
    inclineDeg = 20#
    foldDeg = 90#
    markSize = 0.12

    Set swApp = Application.SldWorks
    Set swModel = swApp.NewPart
    If swModel Is Nothing Then
        MsgBox "Unable to create a new part document. Check the default part template.", vbCritical
        Exit Sub
    End If

    status = swModel.Extension.SelectByID2("Front Plane", "PLANE", 0, 0, 0, False, 0, Nothing, 0)
    If Not status Then
        MsgBox "Front Plane not found in the active template.", vbExclamation
        Exit Sub
    End If

    fixedAngle = inclineDeg * 3.14159265358979# / 180#
    foldedAngle = (inclineDeg - foldDeg) * 3.14159265358979# / 180#

    hingeX = fixedLength * Cos(fixedAngle)
    hingeY = fixedLength * Sin(fixedAngle)

    ' Fully unfolded operating position: both sections share the same incline.
    operatingHeadX = (fixedLength + foldingLength) * Cos(fixedAngle)
    operatingHeadY = (fixedLength + foldingLength) * Sin(fixedAngle)

    ' Transport/folded concept: head section rotates downward around the hinge.
    foldedHeadX = hingeX + foldingLength * Cos(foldedAngle)
    foldedHeadY = hingeY + foldingLength * Sin(foldedAngle)

    Set swSketchMgr = swModel.SketchManager
    swSketchMgr.InsertSketch True

    ' Fixed section, operating head section and folded head section.
    ' The fixed section is shared; the two head-section lines form a Y at the hinge.
    swSketchMgr.CreateLine 0#, 0#, 0#, hingeX, hingeY, 0#
    swSketchMgr.CreateLine hingeX, hingeY, 0#, operatingHeadX, operatingHeadY, 0#
    swSketchMgr.CreateLine hingeX, hingeY, 0#, foldedHeadX, foldedHeadY, 0#

    ' Small axis-center marks at tail, hinge, operating head and folded head.
    swSketchMgr.CreateLine -markSize, 0#, 0#, markSize, 0#, 0#
    swSketchMgr.CreateLine 0#, -markSize, 0#, 0#, markSize, 0#
    swSketchMgr.CreateLine hingeX - markSize, hingeY, 0#, hingeX + markSize, hingeY, 0#
    swSketchMgr.CreateLine hingeX, hingeY - markSize, 0#, hingeX, hingeY + markSize, 0#
    swSketchMgr.CreateLine operatingHeadX - markSize, operatingHeadY, 0#, operatingHeadX + markSize, operatingHeadY, 0#
    swSketchMgr.CreateLine operatingHeadX, operatingHeadY - markSize, 0#, operatingHeadX, operatingHeadY + markSize, 0#
    swSketchMgr.CreateLine foldedHeadX - markSize, foldedHeadY, 0#, foldedHeadX + markSize, foldedHeadY, 0#
    swSketchMgr.CreateLine foldedHeadX, foldedHeadY - markSize, 0#, foldedHeadX, foldedHeadY + markSize, 0#

    swSketchMgr.InsertSketch True
    swModel.ViewZoomtofit2
    swModel.ForceRebuild3 False

    MsgBox "Operating and folded reference layout created. Belt routing, clearances and mechanisms remain unverified.", vbInformation
End Sub
