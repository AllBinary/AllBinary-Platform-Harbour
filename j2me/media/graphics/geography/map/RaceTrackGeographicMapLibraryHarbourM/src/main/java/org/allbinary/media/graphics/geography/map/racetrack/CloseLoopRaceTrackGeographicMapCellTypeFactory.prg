// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS CloseLoopRaceTrackGeographicMapC_2916c2a98c INHERIT RaceTrackGeographicMapCellTypeFactory
   MESSAGE initFields_CloseLoopRaceTrackGeo_b4ba32a538 METHOD jm1()
   MESSAGE jinit_CloseLoopRaceTrackGeograph_7580e2f3a2 METHOD jm2()
ENDCLASS

CREATE CLASS CloseLoopRaceTrackGeographicMapC_2916c2a98c_jstatics
   VAR f_instanceC
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION CloseLoopRaceTrackGeographicMapC_2916c2a98c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CloseLoopRaceTrackGeographicMapC_2916c2a98c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CloseLoopRaceTrackGeographicMapC_2916c2a98c_jstatics
    ::f_instanceC := CloseLoopRaceTrackGeographicMapC_2916c2a98c():jinit_CloseLoopRaceTrackGeograph_7580e2f3a2()
   RETURN Self

METHOD jm1() CLASS CloseLoopRaceTrackGeographicMapC_2916c2a98c
   CloseLoopRaceTrackGeographicMapC_2916c2a98c_jcls()
   RETURN Self

    
METHOD jm1() CLASS CloseLoopRaceTrackGeographicMapC_2916c2a98c_jstatics
        RETURN CloseLoopRaceTrackGeographicMapC_2916c2a98c_jcls():f_instanceC

    
METHOD jm2() CLASS CloseLoopRaceTrackGeographicMapC_2916c2a98c
   ::RaceTrackGeographicMapCellTypeFactory:jinit_RaceTrackGeographicMapCell_ea92bf05ea()
   ::initFields_CloseLoopRaceTrackGeo_b4ba32a538()
        Self:f_EMPTY_CELL_TYPE := EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jcls():getInstance_0():f_EMPTY_CELL_TYPE
        Self:f_EASY_CELL_TYPE := Self:f_EMPTY_CELL_TYPE
        Self:f_FINISH_LINE_ROAD_CELL_TYPE := Self:f_START_LINE_ROAD_CELL_TYPE
   RETURN Self



