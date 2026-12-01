// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackGeographicMapCellTypes INHERIT JObject
   VAR f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE
   VAR f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE
   VAR f_TOP_LEFT_TURN_ROAD_CELL_TYPE
   VAR f_TOP_RIGHT_TURN_ROAD_CELL_TYPE
   VAR f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE
   VAR f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE
   VAR f_START_LINE_ROAD_CELL_TYPE
   VAR f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
   MESSAGE initFields_RaceTrackGeographicMapCellTypes METHOD jm1()
   MESSAGE jinit_RaceTrackGeographicMapCellTypes_0 METHOD jm2()
ENDCLASS

CREATE CLASS RaceTrackGeographicMapCellTypes_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RaceTrackGeographicMapCellTypes_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackGeographicMapCellTypes_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackGeographicMapCellTypes_jstatics
    ::f_instance := RaceTrackGeographicMapCellTypes():jinit_RaceTrackGeographicMapCellTypes_0()
   RETURN Self

METHOD jm1() CLASS RaceTrackGeographicMapCellTypes
   RaceTrackGeographicMapCellTypes_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS RaceTrackGeographicMapCellTypes_jstatics
        RETURN RaceTrackGeographicMapCellTypes_jcls():f_instance

    
METHOD jm2() CLASS RaceTrackGeographicMapCellTypes
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTrackGeographicMapCellTypes()
        Self:f_BOTTOM_LEFT_TURN_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Bottom Left Turn", 1, 1, 0 )
        Self:f_BOTTOM_RIGHT_TURN_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Bottom Right Turn", 2, 1, 0 )
        Self:f_TOP_LEFT_TURN_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Top Left Turn", 3, 1, 0 )
        Self:f_TOP_RIGHT_TURN_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Top Right Turne", 4, 1, 0 )
        Self:f_HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Horizontal Straight", 5, 1, 0 )
        Self:f_VERTICAL_STRAIGHT_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Vertical Straight", 6, 1, 0 )
        Self:f_START_LINE_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Start Line", 7, 1, 0 )
        Self:f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Finish Line", 8, 1, 0 )
   RETURN Self



