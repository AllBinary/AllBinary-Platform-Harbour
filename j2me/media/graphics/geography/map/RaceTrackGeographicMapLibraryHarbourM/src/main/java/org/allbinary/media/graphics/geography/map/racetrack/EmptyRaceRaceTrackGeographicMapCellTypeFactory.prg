// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS EmptyRaceRaceTrackGeographicMapC_5b4dee09ca INHERIT RaceTrackGeographicMapCellTypeFactory
   MESSAGE initFields_EmptyRaceRaceTrackGeo_e6f15e0576 METHOD jm1()
   MESSAGE jinit_EmptyRaceRaceTrackGeograph_f69ab73c60 METHOD jm2()
ENDCLASS

CREATE CLASS EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jstatics
   VAR f_instanceC
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jstatics
    ::f_instanceC := EmptyRaceRaceTrackGeographicMapC_5b4dee09ca():jinit_EmptyRaceRaceTrackGeograph_f69ab73c60()
   RETURN Self

METHOD jm1() CLASS EmptyRaceRaceTrackGeographicMapC_5b4dee09ca
   EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jcls()
   RETURN Self

    
METHOD jm1() CLASS EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jstatics
        RETURN EmptyRaceRaceTrackGeographicMapC_5b4dee09ca_jcls():f_instanceC

    
METHOD jm2() CLASS EmptyRaceRaceTrackGeographicMapC_5b4dee09ca
   LOCAL l_commonStrings
   ::RaceTrackGeographicMapCellTypeFactory:jinit_RaceTrackGeographicMapCell_ea92bf05ea()
   ::initFields_EmptyRaceRaceTrackGeo_e6f15e0576()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_EMPTY_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( l_commonStrings:f_EMPTY, 0, PathFindingNodeCostInfoData_jcls():getInstance_0():f_MAX_NODE_COST, 1 )
        Self:f_EASY_CELL_TYPE := RaceTrackGeographicMapCellType():jinit_RaceTrackGeographicMapCellType_4( e"Easy", 19, 1, 0 )
        Self:f_FINISH_LINE_ROAD_CELL_TYPE := Self:f_DEFAULT_FINISH_LINE_ROAD_CELL_TYPE
   RETURN Self



