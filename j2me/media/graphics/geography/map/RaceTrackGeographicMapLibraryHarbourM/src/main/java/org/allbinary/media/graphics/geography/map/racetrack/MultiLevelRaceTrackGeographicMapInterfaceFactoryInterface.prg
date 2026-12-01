// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS MultiLevelRaceTrackGeographicMap_a70ace66ad INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_MultiLevelRaceTrackGeograp_923540a899 METHOD jm1()
   MESSAGE getFirstWaveWithTrack_1 METHOD jm2(l_track)
   METHOD getTotalTracks_0()
   METHOD getTotalLevels_0()
ENDCLASS

CREATE CLASS MultiLevelRaceTrackGeographicMap_a70ace66ad_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultiLevelRaceTrackGeographicMap_a70ace66ad_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultiLevelRaceTrackGeographicMap_a70ace66ad_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultiLevelRaceTrackGeographicMap_a70ace66ad_jstatics
   RETURN Self

METHOD jifaces() CLASS MultiLevelRaceTrackGeographicMap_a70ace66ad
   RETURN " RaceTrackGeographicMapInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm1() CLASS MultiLevelRaceTrackGeographicMap_a70ace66ad
   RETURN Self

    
METHOD jm2(l_track) CLASS MultiLevelRaceTrackGeographicMap_a70ace66ad
   Break( JR_AbstractMethod( "getFirstWaveWithTrack" ) )
   RETURN NIL

    
METHOD getTotalTracks_0() CLASS MultiLevelRaceTrackGeographicMap_a70ace66ad
   Break( JR_AbstractMethod( "getTotalTracks" ) )
   RETURN NIL

    
METHOD getTotalLevels_0() CLASS MultiLevelRaceTrackGeographicMap_a70ace66ad
   Break( JR_AbstractMethod( "getTotalLevels" ) )
   RETURN NIL



