// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS ScrollOverAllowOutsideAtEndAI INHERIT BasicAI
   MESSAGE initFields_ScrollOverAllowOutsideAtEndAI METHOD jm1()
   MESSAGE jinit_ScrollOverAllowOutsideAtEndAI_2 METHOD jm2(l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS ScrollOverAllowOutsideAtEndAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollOverAllowOutsideAtEndAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollOverAllowOutsideAtEndAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollOverAllowOutsideAtEndAI_jstatics
   RETURN Self

METHOD jm1() CLASS ScrollOverAllowOutsideAtEndAI
   ScrollOverAllowOutsideAtEndAI_jcls()
   RETURN Self

    
METHOD jm2(l_ownerLayerInterface, l_gameInput) CLASS ScrollOverAllowOutsideAtEndAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_ScrollOverAllowOutsideAtEndAI()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS ScrollOverAllowOutsideAtEndAI
   LOCAL l_ownerLayerInterface, l_x, l_y, l_width, l_height, l_displayInfo
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_x := l_ownerLayerInterface:getXP_0()
        l_y := l_ownerLayerInterface:getYP_0()
        l_width := l_ownerLayerInterface:getWidth_0()
        l_height := l_ownerLayerInterface:getHeight_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( l_x > l_displayInfo:getLastWidth_0() )
            l_ownerLayerInterface:setPosition_3( JR_I32( - ( l_width ) ), l_y, l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_y > l_displayInfo:getLastHeight_0() )
            l_ownerLayerInterface:setPosition_3( l_x, JR_I32( - ( l_height ) ), l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_x < JR_I32( - ( l_width ) ) )
            l_ownerLayerInterface:setPosition_3( JR_I32( l_displayInfo:getLastWidth_0() + l_width ), l_y, l_ownerLayerInterface:getZP_0() )
        ENDIF
        IF ( l_y < JR_I32( - ( l_height ) ) )
            l_ownerLayerInterface:setPosition_3( l_x, JR_I32( l_displayInfo:getLastHeight_0() + l_height ), l_ownerLayerInterface:getZP_0() )
        ENDIF
    RETURN NIL



