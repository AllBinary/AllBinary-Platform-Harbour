// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackGeographicMapInterfaceF_bce9d0d9b8 INHERIT JObject
   MESSAGE jinit_RaceTrackGeographicMapInte_d4ad6b12a4 METHOD jm1()
   METHOD getLevelInstance_1(l_id)
   METHOD getTrackInstance_1(l_id)
ENDCLASS

CREATE CLASS RaceTrackGeographicMapInterfaceF_bce9d0d9b8_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackGeographicMapInterfaceF_bce9d0d9b8_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackGeographicMapInterfaceF_bce9d0d9b8_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackGeographicMapInterfaceF_bce9d0d9b8_jstatics
   RETURN Self

METHOD jm1() CLASS RaceTrackGeographicMapInterfaceF_bce9d0d9b8
   RETURN Self

    
METHOD getLevelInstance_1(l_id) CLASS RaceTrackGeographicMapInterfaceF_bce9d0d9b8
   Break( JR_AbstractMethod( "getLevelInstance" ) )
   RETURN NIL

    
METHOD getTrackInstance_1(l_id) CLASS RaceTrackGeographicMapInterfaceF_bce9d0d9b8
   Break( JR_AbstractMethod( "getTrackInstance" ) )
   RETURN NIL



