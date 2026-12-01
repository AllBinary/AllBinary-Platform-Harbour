// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackGeographicMapInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_RaceTrackGeographicMapInterface_0 METHOD jm1()
   METHOD getRaceTrackInfo_0()
   METHOD setRaceTrackInfo_1(l_aRaceTrackInfo)
   METHOD getRaceTrackData_0()
   METHOD setRaceTrackData_1(l_raceTrackData)
ENDCLASS

CREATE CLASS RaceTrackGeographicMapInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackGeographicMapInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackGeographicMapInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackGeographicMapInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS RaceTrackGeographicMapInterface
   RETURN " GeographicMapInterface " + ::JObject:jifaces()

METHOD jm1() CLASS RaceTrackGeographicMapInterface
   RETURN Self

    
METHOD getRaceTrackInfo_0() CLASS RaceTrackGeographicMapInterface
   Break( JR_AbstractMethod( "getRaceTrackInfo" ) )
   RETURN NIL

    
METHOD setRaceTrackInfo_1(l_aRaceTrackInfo) CLASS RaceTrackGeographicMapInterface
   Break( JR_AbstractMethod( "setRaceTrackInfo" ) )
   RETURN NIL

    
METHOD getRaceTrackData_0() CLASS RaceTrackGeographicMapInterface
   Break( JR_AbstractMethod( "getRaceTrackData" ) )
   RETURN NIL

    
METHOD setRaceTrackData_1(l_raceTrackData) CLASS RaceTrackGeographicMapInterface
   Break( JR_AbstractMethod( "setRaceTrackData" ) )
   RETURN NIL



