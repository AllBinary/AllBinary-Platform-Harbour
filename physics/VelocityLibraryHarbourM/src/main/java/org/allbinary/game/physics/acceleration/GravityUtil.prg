// Generated Code Do Not Modify
// package org.allbinary.game.physics.acceleration
#include "hbclass.ch"

CREATE CLASS GravityUtil INHERIT JObject
   VAR f_GAME_GRAVITY_VELOCITY INIT 0
   VAR f_MAX_GAME_VELOCITY INIT 0
   METHOD initFields_GravityUtil()
   METHOD jinit_GravityUtil_0()
   METHOD process_2(l_velocityProperties, l_customGravity)
ENDCLASS

CREATE CLASS GravityUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GravityUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GravityUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GravityUtil_jstatics
    ::f_instance := GravityUtil():jinit_GravityUtil_0()
   RETURN Self

METHOD initFields_GravityUtil() CLASS GravityUtil
   GravityUtil_jcls()
    ::f_GAME_GRAVITY_VELOCITY := 1800
    ::f_MAX_GAME_VELOCITY := 18000
   RETURN Self

METHOD jinit_GravityUtil_0() CLASS GravityUtil
   ::JObject:jinit_JObject_0()
   ::initFields_GravityUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS GravityUtil_jstatics
        RETURN GravityUtil_jcls():f_instance

    
METHOD process_2(l_velocityProperties, l_customGravity) CLASS GravityUtil
        l_velocityProperties:getVelocityYBasicDecimalP_0():addint_1( l_customGravity )
    RETURN NIL



