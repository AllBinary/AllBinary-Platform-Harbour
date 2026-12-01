// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS Waypoint INHERIT WaypointBase
   VAR f_logUtil
   VAR f_basicArrayListUtil
   VAR f_ownerLayer
   VAR f_endList
   VAR f_paths
   METHOD initFields_Waypoint()
   METHOD jifaces()
   METHOD jinit_Waypoint_2(l_ownerLayer, l_sound)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD releaseCachedPaths_0()
   METHOD getPathsListFromCacheOnly_1(l_geographicMapCellPosition)
   METHOD getPathsListRunnable_1(l_geographicMapCellPosition)
   METHOD getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition)
   METHOD createPaths_1(l_startGeographicMapCellPosition)
   METHOD onEvent_1(l_eventObject)
   METHOD onBuildingEvent_1(l_event)
   METHOD clearPaths_0()
   METHOD reset_0()
   METHOD visit_1(l_unitLayer)
ENDCLASS

CREATE CLASS Waypoint_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Waypoint_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Waypoint_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Waypoint_jstatics
   RETURN Self

METHOD initFields_Waypoint() CLASS Waypoint
   Waypoint_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
    ::f_endList := Self:f_basicArrayListUtil:getImmutableInstance_0()
    ::f_paths := Self:f_basicArrayListUtil:f_NULL_ARRAY_OF_ARRAY
   RETURN Self

METHOD jifaces() CLASS Waypoint
   RETURN " BuildingEventListenerInterface " + ::WaypointBase:jifaces()

    
METHOD jinit_Waypoint_2(l_ownerLayer, l_sound) CLASS Waypoint
        ::WaypointBase:jinit_WaypointBase_1( l_sound )
        ::initFields_Waypoint()
        Self:f_ownerLayer := l_ownerLayer
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS Waypoint
   LOCAL l_geographicMapCompositeInterface, l_geographicMapInterface, l_tiledLayer
        ::WaypointBase:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
        l_geographicMapCompositeInterface := l_allBinaryGameLayerManager
        l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
        l_tiledLayer := l_geographicMapInterface:getAllBinaryTiledLayer_0()
        IF ( ! JR_Eq( Self:f_paths, Self:f_basicArrayListUtil:f_NULL_ARRAY_OF_ARRAY ) )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
        ENDIF
        Self:f_endList := Self:f_ownerLayer:getEndGeographicMapCellPositionList_0()
        Self:f_paths := JR_NewArray2( l_tiledLayer:getColumns_0(), l_tiledLayer:getRows_0(), NIL )
        ::clearPaths_0()
    RETURN NIL

    
METHOD releaseCachedPaths_0() CLASS Waypoint
   LOCAL l_columnIndex, l_rowIndex, l_pathsList
        l_columnIndex := Len( Self:f_paths )
        DO WHILE ( ( ( --l_columnIndex ) >= 0 ) )
            l_rowIndex := Len( Self:f_paths )
            DO WHILE ( ( ( --l_rowIndex ) >= 0 ) )
                l_pathsList := Self:f_paths[ l_columnIndex + 1 ][ l_rowIndex + 1 ]
                IF ( ! JR_Eq( l_pathsList, Self:f_basicArrayListUtil:getImmutableInstance_0() ) )
                    BasicGeographicMapExtractedPathsCacheFactory_jcls():getInstance_0():release_1( l_pathsList )
                ENDIF
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD getPathsListFromCacheOnly_1(l_geographicMapCellPosition) CLASS Waypoint
        RETURN Self:f_paths[ l_geographicMapCellPosition:getColumn_0() + 1 ][ l_geographicMapCellPosition:getRow_0() + 1 ]

    
METHOD getPathsListRunnable_1(l_geographicMapCellPosition) CLASS Waypoint
   LOCAL l_pathsList
        l_pathsList := Self:f_paths[ l_geographicMapCellPosition:getColumn_0() + 1 ][ l_geographicMapCellPosition:getRow_0() + 1 ]
        IF ( JR_Eq( l_pathsList, Self:f_basicArrayListUtil:getImmutableInstance_0() ) )
            l_pathsList := ::createPaths_1( l_geographicMapCellPosition )
            Self:f_paths[ l_geographicMapCellPosition:getColumn_0() + 1 ][ l_geographicMapCellPosition:getRow_0() + 1 ] := l_pathsList
        ENDIF
        RETURN l_pathsList

    
METHOD getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition) CLASS Waypoint
   LOCAL l_endGeographicMapCellPosition, l_index, jvforN81549
        l_endGeographicMapCellPosition := Self:f_basicArrayListUtil:getRandom_1( Self:f_endList )
        IF ( JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
            l_index := JR_I32( Self:f_endList:size_0() - 1 )
            jvforN81549 := .T.
            DO WHILE IIF( jvforN81549, ( jvforN81549 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_endGeographicMapCellPosition := Self:f_endList:get_1( l_index )
                IF ( ! JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
                    EXIT
                ENDIF
            ENDDO
        ENDIF
        RETURN l_endGeographicMapCellPosition

    
METHOD createPaths_1(l_startGeographicMapCellPosition) CLASS Waypoint
   LOCAL l_endGeographicMapCellPosition, l_geographicMapCompositeInterface, l_geographicMapInterface, l_raceTrackGeographicMap, l_raceTrackGeographicMapCellTypeFactory, l_customMapGenerator, l_customMapArray, l_pathFindingInfo, l_list
        IF ( Self:f_endList:size_0() == 0 )
            RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()
        ENDIF
        l_endGeographicMapCellPosition := ::getEndGeographicMapCellPosition_1( l_startGeographicMapCellPosition )
        IF ( l_endGeographicMapCellPosition == NIL )
            RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()
        ENDIF
        IF ( JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
            IF Self:f_ownerLayer:shouldHandleStartSameAsEnd_0()
                RETURN Self:f_basicArrayListUtil:getImmutableInstance_0()
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Start should not be End: " + JR_Str( Self:f_endList:size_0() ) ) ) ) )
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

    
METHOD onEvent_1(l_eventObject) CLASS Waypoint
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onBuildingEvent_1(l_event) CLASS Waypoint
        ::clearPaths_0()
    RETURN NIL

    
METHOD clearPaths_0() CLASS Waypoint
   LOCAL l_columnIndex, l_rowIndex
        l_columnIndex := Len( Self:f_paths )
        DO WHILE ( ( ( --l_columnIndex ) >= 0 ) )
            l_rowIndex := Len( Self:f_paths )
            DO WHILE ( ( ( --l_rowIndex ) >= 0 ) )
                Self:f_paths[ l_columnIndex + 1 ][ l_rowIndex + 1 ] := Self:f_basicArrayListUtil:getImmutableInstance_0()
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD reset_0() CLASS Waypoint
        ::getConnectedWaypointList_0():clear_0()
        ::releaseCachedPaths_0()
    RETURN NIL

    
METHOD visit_1(l_unitLayer) CLASS Waypoint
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



