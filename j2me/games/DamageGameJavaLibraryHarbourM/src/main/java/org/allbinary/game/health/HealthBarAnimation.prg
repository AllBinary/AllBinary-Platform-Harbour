// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthBarAnimation INHERIT Animation
   VAR f_basicColorFactory
   VAR f_x2 INIT 0
   VAR f_thickness INIT 0
   VAR f_location INIT 0
   VAR f_allbinaryLayer
   METHOD initFields_HealthBarAnimation()
   METHOD jinit_HealthBarAnimation_2(l_layerInterface, l_location)
   METHOD onHealthChange_1(l_newX2)
   METHOD getY_0()
ENDCLASS

CREATE CLASS HealthBarAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthBarAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthBarAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthBarAnimation_jstatics
   RETURN Self

METHOD initFields_HealthBarAnimation() CLASS HealthBarAnimation
   HealthBarAnimation_jcls()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_HealthBarAnimation_2(l_layerInterface, l_location) CLASS HealthBarAnimation
   LOCAL l_basicHudFactory
   ::Animation:jinit_Animation_0()
   ::initFields_HealthBarAnimation()
        Self:f_allbinaryLayer := l_layerInterface
        Self:f_location := l_location
        l_basicHudFactory := BasicHudFactory_jcls():getInstance_0()
        IF ( ( Self:f_location != l_basicHudFactory:f_TOPLEFT ) .AND. ( Self:f_location != l_basicHudFactory:f_BOTTOMLEFT ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Location Not Valid" ) ) )
        ENDIF
        IF ( l_layerInterface:getWidth_0() > 40 )
            Self:f_thickness := 3
        ELSEIF ( l_layerInterface:getWidth_0() > 20 )
            Self:f_thickness := 2
        ELSE
            Self:f_thickness := 1
        ENDIF
   RETURN Self

    
METHOD onHealthChange_1(l_newX2) CLASS HealthBarAnimation
   LOCAL l_quarter
        Self:f_x2 := l_newX2
        l_quarter := (hb_bitShift( Self:f_allbinaryLayer:getWidth_0(), - hb_bitAnd( 2, 31 ) ))
        IF ( Self:f_x2 > JR_I32( l_quarter * 3 ) )
            Self:f_basicColor := Self:f_basicColorFactory:f_GREEN
            Self:f_colorP := Self:f_basicColor:intValue_0()
        ELSEIF ( Self:f_x2 > JR_I32( l_quarter * 2 ) )
            Self:f_basicColor := Self:f_basicColorFactory:f_YELLOW
            Self:f_colorP := Self:f_basicColor:intValue_0()
        ELSEIF ( Self:f_x2 > l_quarter )
            Self:f_basicColor := Self:f_basicColorFactory:f_ORANGE
            Self:f_colorP := Self:f_basicColor:intValue_0()
        ELSE
            Self:f_basicColor := Self:f_basicColorFactory:f_RED
            Self:f_colorP := Self:f_basicColor:intValue_0()
        ENDIF
    RETURN NIL

    
METHOD getY_0() CLASS HealthBarAnimation
   LOCAL l_basicHudFactory
        l_basicHudFactory := BasicHudFactory_jcls():getInstance_0()
        IF ( Self:f_location == l_basicHudFactory:f_TOPLEFT )
            RETURN ( Self:f_allbinaryLayer:getViewPosition_0():getY_0() - 4 )
        ELSEIF ( Self:f_location == l_basicHudFactory:f_BOTTOMLEFT )
            RETURN JR_I32( Self:f_allbinaryLayer:getViewPosition_0():getY2_0() + 4 )
        ENDIF
        RETURN JR_I32( - ( 1 ) )



