// Generated Code Do Not Modify
// package org.allbinary.game.configuration
#include "hbclass.ch"

CREATE CLASS GameConfigurationGauge INHERIT Gauge
   METHOD initFields_GameConfigurationGauge()
   METHOD jinit_GameConfigurationGauge_1(l_gameConfiguration)
ENDCLASS

CREATE CLASS GameConfigurationGauge_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameConfigurationGauge_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameConfigurationGauge_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameConfigurationGauge_jstatics
   RETURN Self

METHOD initFields_GameConfigurationGauge() CLASS GameConfigurationGauge
   GameConfigurationGauge_jcls()
   RETURN Self

    
METHOD jinit_GameConfigurationGauge_1(l_gameConfiguration) CLASS GameConfigurationGauge
        ::Gauge:jinit_Gauge_4( l_gameConfiguration:getName_0(), l_gameConfiguration:isModifiable_0():booleanValue_0(), JR_I32( l_gameConfiguration:getMaxValue_0():intValue_0() - l_gameConfiguration:getMinValue_0():intValue_0() ), JR_I32( l_gameConfiguration:getValue_0():intValue_0() - l_gameConfiguration:getMinValue_0():intValue_0() ) )
        ::initFields_GameConfigurationGauge()
   RETURN Self



