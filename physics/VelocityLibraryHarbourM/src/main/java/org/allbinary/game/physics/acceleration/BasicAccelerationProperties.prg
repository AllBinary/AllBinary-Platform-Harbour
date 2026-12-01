// Generated Code Do Not Modify
// package org.allbinary.game.physics.acceleration
#include "hbclass.ch"

CREATE CLASS BasicAccelerationProperties INHERIT JObject
   VAR f_forward INIT 0
   VAR f_reverse INIT 0
   MESSAGE initFields_BasicAccelerationProperties METHOD jm1()
   METHOD jinit_BasicAccelerationProperties_2(l_forward, l_reverse)
   METHOD setReverse_1(l_reverse)
   METHOD getReverse_0()
   METHOD setForward_1(l_forward)
   METHOD getForward_0()
ENDCLASS

CREATE CLASS BasicAccelerationProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicAccelerationProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicAccelerationProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicAccelerationProperties_jstatics
   RETURN Self

METHOD jm1() CLASS BasicAccelerationProperties
   BasicAccelerationProperties_jcls()
   RETURN Self

    
METHOD jinit_BasicAccelerationProperties_2(l_forward, l_reverse) CLASS BasicAccelerationProperties
   ::JObject:jinit_JObject_0()
   ::initFields_BasicAccelerationProperties()
        ::setForward_1( l_forward )
        ::setReverse_1( l_reverse )
   RETURN Self

    
METHOD setReverse_1(l_reverse) CLASS BasicAccelerationProperties
        Self:f_reverse := l_reverse
    RETURN NIL

    
METHOD getReverse_0() CLASS BasicAccelerationProperties
        RETURN Self:f_reverse

    
METHOD setForward_1(l_forward) CLASS BasicAccelerationProperties
        Self:f_forward := l_forward
    RETURN NIL

    
METHOD getForward_0() CLASS BasicAccelerationProperties
        RETURN Self:f_forward



