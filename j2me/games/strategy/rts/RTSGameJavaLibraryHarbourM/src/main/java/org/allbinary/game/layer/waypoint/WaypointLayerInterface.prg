// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointLayerInterface INHERIT JObject
   METHOD jinit_WaypointLayerInterface_0()
   METHOD init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList)
   METHOD getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition)
   METHOD setClosestGeographicMapCellHistory_1(l_pathsList)
   METHOD teleportTo_1(l_geographicMapCellPosition)
   METHOD setLoad_1(l_resource)
   MESSAGE getSurroundingGeographicMapCellP_bc9e72174c METHOD jm1()
   METHOD isSelected_0()
   METHOD shouldAddWaypointFromBuilding_0()
   METHOD isShowMoreCaptionStates_0()
   METHOD trackTo_1(l_reason)
   METHOD trackToDXY_2(l_dx, l_dy)
   METHOD buildingChase_2(l_allbinaryLayer, l_cellPosition)
   METHOD getTrackingEvent_0()
   METHOD allStop_0()
   METHOD isWaypointListEmptyOrOnlyTargets_0()
   METHOD getCurrentGeographicMapCellPosition_0()
   METHOD getTopLeftGeographicMapCellPosition_0()
   METHOD getCaptionAnimationHelper_0()
   METHOD getWaypointBehavior_0()
   METHOD getWaypointLogHelper_0()
   METHOD getWaypoint2LogHelper_0()
   METHOD getWaypointRunnableLogHelper_0()
ENDCLASS

CREATE CLASS WaypointLayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointLayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointLayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointLayerInterface_jstatics
   RETURN Self

METHOD jinit_WaypointLayerInterface_0() CLASS WaypointLayerInterface
   RETURN Self

    
METHOD init_2(l_geographicMapCellHistory, l_geographicMapCellPositionBasicArrayList) CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "init" ) )
   RETURN NIL

    
METHOD getMoveOutOfBuildAreaPath_1(l_geographicMapCellPosition) CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getMoveOutOfBuildAreaPath" ) )
   RETURN NIL

    
METHOD setClosestGeographicMapCellHistory_1(l_pathsList) CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "setClosestGeographicMapCellHistory" ) )
   RETURN NIL

    
METHOD teleportTo_1(l_geographicMapCellPosition) CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "teleportTo" ) )
   RETURN NIL

    
METHOD setLoad_1(l_resource) CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "setLoad" ) )
   RETURN NIL

    
METHOD jm1() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getSurroundingGeographicMapCellPositionList" ) )
   RETURN NIL

    
METHOD isSelected_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "isSelected" ) )
   RETURN NIL

    
METHOD shouldAddWaypointFromBuilding_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "shouldAddWaypointFromBuilding" ) )
   RETURN NIL

    
METHOD isShowMoreCaptionStates_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "isShowMoreCaptionStates" ) )
   RETURN NIL

    
METHOD trackTo_1(l_reason) CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "trackTo" ) )
   RETURN NIL

    
METHOD trackToDXY_2(l_dx, l_dy) CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "trackToDXY" ) )
   RETURN NIL

    
METHOD buildingChase_2(l_allbinaryLayer, l_cellPosition) CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "buildingChase" ) )
   RETURN NIL

    
METHOD getTrackingEvent_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getTrackingEvent" ) )
   RETURN NIL

    
METHOD allStop_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "allStop" ) )
   RETURN NIL

    
METHOD isWaypointListEmptyOrOnlyTargets_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "isWaypointListEmptyOrOnlyTargets" ) )
   RETURN NIL

    
METHOD getCurrentGeographicMapCellPosition_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getCurrentGeographicMapCellPosition" ) )
   RETURN NIL

    
METHOD getTopLeftGeographicMapCellPosition_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getTopLeftGeographicMapCellPosition" ) )
   RETURN NIL

    
METHOD getCaptionAnimationHelper_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getCaptionAnimationHelper" ) )
   RETURN NIL

    
METHOD getWaypointBehavior_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getWaypointBehavior" ) )
   RETURN NIL

    
METHOD getWaypointLogHelper_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getWaypointLogHelper" ) )
   RETURN NIL

    
METHOD getWaypoint2LogHelper_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getWaypoint2LogHelper" ) )
   RETURN NIL

    
METHOD getWaypointRunnableLogHelper_0() CLASS WaypointLayerInterface
   Break( JR_AbstractMethod( "getWaypointRunnableLogHelper" ) )
   RETURN NIL



