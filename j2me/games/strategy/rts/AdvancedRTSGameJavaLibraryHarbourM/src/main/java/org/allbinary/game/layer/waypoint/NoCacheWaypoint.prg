// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS NoCacheWaypoint INHERIT WaypointBase
   VAR f_ownerLayer
   METHOD initFields_NoCacheWaypoint()
   METHOD jifaces()
   METHOD jinit_NoCacheWaypoint_2(l_ownerLayer, l_sound)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD releaseCachedPaths_0()
   METHOD getPathsListFromCacheOnly_1(l_geographicMapCellPosition)
   METHOD getPathsListRunnable_1(l_geographicMapCellPosition)
   METHOD getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition)
   METHOD createPaths_1(l_startGeographicMapCellPosition)
   METHOD onEvent_1(l_eventObject)
   METHOD onBuildingEvent_1(l_event)
   METHOD reset_0()
   METHOD visit_1(l_unitLayer)
ENDCLASS

CREATE CLASS NoCacheWaypoint_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NoCacheWaypoint_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NoCacheWaypoint_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NoCacheWaypoint_jstatics
   RETURN Self

METHOD initFields_NoCacheWaypoint() CLASS NoCacheWaypoint
   NoCacheWaypoint_jcls()
   RETURN Self

METHOD jifaces() CLASS NoCacheWaypoint
   RETURN " BuildingEventListenerInterface " + ::WaypointBase:jifaces()

    
METHOD jinit_NoCacheWaypoint_2(l_ownerLayer, l_sound) CLASS NoCacheWaypoint
        ::WaypointBase:jinit_WaypointBase_1( l_sound )
        ::initFields_NoCacheWaypoint()
        Self:f_ownerLayer := l_ownerLayer
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS NoCacheWaypoint
        ::WaypointBase:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
    RETURN NIL

    
METHOD releaseCachedPaths_0() CLASS NoCacheWaypoint
    RETURN NIL

    
METHOD getPathsListFromCacheOnly_1(l_geographicMapCellPosition) CLASS NoCacheWaypoint
        RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()

    
METHOD getPathsListRunnable_1(l_geographicMapCellPosition) CLASS NoCacheWaypoint
        RETURN ::createPaths_1( l_geographicMapCellPosition )

    
METHOD getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition) CLASS NoCacheWaypoint
   LOCAL l_endList, l_endGeographicMapCellPosition, l_index, jvforN79727
        l_endList := Self:f_ownerLayer:getEndGeographicMapCellPositionList_0()
        l_endGeographicMapCellPosition := BasicArrayListUtil_jcls():getInstance_0():getRandom_1( l_endList )
        IF ( JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
            l_index := JR_I32( l_endList:size_0() - 1 )
            jvforN79727 := .T.
            DO WHILE IIF( jvforN79727, ( jvforN79727 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_endGeographicMapCellPosition := l_endList:get_1( l_index )
                IF ( ! JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
                    EXIT
                ENDIF
            ENDDO
        ENDIF
        RETURN l_endGeographicMapCellPosition

    
METHOD createPaths_1(l_startGeographicMapCellPosition) CLASS NoCacheWaypoint
   LOCAL l_endGeographicMapCellPosition, l_geographicMapCompositeInterface, l_geographicMapInterface, l_raceTrackGeographicMap, l_raceTrackGeographicMapCellTypeFactory, l_customMapGenerator, l_customMapArray, l_pathFindingInfo, l_list
        l_endGeographicMapCellPosition := ::getEndGeographicMapCellPosition_1( l_startGeographicMapCellPosition )
        IF ( l_endGeographicMapCellPosition == NIL )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
        ENDIF
        IF ( JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
            IF Self:f_ownerLayer:shouldHandleStartSameAsEnd_0()
                RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Start should not be End: " + JR_Str( l_endGeographicMapCellPosition ) ) ) ) )
            ENDIF
        ENDIF
        l_geographicMapCompositeInterface := Self:f_allBinaryGameLayerManagerP
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_raceTrackGeographicMap := l_geographicMapInterface
        l_raceTrackGeographicMapCellTypeFactory := l_raceTrackGeographicMap:getGeographicMapCellTypeFactory_0()
        l_customMapGenerator := l_raceTrackGeographicMap:getCustomMapGenerator_0()
        l_customMapGenerator:copyMapIntoCustomMap_0()
        l_customMapArray := l_customMapGenerator:getCustomMapArray_0()
        l_customMapArray[ l_startGeographicMapCellPosition:getRow_0() + 1 ][ l_startGeographicMapCellPosition:getColumn_0() + 1 ] := l_raceTrackGeographicMapCellTypeFactory:getStartType_0()
        l_customMapArray[ l_endGeographicMapCellPosition:getRow_0() + 1 ][ l_endGeographicMapCellPosition:getColumn_0() + 1 ] := l_raceTrackGeographicMapCellTypeFactory:getEndType_0()
        l_pathFindingInfo := PathFindingInfoFactory_jcls():getInstance_0():getInstancePathFindingInfo_2( l_raceTrackGeographicMap, l_customMapArray )
        l_list := PathGenerator_jcls():getInstance_0():getInstanceNoCache_3( l_geographicMapInterface, l_pathFindingInfo, 2 )
        IF ( l_list:size_0() < 1 )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Path may have been cleared by clearing caching" ) ) )
        ENDIF
        RETURN l_list

    
METHOD onEvent_1(l_eventObject) CLASS NoCacheWaypoint
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onBuildingEvent_1(l_event) CLASS NoCacheWaypoint
    RETURN NIL

    
METHOD reset_0() CLASS NoCacheWaypoint
        ::getConnectedWaypointList_0():clear_0()
    RETURN NIL

    
METHOD visit_1(l_unitLayer) CLASS NoCacheWaypoint
   LOCAL l_size, l_unitWaypointBehavior, l_rtsLayer
        IF ( ! JR_Eq( l_unitLayer:getGroupInterface_0()[ 1 ], Self:f_ownerLayer:getGroupInterface_0()[ 1 ] ) )
            RETURN NIL
        ENDIF
        l_size := ::getConnectedWaypointList_0():size_0()
        IF ( l_size > 0 )
            l_unitWaypointBehavior := l_unitLayer:getWaypointBehavior_0()
            DO WHILE ( ::getConnectedWaypointList_0():size_0() > 0 )
                l_rtsLayer := ::getConnectedWaypointList_0():get_1( 0 )
                IF l_rtsLayer:isDestroyed_0()
                    ::getConnectedWaypointList_0():remove_1( l_rtsLayer )
                ELSE
                    l_unitLayer:handleCost_1( Self:f_ownerLayer )
                    l_unitWaypointBehavior:insertWaypoint_2( 0, l_rtsLayer )
                    EXIT
                ENDIF
            ENDDO
        ENDIF
    RETURN NIL



