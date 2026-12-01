// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS ColorTemperatureUtil INHERIT JObject
   VAR f_basicColorFactory
   METHOD initFields_ColorTemperatureUtil()
   METHOD jinit_ColorTemperatureUtil_0()
   METHOD getBasicColor_1(l_thirdTemp)
ENDCLASS

CREATE CLASS ColorTemperatureUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ColorTemperatureUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ColorTemperatureUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ColorTemperatureUtil_jstatics
    ::f_instance := ColorTemperatureUtil():jinit_ColorTemperatureUtil_0()
   RETURN Self

METHOD initFields_ColorTemperatureUtil() CLASS ColorTemperatureUtil
   ColorTemperatureUtil_jcls()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
   RETURN Self

METHOD jinit_ColorTemperatureUtil_0() CLASS ColorTemperatureUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ColorTemperatureUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS ColorTemperatureUtil_jstatics
        RETURN ColorTemperatureUtil_jcls():f_instance

    
METHOD getBasicColor_1(l_thirdTemp) CLASS ColorTemperatureUtil
   LOCAL l_basicColor
        l_basicColor := Self:f_basicColorFactory:f_RED
        IF ( l_thirdTemp > 3700 )
            l_basicColor := Self:f_basicColorFactory:f_PURPLE
        ELSEIF ( l_thirdTemp > 3200 )
            l_basicColor := Self:f_basicColorFactory:f_BLUE
        ELSEIF ( l_thirdTemp > 2700 )
            l_basicColor := Self:f_basicColorFactory:f_PUCE
        ELSEIF ( l_thirdTemp > 2200 )
            l_basicColor := Self:f_basicColorFactory:f_WHITE
        ELSEIF ( l_thirdTemp > 1700 )
            l_basicColor := Self:f_basicColorFactory:f_GREEN
        ELSEIF ( l_thirdTemp > 1200 )
            l_basicColor := Self:f_basicColorFactory:f_YELLOW
        ELSEIF ( l_thirdTemp > 700 )
            l_basicColor := Self:f_basicColorFactory:f_ORANGE
        ENDIF
        RETURN l_basicColor



