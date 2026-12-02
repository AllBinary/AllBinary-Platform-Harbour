// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WorkWaypoint INHERIT Waypoint
   METHOD initFields_WorkWaypoint()
   METHOD jinit_WorkWaypoint_1(l_ownerLayer)
   METHOD visit_1_UnitLayer(l_unitLayer)
   METHOD getType_0()
   METHOD visit_1_PathFindingLayerInterface(a1)
   METHOD visit_1(a1)
ENDCLASS

CREATE CLASS WorkWaypoint_jstatics
   VAR f_ID
   METHOD jclinit()
ENDCLASS

FUNCTION WorkWaypoint_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkWaypoint_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkWaypoint_jstatics
    ::f_ID := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 25 )
   RETURN Self

METHOD initFields_WorkWaypoint() CLASS WorkWaypoint
   WorkWaypoint_jcls()
   RETURN Self

    
METHOD jinit_WorkWaypoint_1(l_ownerLayer) CLASS WorkWaypoint
        ::Waypoint:jinit_Waypoint_2( l_ownerLayer, WorkSound_jcls():getInstance_0() )
        ::initFields_WorkWaypoint()
   RETURN Self

    
METHOD visit_1_UnitLayer(l_unitLayer) CLASS WorkWaypoint
   LOCAL l_size, l_occupyList, l_outOfResources, l_geologicalGeographicMapCellPosition, l_geologicalResource, l_index, l_maxResourceLoad, l_waypointInfoHudPaintable, l_unitWaypointBehavior, l_rtsLayer
        IF ( ! JR_Eq( l_unitLayer:getGroupInterface_0()[ 1 ], Self:f_ownerLayer:getGroupInterface_0()[ 1 ] ) )
            RETURN NIL
        ENDIF
        l_size := ::getConnectedWaypointList_0():size_0()
        IF ( l_size > 0 )
            l_occupyList := Self:f_ownerLayer:getGeographicMapCellPositionArea_0():getOccupyingGeographicMapCellPositionList_0()
            l_outOfResources := .T.
            l_geologicalGeographicMapCellPosition := NIL
            l_geologicalResource := NIL
            l_index := l_occupyList:size_0()
            DO WHILE ( ( ( --l_index ) >= 0 ) )
                l_geologicalGeographicMapCellPosition := l_occupyList:get_1( l_index )
                l_geologicalResource := l_geologicalGeographicMapCellPosition:getGeologicalResource_0()
                IF ( l_geologicalResource:getTotal_0() >= 1 )
                    l_outOfResources := .F.
                    l_maxResourceLoad := l_unitLayer:getMaxResourceLoad_0()
                    l_geologicalResource:remove_1( l_maxResourceLoad )
                    l_unitLayer:setLoad_1( l_maxResourceLoad )
                ENDIF
            ENDDO
            l_waypointInfoHudPaintable := Self:f_ownerLayer:getHudPaintable_0()
            IF ( JR_Eq( Self:f_ownerLayer, l_waypointInfoHudPaintable:getRtsLayer_0() ) )
                l_waypointInfoHudPaintable:updateSelectionInfo_0()
            ENDIF
            IF ( ! l_outOfResources )
                l_unitWaypointBehavior := l_unitLayer:getWaypointBehavior_0()
                l_rtsLayer := NIL
                DO WHILE ( ::getConnectedWaypointList_0():size_0() > 0 )
                    l_rtsLayer := ::getConnectedWaypointList_0():get_1( 0 )
                    IF l_rtsLayer:isDestroyed_0()
                        ::getConnectedWaypointList_0():remove_1( l_rtsLayer )
                    ELSE
                        l_unitWaypointBehavior:insertWaypoint_2( 0, l_rtsLayer )
                        EXIT
                    ENDIF
                ENDDO
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD getType_0() CLASS WorkWaypoint
        RETURN 2


METHOD visit_1_PathFindingLayerInterface(a1) CLASS WorkWaypoint
    RETURN __objSendMsg( ::Waypoint, "visit_1", a1 )

METHOD visit_1(a1) CLASS WorkWaypoint
    IF JR_IsA(a1, "UnitLayer")
        RETURN ::visit_1_UnitLayer(a1)
    ENDIF
    IF JR_IsA(a1, "PathFindingLayerInterface")
        RETURN ::visit_1_PathFindingLayerInterface(a1)
    ENDIF
    RETURN ::visit_1_UnitLayer(a1)


