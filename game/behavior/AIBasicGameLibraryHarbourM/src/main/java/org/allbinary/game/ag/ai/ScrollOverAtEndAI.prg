// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS ScrollOverAtEndAI INHERIT BasicAI
   METHOD initFields_ScrollOverAtEndAI()
   METHOD jinit_ScrollOverAtEndAI_2(l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS ScrollOverAtEndAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollOverAtEndAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollOverAtEndAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollOverAtEndAI_jstatics
   RETURN Self

METHOD initFields_ScrollOverAtEndAI() CLASS ScrollOverAtEndAI
   ScrollOverAtEndAI_jcls()
   RETURN Self

    
METHOD jinit_ScrollOverAtEndAI_2(l_ownerLayerInterface, l_gameInput) CLASS ScrollOverAtEndAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_ScrollOverAtEndAI()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS ScrollOverAtEndAI
   LOCAL l_ownerLayerInterface, l_x, l_y, l_width, l_height, l_displayInfo
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_x := l_ownerLayerInterface:getXP_0()
        l_y := l_ownerLayerInterface:getYP_0()
        l_width := l_ownerLayerInterface:getWidth_0()
        l_height := l_ownerLayerInterface:getHeight_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( l_x > l_displayInfo:getLastWidth_0() )
            l_ownerLayerInterface:setPosition_3( 0, l_y, l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_y > l_displayInfo:getLastHeight_0() )
            l_ownerLayerInterface:setPosition_3( l_x, 0, l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_x < JR_I32( - ( l_width ) ) )
            l_ownerLayerInterface:setPosition_3( JR_I32( l_displayInfo:getLastWidth_0() - l_width ), l_y, l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_y < JR_I32( - ( l_height ) ) )
            l_ownerLayerInterface:setPosition_3( l_x, JR_I32( l_displayInfo:getLastHeight_0() - l_height ), l_ownerLayerInterface:getZP_0() )
        ENDIF
    RETURN NIL



