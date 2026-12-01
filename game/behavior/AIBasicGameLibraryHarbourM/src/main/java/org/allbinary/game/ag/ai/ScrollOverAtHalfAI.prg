// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS ScrollOverAtHalfAI INHERIT BasicAI
   METHOD initFields_ScrollOverAtHalfAI()
   METHOD jinit_ScrollOverAtHalfAI_2(l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS ScrollOverAtHalfAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollOverAtHalfAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollOverAtHalfAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollOverAtHalfAI_jstatics
   RETURN Self

METHOD initFields_ScrollOverAtHalfAI() CLASS ScrollOverAtHalfAI
   ScrollOverAtHalfAI_jcls()
   RETURN Self

    
METHOD jinit_ScrollOverAtHalfAI_2(l_ownerLayerInterface, l_gameInput) CLASS ScrollOverAtHalfAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_ScrollOverAtHalfAI()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS ScrollOverAtHalfAI
   LOCAL l_ownerLayerInterface, l_x, l_y, l_halfWidth, l_halfHeight, l_displayInfo
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_x := l_ownerLayerInterface:getXP_0()
        l_y := l_ownerLayerInterface:getYP_0()
        l_halfWidth := l_ownerLayerInterface:getHalfWidth_0()
        l_halfHeight := l_ownerLayerInterface:getHalfHeight_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( l_x > JR_I32( l_displayInfo:getLastWidth_0() - l_halfWidth ) )
            l_ownerLayerInterface:setPosition_3( JR_I32( l_halfWidth + 1 ), l_y, l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_y > JR_I32( l_displayInfo:getLastHeight_0() - l_halfHeight ) )
            l_ownerLayerInterface:setPosition_3( l_x, JR_I32( l_halfHeight + 1 ), l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_x < JR_I32( - ( l_halfWidth ) ) )
            l_ownerLayerInterface:setPosition_3( JR_I32( l_displayInfo:getLastWidth_0() - l_halfWidth ), l_y, l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_y < JR_I32( - ( l_halfHeight ) ) )
            l_ownerLayerInterface:setPosition_3( l_x, JR_I32( l_displayInfo:getLastHeight_0() - l_halfHeight ), l_ownerLayerInterface:getZP_0() )
        ENDIF
    RETURN NIL



