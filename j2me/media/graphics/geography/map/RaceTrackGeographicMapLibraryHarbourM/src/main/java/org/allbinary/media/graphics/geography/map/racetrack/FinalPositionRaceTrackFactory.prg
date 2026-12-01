// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS FinalPositionRaceTrackFactory INHERIT JObject
   MESSAGE initFields_FinalPositionRaceTrackFactory METHOD jm1()
   MESSAGE jinit_FinalPositionRaceTrackFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS FinalPositionRaceTrackFactory_jstatics
   VAR f_FIRST_POSITION INIT 1
   VAR f_index INIT 0
   METHOD jclinit()
   METHOD getInstance_0()
   METHOD reset_0()
ENDCLASS

FUNCTION FinalPositionRaceTrackFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FinalPositionRaceTrackFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FinalPositionRaceTrackFactory_jstatics
    ::f_index := FinalPositionRaceTrackFactory_jcls():f_FIRST_POSITION
   RETURN Self

METHOD jm1() CLASS FinalPositionRaceTrackFactory
   FinalPositionRaceTrackFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS FinalPositionRaceTrackFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FinalPositionRaceTrackFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS FinalPositionRaceTrackFactory_jstatics
        RETURN ( FinalPositionRaceTrackFactory_jcls():f_index++ )

    
METHOD reset_0() CLASS FinalPositionRaceTrackFactory_jstatics
        FinalPositionRaceTrackFactory_jcls():f_index := FinalPositionRaceTrackFactory_jcls():f_FIRST_POSITION
    RETURN NIL



