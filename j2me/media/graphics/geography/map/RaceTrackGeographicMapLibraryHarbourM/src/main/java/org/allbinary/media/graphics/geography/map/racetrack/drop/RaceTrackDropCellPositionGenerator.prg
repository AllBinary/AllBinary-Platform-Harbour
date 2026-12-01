// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack.drop
#include "hbclass.ch"

CREATE CLASS RaceTrackDropCellPositionGenerator INHERIT BaseDropCellPositionGenerator
   VAR f_list
   VAR f_timeDelayHelper
   VAR f_STRAIGHTAWAY INIT 0
   VAR f_raceTrackGeographicMap
   VAR f_raceTrackGeographicMapCellTypeFactory
   VAR f_basicArrayListUtil
   MESSAGE initFields_RaceTrackDropCellPosi_d1a18dff50 METHOD jm1()
   MESSAGE jinit_RaceTrackDropCellPositionGenerator_0 METHOD jm2()
   METHOD init_0()
   METHOD isDropAllowedAt_1(l_geographicMapCellPosition)
   METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface)
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD drop_2(l_allBinaryLayerManager, l_index)
ENDCLASS

CREATE CLASS RaceTrackDropCellPositionGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackDropCellPositionGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackDropCellPositionGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackDropCellPositionGenerator_jstatics
   RETURN Self

METHOD jm1() CLASS RaceTrackDropCellPositionGenerator
   RaceTrackDropCellPositionGenerator_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_STRAIGHTAWAY := 4
    ::f_raceTrackGeographicMap := NullRaceTrackGeographicMap_jcls():f_NULL_RACE_TRACK_GEOGRAPHIC_MAP
    ::f_raceTrackGeographicMapCellTypeFactory := GeographicMapCellTypeFactory_jcls():getInstance_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS RaceTrackDropCellPositionGenerator
   ::BaseDropCellPositionGenerator:jinit_BaseDropCellPositionGenerator_0()
   ::initFields_RaceTrackDropCellPosi_d1a18dff50()
        Self:f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 10000 )
   RETURN Self

    
METHOD init_0() CLASS RaceTrackDropCellPositionGenerator
        Self:f_list:clear_0()
    RETURN NIL

    
METHOD isDropAllowedAt_1(l_geographicMapCellPosition) CLASS RaceTrackDropCellPositionGenerator
   LOCAL l_raceTrackGeographicMapCellType, l_raceTrackGeographicMapCellTypeFactory
        l_raceTrackGeographicMapCellType := Self:f_raceTrackGeographicMap:getCellTypeAt_1( l_geographicMapCellPosition )
        l_raceTrackGeographicMapCellTypeFactory := Self:f_raceTrackGeographicMapCellTypeFactory
        IF ( ( JR_Eq( l_raceTrackGeographicMapCellType, l_raceTrackGeographicMapCellTypeFactory:f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE ) ) .OR. ( JR_Eq( l_raceTrackGeographicMapCellType, l_raceTrackGeographicMapCellTypeFactory:f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD update_2(l_allBinaryGameLayerManager, l_geographicMapInterface) CLASS RaceTrackDropCellPositionGenerator
   LOCAL l_baseRaceTrackGeographicMap, l_roadGeographicMapCellHistory, l_trackedList, l_geographicMapCellPosition, l_lastIndex, l_total, l_ahead, l_index, jvforN72925, l_size, jvforN73360
        ::init_0()
        l_baseRaceTrackGeographicMap := l_geographicMapInterface
        Self:f_raceTrackGeographicMap := l_baseRaceTrackGeographicMap
        Self:f_raceTrackGeographicMapCellTypeFactory := l_baseRaceTrackGeographicMap:getGeographicMapCellTypeFactory_0()
        l_roadGeographicMapCellHistory := RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls():getInstance_0()
        l_trackedList := l_roadGeographicMapCellHistory:getTracked_0()
        l_geographicMapCellPosition := NIL
        l_lastIndex := JR_I32( l_trackedList:size_0() - 1 )
        l_total := 0
        l_ahead := 0
        l_index := l_lastIndex
        jvforN72925 := .T.
        DO WHILE IIF( jvforN72925, ( jvforN72925 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index > 0 ) )
            l_geographicMapCellPosition := l_trackedList:get_1( l_index )
            l_total := 0
            l_ahead := l_index
            DO WHILE ::isDropAllowedAt_1( l_trackedList:get_1( l_ahead ) )
                l_total++
                IF ( l_total > Self:f_STRAIGHTAWAY )
                    Self:f_list:add_1( l_geographicMapCellPosition )
                    EXIT
                ENDIF
                l_ahead++
                IF ( l_ahead > l_lastIndex )
                    EXIT
                ENDIF
            ENDDO
        ENDDO
        l_size := Self:f_list:size_0()
        l_index := JR_I32( l_size - 1 )
        jvforN73360 := .T.
        DO WHILE IIF( jvforN73360, ( jvforN73360 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            ::drop_2( l_allBinaryGameLayerManager, l_index )
        ENDDO
    RETURN NIL

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS RaceTrackDropCellPositionGenerator
   LOCAL l_index
        IF Self:f_timeDelayHelper:isTime_1( GameTickTimeDelayHelperFactory_jcls():getInstance_0():f_startTime )
            l_index := Self:f_basicArrayListUtil:getRandomIndex_1( Self:f_list )
            ::drop_2( l_allBinaryLayerManager, l_index )
        ENDIF
    RETURN NIL

    
METHOD drop_2(l_allBinaryLayerManager, l_index) CLASS RaceTrackDropCellPositionGenerator
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )



