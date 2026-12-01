// Generated Code Do Not Modify
// package org.allbinary.game.health
#include "hbclass.ch"

CREATE CLASS HealthBar INHERIT Paintable
   VAR f_animationInterface
   VAR f_healthInterface
   VAR f_allbinaryLayer
   METHOD initFields_HealthBar()
   METHOD jifaces()
   METHOD jinit_HealthBar_4(l_layerInterface, l_healthInterface, l_animationInterface, l_direction)
   METHOD onHealthChange_0()
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS HealthBar_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealthBar_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthBar_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthBar_jstatics
   RETURN Self

METHOD initFields_HealthBar() CLASS HealthBar
   HealthBar_jcls()
   RETURN Self

METHOD jifaces() CLASS HealthBar
   RETURN " HealthListenerInterface " + ::Paintable:jifaces()

    
METHOD jinit_HealthBar_4(l_layerInterface, l_healthInterface, l_animationInterface, l_direction) CLASS HealthBar
   ::Paintable:jinit_Paintable_0()
   ::initFields_HealthBar()
        Self:f_allbinaryLayer := l_layerInterface
        Self:f_animationInterface := l_animationInterface
        Self:f_healthInterface := l_healthInterface
        Self:f_healthInterface:addListener_1( Self )
        ::onHealthChange_0()
   RETURN Self

    
METHOD onHealthChange_0() CLASS HealthBar
        Self:f_animationInterface:onHealthChange_1( JR_IDiv( JR_I32( Self:f_healthInterface:getHealth_0() * Self:f_allbinaryLayer:getWidth_0() ), Self:f_healthInterface:getMaxHealth_0() ) )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HealthBar
        Self:f_animationInterface:paintXY_3( l_graphics, 0, 0 )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS HealthBar
        Self:f_animationInterface:paintThreedXYZ_4( l_graphics, 0, 0, 0 )
    RETURN NIL



