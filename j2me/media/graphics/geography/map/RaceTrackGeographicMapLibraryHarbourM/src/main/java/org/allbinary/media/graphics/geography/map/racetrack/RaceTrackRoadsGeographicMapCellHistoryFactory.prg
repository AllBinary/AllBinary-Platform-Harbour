// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackRoadsGeographicMapCellH_96c38fec7f INHERIT JObject
   MESSAGE initFields_RaceTrackRoadsGeograp_0ee19bcb53 METHOD jm1()
   MESSAGE jinit_RaceTrackRoadsGeographicMa_dd1fcc226b METHOD jm2()
ENDCLASS

CREATE CLASS RaceTrackRoadsGeographicMapCellH_96c38fec7f_jstatics
   VAR f_geographicMapCellHistory
   METHOD jclinit()
   MESSAGE getInstance_0 METHOD jm1()
ENDCLASS

FUNCTION RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackRoadsGeographicMapCellH_96c38fec7f_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackRoadsGeographicMapCellH_96c38fec7f_jstatics
    ::f_geographicMapCellHistory := GeographicMapCellHistory():jinit_GeographicMapCellHistory_0()
   RETURN Self

METHOD jm1() CLASS RaceTrackRoadsGeographicMapCellH_96c38fec7f
   RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls()
   RETURN Self

    
METHOD jm2() CLASS RaceTrackRoadsGeographicMapCellH_96c38fec7f
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTrackRoadsGeograp_0ee19bcb53()
   RETURN Self

    
METHOD jm1() CLASS RaceTrackRoadsGeographicMapCellH_96c38fec7f_jstatics
        RETURN RaceTrackRoadsGeographicMapCellH_96c38fec7f_jcls():f_geographicMapCellHistory



