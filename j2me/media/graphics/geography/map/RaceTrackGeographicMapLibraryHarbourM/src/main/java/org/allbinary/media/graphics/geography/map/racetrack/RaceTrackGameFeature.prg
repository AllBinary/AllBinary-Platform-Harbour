// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackGameFeature INHERIT GameFeature
   METHOD initFields_RaceTrackGameFeature()
   METHOD jinit_RaceTrackGameFeature_1(l_name)
ENDCLASS

CREATE CLASS RaceTrackGameFeature_jstatics
   VAR f_MINI_MAP
   VAR f_AUTO_FINISH_AI
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackGameFeature_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackGameFeature_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackGameFeature_jstatics
    ::f_MINI_MAP := RaceTrackGameFeature():jinit_RaceTrackGameFeature_1( e"Mini Map" )
    ::f_AUTO_FINISH_AI := RaceTrackGameFeature():jinit_RaceTrackGameFeature_1( e"Auto Finish AI" )
   RETURN Self

METHOD initFields_RaceTrackGameFeature() CLASS RaceTrackGameFeature
   RaceTrackGameFeature_jcls()
   RETURN Self

    
METHOD jinit_RaceTrackGameFeature_1(l_name) CLASS RaceTrackGameFeature
        ::GameFeature:jinit_GameFeature_1( l_name )
        ::initFields_RaceTrackGameFeature()
   RETURN Self



