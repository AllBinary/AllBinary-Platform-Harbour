// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTrackFrictionProperties INHERIT JObject
   VAR f_ROAD_FRICTION_NOMINATOR INIT 0
   VAR f_GROUND_FRICTION_NOMINATOR INIT 0
   MESSAGE initFields_RaceTrackFrictionProperties METHOD jm1()
   METHOD jinit_RaceTrackFrictionProperties_2(l_roadFriction, l_groundFriction)
   METHOD getRoadFrictionNominator_0()
   METHOD getGroundFrictionNominator_0()
ENDCLASS

CREATE CLASS RaceTrackFrictionProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackFrictionProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackFrictionProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackFrictionProperties_jstatics
   RETURN Self

METHOD jm1() CLASS RaceTrackFrictionProperties
   RaceTrackFrictionProperties_jcls()
   RETURN Self

    
METHOD jinit_RaceTrackFrictionProperties_2(l_roadFriction, l_groundFriction) CLASS RaceTrackFrictionProperties
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTrackFrictionProperties()
        Self:f_ROAD_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_roadFriction )
        Self:f_GROUND_FRICTION_NOMINATOR := JR_I32( FrictionData_jcls():getFrictionDenominator_0() - l_groundFriction )
   RETURN Self

    
METHOD getRoadFrictionNominator_0() CLASS RaceTrackFrictionProperties
        RETURN Self:f_ROAD_FRICTION_NOMINATOR

    
METHOD getGroundFrictionNominator_0() CLASS RaceTrackFrictionProperties
        RETURN Self:f_GROUND_FRICTION_NOMINATOR



