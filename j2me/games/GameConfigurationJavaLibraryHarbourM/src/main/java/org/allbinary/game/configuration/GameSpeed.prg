// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameSpeed INHERIT JObject
   METHOD initFields_GameSpeed()
   METHOD jinit_GameSpeed_0()
   METHOD getSpeed_0()
   METHOD getDelay_0()
ENDCLASS

CREATE CLASS GameSpeed_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameSpeed_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameSpeed_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameSpeed_jstatics
    ::f_instance := GameSpeed():jinit_GameSpeed_0()
   RETURN Self

METHOD initFields_GameSpeed() CLASS GameSpeed
   GameSpeed_jcls()
   RETURN Self

METHOD jinit_GameSpeed_0() CLASS GameSpeed
   ::JObject:jinit_JObject_0()
   ::initFields_GameSpeed()
   RETURN Self

    
METHOD getSpeed_0() CLASS GameSpeed
   LOCAL l_speedGameConfiguration
        l_speedGameConfiguration := GameConfigurationCentral_jcls():getInstance_0():f_SPEED
        RETURN (JR_I32( JR_I32( l_speedGameConfiguration:getMaxValue_0():intValue_0() - l_speedGameConfiguration:getValue_0():intValue_0() ) + 1 ))

    
METHOD getDelay_0() CLASS GameSpeed
   LOCAL l_speedGameConfiguration
        l_speedGameConfiguration := GameConfigurationCentral_jcls():getInstance_0():f_SPEED
        RETURN JR_I32( 19 * (JR_I32( l_speedGameConfiguration:getMaxValue_0():intValue_0() - l_speedGameConfiguration:getValue_0():intValue_0() )) )

    
METHOD getInstance_0() CLASS GameSpeed_jstatics
        RETURN GameSpeed_jcls():f_instance



