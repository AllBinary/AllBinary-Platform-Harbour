// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS NormalRaceTrackGeographicMapCellTypeFactory INHERIT RaceTrackGeographicMapCellTypeFactory
   MESSAGE initFields_NormalRaceTrackGeogra_76f626e3ab METHOD jm1()
   MESSAGE jinit_NormalRaceTrackGeographicM_db49d76283 METHOD jm2()
ENDCLASS

CREATE CLASS NormalRaceTrackGeographicMapCellTypeFactory_jstatics
   VAR f_instanceC
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION NormalRaceTrackGeographicMapCellTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NormalRaceTrackGeographicMapCellTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NormalRaceTrackGeographicMapCellTypeFactory_jstatics
    ::f_instanceC := NormalRaceTrackGeographicMapCellTypeFactory():jinit_NormalRaceTrackGeographicM_db49d76283()
   RETURN Self

METHOD jm1() CLASS NormalRaceTrackGeographicMapCellTypeFactory
   NormalRaceTrackGeographicMapCellTypeFactory_jcls()
   RETURN Self

    
METHOD jm1() CLASS NormalRaceTrackGeographicMapCellTypeFactory_jstatics
        RETURN NormalRaceTrackGeographicMapCellTypeFactory_jcls():f_instanceC

    
METHOD jm2() CLASS NormalRaceTrackGeographicMapCellTypeFactory
   ::RaceTrackGeographicMapCellTypeFactory:jinit_RaceTrackGeographicMapCell_ea92bf05ea()
   ::initFields_NormalRaceTrackGeogra_76f626e3ab()
        Self:f_EMPTY_CELL_TYPE := EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jcls():getInstance_0():f_EMPTY_CELL_TYPE
        Self:f_EASY_CELL_TYPE := Self:f_EMPTY_CELL_TYPE
        Self:f_FINISH_LINE_ROAD_CELL_TYPE := Self:f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
   RETURN Self



