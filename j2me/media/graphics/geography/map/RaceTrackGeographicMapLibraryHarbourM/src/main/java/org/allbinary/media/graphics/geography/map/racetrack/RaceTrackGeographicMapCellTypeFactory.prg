// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackGeographicMapCellTypeFactory INHERIT GeographicMapCellTypeFactory
   VAR f_EMPTY_CELL_TYPE
   VAR f_EASY_CELL_TYPE
   VAR f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
   VAR f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
   VAR f_TOP_LEFT_TURN_ROAD_CELL_TYPE
   VAR f_TOP_RIGHT_TURN_ROAD_CELL_TYPE
   VAR f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
   VAR f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE
   VAR f_START_LINE_ROAD_CELL_TYPE
   VAR f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
   VAR f_FINISH_LINE_ROAD_CELL_TYPE
   MESSAGE initFields_RaceTrackGeographicMa_6d6957ab92 METHOD jm1()
   MESSAGE jinit_RaceTrackGeographicMapCell_ea92bf05ea METHOD jm2()
   METHOD getStartType_0()
   METHOD getEndType_0()
   METHOD getEmptyType_0()
   METHOD isPath_1(l_cellType)
ENDCLASS

CREATE CLASS RaceTrackGeographicMapCellTypeFactory_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RaceTrackGeographicMapCellTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackGeographicMapCellTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackGeographicMapCellTypeFactory_jstatics
    ::f_instanceC := RaceTrackGeographicMapCellTypeFactory():jinit_RaceTrackGeographicMapCell_ea92bf05ea()
   RETURN Self

METHOD jm1() CLASS RaceTrackGeographicMapCellTypeFactory
   RaceTrackGeographicMapCellTypeFactory_jcls()
    ::f_EMPTY_CELL_TYPE := GeographicMapCellType():jinit_GeographicMapCellType_2( 0, JR_I32( - ( 1 ) ) )
    ::f_EASY_CELL_TYPE := Self:f_EMPTY_CELL_TYPE
    ::f_FINISH_LINE_ROAD_CELL_TYPE := GeographicMapCellType_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_TYPE
   RETURN Self

    
METHOD getInstance_0() CLASS RaceTrackGeographicMapCellTypeFactory_jstatics
        RETURN RaceTrackGeographicMapCellTypeFactory_jcls():f_instanceC

    
METHOD jm2() CLASS RaceTrackGeographicMapCellTypeFactory
   LOCAL l_raceTrackGeographicMapCellTypes
   ::GeographicMapCellTypeFactory:jinit_GeographicMapCellTypeFactory_0()
   ::initFields_RaceTrackGeographicMa_6d6957ab92()
        l_raceTrackGeographicMapCellTypes := RaceTrackGeographicMapCellTypes_jcls():getInstance_0()
        Self:f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes:f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
        Self:f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes:f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
        Self:f_TOP_LEFT_TURN_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes:f_TOP_LEFT_TURN_ROAD_CELL_TYPE
        Self:f_TOP_RIGHT_TURN_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes:f_TOP_RIGHT_TURN_ROAD_CELL_TYPE
        Self:f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes:f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
        Self:f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes:f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE
        Self:f_START_LINE_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes:f_START_LINE_ROAD_CELL_TYPE
        Self:f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE := l_raceTrackGeographicMapCellTypes:f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
   RETURN Self

    
METHOD getStartType_0() CLASS RaceTrackGeographicMapCellTypeFactory
        RETURN Self:f_START_LINE_ROAD_CELL_TYPE:getType_0()

    
METHOD getEndType_0() CLASS RaceTrackGeographicMapCellTypeFactory
        RETURN Self:f_FINISH_LINE_ROAD_CELL_TYPE:getType_0()

    
METHOD getEmptyType_0() CLASS RaceTrackGeographicMapCellTypeFactory
        RETURN Self:f_EMPTY_CELL_TYPE:getType_0()

    
METHOD isPath_1(l_cellType) CLASS RaceTrackGeographicMapCellTypeFactory
        IF ( ( ! JR_Eq( l_cellType, Self:f_EMPTY_CELL_TYPE ) ) .AND. ( ! JR_Eq( l_cellType, Self:f_EASY_CELL_TYPE ) ) )
            RETURN .T.
        ENDIF
        RETURN .F.



