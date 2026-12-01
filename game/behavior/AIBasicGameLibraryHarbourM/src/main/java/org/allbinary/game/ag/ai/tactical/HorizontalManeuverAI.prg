// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.tactical
#include "hbclass.ch"

CREATE CLASS HorizontalManeuverAI INHERIT BasicAI
   VAR f_currentRelativeAngle INIT 0
   VAR f_currentSpeed INIT 0
   METHOD initFields_HorizontalManeuverAI()
   METHOD jinit_HorizontalManeuverAI_2(l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD reverse_0()
   METHOD accelerate_0()
   METHOD drop_0()
ENDCLASS

CREATE CLASS HorizontalManeuverAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HorizontalManeuverAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HorizontalManeuverAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HorizontalManeuverAI_jstatics
   RETURN Self

METHOD initFields_HorizontalManeuverAI() CLASS HorizontalManeuverAI
   HorizontalManeuverAI_jcls()
    ::f_currentRelativeAngle := 0
   RETURN Self

    
METHOD jinit_HorizontalManeuverAI_2(l_ownerLayerInterface, l_gameInput) CLASS HorizontalManeuverAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_HorizontalManeuverAI()
        Self:f_currentSpeed := 5
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS HorizontalManeuverAI
   LOCAL l_ownerLayerInterface, l_x
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_x := l_ownerLayerInterface:getXP_0()
        IF ( JR_I32( l_ownerLayerInterface:getXP_0() - Self:f_currentSpeed ) <= 0 )
            ::reverse_0()
            ::drop_0()
        ENDIF
        IF ( JR_I32( l_ownerLayerInterface:getX2_0() + Self:f_currentSpeed ) > DisplayInfoSingleton_jcls():getInstance_0():getLastWidth_0() )
            ::reverse_0()
            ::accelerate_0()
            ::drop_0()
        ENDIF
        IF ( Self:f_currentRelativeAngle == 0 )
            l_x := JR_I32( l_x + Self:f_currentSpeed )
        ELSEIF ( Self:f_currentRelativeAngle == 180 )
            l_x := JR_I32( l_x - Self:f_currentSpeed )
        ENDIF
        l_ownerLayerInterface:setPosition_3( l_x, l_ownerLayerInterface:getYP_0(), l_ownerLayerInterface:getZP_0() )
        IF ( Self:f_currentRelativeAngle == 0 )
            ::BasicAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM0 )
        ELSEIF ( Self:f_currentRelativeAngle == 180 )
            ::BasicAI:processKeyAI_1( Canvas_jcls():f_KEY_POUND )
        ENDIF
    RETURN NIL

    
METHOD reverse_0() CLASS HorizontalManeuverAI
        IF ( Self:f_currentRelativeAngle == 180 )
            Self:f_currentRelativeAngle := 0
        ELSEIF ( Self:f_currentRelativeAngle == 0 )
            Self:f_currentRelativeAngle := 180
        ENDIF
    RETURN NIL

    
METHOD accelerate_0() CLASS HorizontalManeuverAI
        IF ( Self:f_currentSpeed < 20 )
            Self:f_currentSpeed++
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS HorizontalManeuverAI
   LOCAL l_ownerLayerInterface, l_y
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_y := l_ownerLayerInterface:getYP_0()
        IF ( JR_I32( l_ownerLayerInterface:getY2_0() + l_ownerLayerInterface:getHeight_0() ) > DisplayInfoSingleton_jcls():getInstance_0():getLastHeight_0() )
            l_y := 0
        ELSE
            l_y := JR_I32( l_y + JR_I32( l_ownerLayerInterface:getHeight_0() + 1 ) )
        ENDIF
        l_ownerLayerInterface:setPosition_3( l_ownerLayerInterface:getXP_0(), l_y, l_ownerLayerInterface:getZP_0() )
    RETURN NIL



