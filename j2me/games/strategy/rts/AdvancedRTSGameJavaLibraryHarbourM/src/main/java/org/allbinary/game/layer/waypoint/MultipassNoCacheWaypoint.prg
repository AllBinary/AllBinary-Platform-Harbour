// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS MultipassNoCacheWaypoint INHERIT WaypointBase
   VAR f_logUtil
   VAR f_ownerLayer
   METHOD initFields_MultipassNoCacheWaypoint()
   METHOD jifaces()
   METHOD jinit_MultipassNoCacheWaypoint_2(l_ownerLayer, l_sound)
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD releaseCachedPaths_0()
   METHOD getPathFindingInfo_1(l_geographicMapCellPosition)
   METHOD getPathsList_3(l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState)
   METHOD getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition)
   METHOD onEvent_1(l_eventObject)
   METHOD onBuildingEvent_1(l_event)
   METHOD reset_0()
   METHOD visit_1(l_unitLayer)
ENDCLASS

CREATE CLASS MultipassNoCacheWaypoint_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipassNoCacheWaypoint_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipassNoCacheWaypoint_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipassNoCacheWaypoint_jstatics
   RETURN Self

METHOD initFields_MultipassNoCacheWaypoint() CLASS MultipassNoCacheWaypoint
   MultipassNoCacheWaypoint_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS MultipassNoCacheWaypoint
   RETURN " BuildingEventListenerInterface " + ::WaypointBase:jifaces()

    
METHOD jinit_MultipassNoCacheWaypoint_2(l_ownerLayer, l_sound) CLASS MultipassNoCacheWaypoint
        ::WaypointBase:jinit_WaypointBase_1( l_sound )
        ::initFields_MultipassNoCacheWaypoint()
        Self:f_ownerLayer := l_ownerLayer
   RETURN Self

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS MultipassNoCacheWaypoint
        ::WaypointBase:setAllBinaryGameLayerManager_1( l_allBinaryGameLayerManager )
    RETURN NIL

    
METHOD releaseCachedPaths_0() CLASS MultipassNoCacheWaypoint
    RETURN NIL

    
METHOD getPathFindingInfo_1(l_geographicMapCellPosition) CLASS MultipassNoCacheWaypoint
   LOCAL l_startGeographicMapCellPosition, l_endGeographicMapCellPosition, l_geographicMapCompositeInterface, l_geographicMapInterface, l_raceTrackGeographicMap, l_raceTrackGeographicMapCellTypeFactory, l_customMapGenerator, l_customMapArray, l_pathFindingInfo
        l_startGeographicMapCellPosition := l_geographicMapCellPosition
        l_endGeographicMapCellPosition := ::getEndGeographicMapCellPosition_1( l_startGeographicMapCellPosition )
        IF ( l_endGeographicMapCellPosition == NIL )
            RETURN PathFindingInfo_jcls():f_NULL_PATH_FINDING_INFO
        ENDIF
        IF ( JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
            IF Self:f_ownerLayer:shouldHandleStartSameAsEnd_0()
                RETURN PathFindingInfo_jcls():f_NULL_PATH_FINDING_INFO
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
        RETURN l_pathFindingInfo

    
METHOD getPathsList_3(l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState) CLASS MultipassNoCacheWaypoint
   LOCAL jvrv, jvx := "", l_geographicMapCompositeInterface, l_geographicMapInterface, l_list, jvcN81067, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( l_pathFindingInfo == NIL )
                Self:f_logUtil:putF_3( ( e"pathFindingInfo: " + JR_Str( l_pathFindingInfo ) ), Self, e"getPathsList" )
                jvrv := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_geographicMapCompositeInterface := Self:f_allBinaryGameLayerManagerP
            l_geographicMapInterface := l_geographicMapCompositeInterface:getGeographicMapInterface_0()[ 1 ]
            l_list := PathGenerator_jcls():getInstance_0():createN_4( l_geographicMapInterface, l_pathFindingInfo, 2, l_multipassState )
            IF ( ( l_list != NIL ) .AND. ( ! JR_Eq( l_list, BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() ) ) )
                IF ( l_list:size_0() < 1 )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Path may have been cleared by clearing caching" ) ) )
                ENDIF
                jvrv := l_list
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN81067
            IF ValType( jvcN81067 ) != "C"
                jvcN81067 := JR_Caught( jvcN81067 )
                IF JR_InstanceOf( jvcN81067, "Exception" )
                l_e := jvcN81067
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getPathsList", l_e )
            RETURN BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
                ELSE
                    Break( jvcN81067 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getEndGeographicMapCellPosition_1(l_startGeographicMapCellPosition) CLASS MultipassNoCacheWaypoint
   LOCAL l_endList, l_endGeographicMapCellPosition, l_index, jvforN82021
        l_endList := Self:f_ownerLayer:getEndGeographicMapCellPositionList_0()
        l_endGeographicMapCellPosition := BasicArrayListUtil_jcls():getInstance_0():getRandom_1( l_endList )
        IF ( JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
            l_index := JR_I32( l_endList:size_0() - 1 )
            jvforN82021 := .T.
            DO WHILE IIF( jvforN82021, ( jvforN82021 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
                l_endGeographicMapCellPosition := l_endList:get_1( l_index )
                IF ( ! JR_Eq( l_startGeographicMapCellPosition, l_endGeographicMapCellPosition ) )
                    EXIT
                ENDIF
            ENDDO
        ENDIF
        RETURN l_endGeographicMapCellPosition

    
METHOD onEvent_1(l_eventObject) CLASS MultipassNoCacheWaypoint
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onBuildingEvent_1(l_event) CLASS MultipassNoCacheWaypoint
    RETURN NIL

    
METHOD reset_0() CLASS MultipassNoCacheWaypoint
        ::getConnectedWaypointList_0():clear_0()
    RETURN NIL

    
METHOD visit_1(l_unitLayer) CLASS MultipassNoCacheWaypoint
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



