// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS PathFindingLayerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PathFindingLayerInterface_0()
   METHOD getEndGeographicMapCellPositionList_0()
   METHOD shouldHandleStartSameAsEnd_0()
   METHOD getGeographicMapCellPositionArea_0()
   METHOD getHudPaintable_0()
   METHOD handleCost_1(l_ownerLayer)
   METHOD getParentLayer_0()
   METHOD getRTSLayer2LogHelper_0()
   METHOD setTarget_1(l_targetGameLayer)
ENDCLASS

CREATE CLASS PathFindingLayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PathFindingLayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PathFindingLayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PathFindingLayerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PathFindingLayerInterface
   RETURN " WaypointLayerInterface GameKeyEventSourceInterface GroupInterfaceCompositeInterface DestroyableInterface " + ::JObject:jifaces()

METHOD jinit_PathFindingLayerInterface_0() CLASS PathFindingLayerInterface
   RETURN Self

    
METHOD getEndGeographicMapCellPositionList_0() CLASS PathFindingLayerInterface
   Break( JR_AbstractMethod( "getEndGeographicMapCellPositionList" ) )
   RETURN NIL

    
METHOD shouldHandleStartSameAsEnd_0() CLASS PathFindingLayerInterface
   Break( JR_AbstractMethod( "shouldHandleStartSameAsEnd" ) )
   RETURN NIL

    
METHOD getGeographicMapCellPositionArea_0() CLASS PathFindingLayerInterface
   Break( JR_AbstractMethod( "getGeographicMapCellPositionArea" ) )
   RETURN NIL

    
METHOD getHudPaintable_0() CLASS PathFindingLayerInterface
   Break( JR_AbstractMethod( "getHudPaintable" ) )
   RETURN NIL

    
METHOD handleCost_1(l_ownerLayer) CLASS PathFindingLayerInterface
   Break( JR_AbstractMethod( "handleCost" ) )
   RETURN NIL

    
METHOD getParentLayer_0() CLASS PathFindingLayerInterface
   Break( JR_AbstractMethod( "getParentLayer" ) )
   RETURN NIL

    
METHOD getRTSLayer2LogHelper_0() CLASS PathFindingLayerInterface
   Break( JR_AbstractMethod( "getRTSLayer2LogHelper" ) )
   RETURN NIL

    
METHOD setTarget_1(l_targetGameLayer) CLASS PathFindingLayerInterface
   Break( JR_AbstractMethod( "setTarget" ) )
   RETURN NIL



