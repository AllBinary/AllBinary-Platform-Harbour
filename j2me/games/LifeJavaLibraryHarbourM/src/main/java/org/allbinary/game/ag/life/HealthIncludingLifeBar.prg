// Generated Code Do Not Modify
// package org.allbinary.game.ag.life
#include "hbclass.ch"

CREATE CLASS HealthIncludingLifeBar INHERIT Paintable
   VAR f_animationInterface
   VAR f_life
   VAR f_healthInterface
   VAR f_allbinaryLayer
   METHOD initFields_HealthIncludingLifeBar()
   METHOD jifaces()
   METHOD jinit_HealthIncludingLifeBar_5(l_layerInterface, l_life, l_healthInterface, l_animationInterface, l_direction)
   METHOD onHealthChange_0()
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS HealthIncludingLifeBar_jstatics
   METHOD jclinit()
   METHOD createHealthIncludingLifeBar_5(l_layerInterface, l_life, l_healthInterface, l_location, l_direction)
ENDCLASS

FUNCTION HealthIncludingLifeBar_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealthIncludingLifeBar_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealthIncludingLifeBar_jstatics
   RETURN Self

METHOD initFields_HealthIncludingLifeBar() CLASS HealthIncludingLifeBar
   HealthIncludingLifeBar_jcls()
   RETURN Self

METHOD jifaces() CLASS HealthIncludingLifeBar
   RETURN " HealthListenerInterface " + ::Paintable:jifaces()

    
METHOD createHealthIncludingLifeBar_5(l_layerInterface, l_life, l_healthInterface, l_location, l_direction) CLASS HealthIncludingLifeBar_jstatics
        RETURN HealthIncludingLifeBar():jinit_HealthIncludingLifeBar_5( l_layerInterface, l_life, l_healthInterface, HealthBarTwodAnimation():jinit_HealthBarTwodAnimation_2( l_layerInterface, l_location ), l_direction )

    
METHOD jinit_HealthIncludingLifeBar_5(l_layerInterface, l_life, l_healthInterface, l_animationInterface, l_direction) CLASS HealthIncludingLifeBar
   ::Paintable:jinit_Paintable_0()
   ::initFields_HealthIncludingLifeBar()
        Self:f_allbinaryLayer := l_layerInterface
        Self:f_animationInterface := l_animationInterface
        Self:f_life := l_life
        Self:f_healthInterface := l_healthInterface
        Self:f_healthInterface:addListener_1( Self )
        ::onHealthChange_0()
   RETURN Self

    
METHOD onHealthChange_0() CLASS HealthIncludingLifeBar
        Self:f_animationInterface:onHealthChange_1( JR_IDiv( (JR_I32( (JR_I32( Self:f_healthInterface:getHealth_0() + (JR_I32( Self:f_healthInterface:getMaxHealth_0() * Self:f_life:get_0() )) )) * Self:f_allbinaryLayer:getWidth_0() )), (JR_I32( Self:f_healthInterface:getMaxHealth_0() + (JR_I32( Self:f_healthInterface:getMaxHealth_0() * Self:f_life:getStartLives_0() )) )) ) )
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS HealthIncludingLifeBar
        Self:f_animationInterface:paintXY_3( l_graphics, 0, 0 )
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS HealthIncludingLifeBar
        Self:f_animationInterface:paintThreedXYZ_4( l_graphics, 0, 0, 0 )
    RETURN NIL



