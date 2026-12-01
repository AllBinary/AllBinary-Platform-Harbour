// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthBarTwodAnimation INHERIT HealthBarAnimation
   METHOD initFields_HealthBarTwodAnimation()
   METHOD jinit_HealthBarTwodAnimation_2(l_layerInterface, l_location)
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS HealthBarTwodAnimation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthBarTwodAnimation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthBarTwodAnimation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthBarTwodAnimation_jstatics
   RETURN Self

METHOD initFields_HealthBarTwodAnimation() CLASS HealthBarTwodAnimation
   HealthBarTwodAnimation_jcls()
   RETURN Self

    
METHOD jinit_HealthBarTwodAnimation_2(l_layerInterface, l_location) CLASS HealthBarTwodAnimation
        ::HealthBarAnimation:jinit_HealthBarAnimation_2( l_layerInterface, l_location )
        ::initFields_HealthBarTwodAnimation()
   RETURN Self

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS HealthBarTwodAnimation
   LOCAL l_ax
        l_ax := Self:f_allbinaryLayer:getViewPosition_0():getX_0()
        Self:f_basicSetColorUtil:setBasicColorP3_3( l_graphics, Self:f_basicColor, Self:f_colorP )
        l_graphics:fillRect_4( l_ax, JR_I32( ::getY_0() - 1 ), Self:f_x2, Self:f_thickness )
    RETURN NIL



