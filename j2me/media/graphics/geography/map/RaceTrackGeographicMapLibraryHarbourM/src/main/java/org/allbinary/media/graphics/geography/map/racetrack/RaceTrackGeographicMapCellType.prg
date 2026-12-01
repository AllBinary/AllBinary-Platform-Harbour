// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackGeographicMapCellType INHERIT GeographicMapCellType
   VAR f_name
   VAR f_travelCost INIT 0
   MESSAGE initFields_RaceTrackGeographicMapCellType METHOD jm1()
   MESSAGE jinit_RaceTrackGeographicMapCellType_4 METHOD jm2(l_name, l_type, l_travelCost, l_reset)
   METHOD getTravelCost_0()
ENDCLASS

CREATE CLASS RaceTrackGeographicMapCellType_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackGeographicMapCellType_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackGeographicMapCellType_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackGeographicMapCellType_jstatics
   RETURN Self

METHOD jm1() CLASS RaceTrackGeographicMapCellType
   RaceTrackGeographicMapCellType_jcls()
   RETURN Self

    
METHOD jm2(l_name, l_type, l_travelCost, l_reset) CLASS RaceTrackGeographicMapCellType
        ::GeographicMapCellType:jinit_GeographicMapCellType_2( l_type, l_reset )
        ::initFields_RaceTrackGeographicMapCellType()
        Self:f_name := l_name
        Self:f_travelCost := l_travelCost
   RETURN Self

    
METHOD getTravelCost_0() CLASS RaceTrackGeographicMapCellType
        RETURN Self:f_travelCost



