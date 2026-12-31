' SOLIDWORKS 2021 VBA — preliminary side-elevation reference sketch
' Import this module into a SOLIDWORKS VBA macro and run Main.
' Units: metres. This is a conceptual centerline sketch, not a production model.

Option Explicit

Dim swApp As SldWorks.SldWorks
Dim swModel As SldWorks.ModelDoc2
Dim swSketchMgr As SldWorks.SketchManager

Sub Main()
    Dim fixedLength As Double
    Dim foldingLength As Double
    Dim inclineDeg As Double
    Dim foldDeg As Double
    Dim hingeX As Double
    Dim hingeY As Double
    Dim fixedAngle As Double
    Dim foldedAngle As Double
    Dim endX As Double
    Dim endY As Double
    Dim status As Long

    ' Keep synchronized with config/design_parameters.json.
    fixedLength = 6#
    foldingLength = 2#
    inclineDeg = 20#
    foldDeg = 90#

    Set swApp = Application.SldWorks
    Set swModel = swApp.NewDocument("", 0, 0, 0)
    If swModel Is Nothing Then
        MsgBox "Unable to create a new part document. Check the active SOLIDWORKS template.", vbCritical
        Exit Sub
    End If

    status = swModel.Extension.SelectByID2("Front Plane", "PLANE", 0, 0, 0, False, 0, Nothing, 0)
    If Not status Then
        MsgBox "Front Plane not found in the active template.", vbExclamation
        Exit Sub
    End If

    Set swSketchMgr = swModel.SketchManager
    swSketchMgr.InsertSketch True

    fixedAngle = inclineDeg * 3.14159265358979# / 180#
    foldedAngle = (inclineDeg - foldDeg) * 3.14159265358979# / 180#

    hingeX = fixedLength * Cos(fixedAngle)
    hingeY = fixedLength * Sin(fixedAngle)
    endX = hingeX + foldingLength * Cos(foldedAngle)
    endY = hingeY + foldingLength * Sin(foldedAngle)

    ' Main fixed-section centerline and downward-folded head-section centerline.
    swSketchMgr.CreateLine 0#, 0#, 0#, hingeX, hingeY, 0#
    swSketchMgr.CreateLine hingeX, hingeY, 0#, endX, endY, 0#

    swSketchMgr.InsertSketch True
    swModel.ViewZoomtofit2
    swModel.ForceRebuild3 False

    MsgBox "Concept layout sketch created. Review dimensions and clearances before engineering use.", vbInformation
End Sub
