// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS PrimaryWaypointHelper INHERIT JObject
   VAR f_waypointLayer
   METHOD initFields_PrimaryWaypointHelper()
   METHOD jinit_PrimaryWaypointHelper_0()
   METHOD getWaypointLayer_0()
   METHOD setWaypointLayer_1(l_waypointLayer)
ENDCLASS

CREATE CLASS PrimaryWaypointHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PrimaryWaypointHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PrimaryWaypointHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PrimaryWaypointHelper_jstatics
    ::f_instance := PrimaryWaypointHelper():jinit_PrimaryWaypointHelper_0()
   RETURN Self

METHOD initFields_PrimaryWaypointHelper() CLASS PrimaryWaypointHelper
   PrimaryWaypointHelper_jcls()
    ::f_waypointLayer := NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER
   RETURN Self

    
METHOD getInstance_0() CLASS PrimaryWaypointHelper_jstatics
        RETURN PrimaryWaypointHelper_jcls():f_instance

    
METHOD jinit_PrimaryWaypointHelper_0() CLASS PrimaryWaypointHelper
   ::JObject:jinit_JObject_0()
   ::initFields_PrimaryWaypointHelper()
   RETURN Self

    
METHOD getWaypointLayer_0() CLASS PrimaryWaypointHelper
        RETURN Self:f_waypointLayer

    
METHOD setWaypointLayer_1(l_waypointLayer) CLASS PrimaryWaypointHelper
        Self:f_waypointLayer := l_waypointLayer
    RETURN NIL



