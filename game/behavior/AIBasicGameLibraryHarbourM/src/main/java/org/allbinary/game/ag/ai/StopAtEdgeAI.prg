// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS StopAtEdgeAI INHERIT BasicAI
   METHOD initFields_StopAtEdgeAI()
   METHOD jinit_StopAtEdgeAI_2(l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS StopAtEdgeAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StopAtEdgeAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StopAtEdgeAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StopAtEdgeAI_jstatics
   RETURN Self

METHOD initFields_StopAtEdgeAI() CLASS StopAtEdgeAI
   StopAtEdgeAI_jcls()
   RETURN Self

    
METHOD jinit_StopAtEdgeAI_2(l_ownerLayerInterface, l_gameInput) CLASS StopAtEdgeAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_StopAtEdgeAI()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS StopAtEdgeAI
   LOCAL l_ownerLayerInterface, l_velocityInterfaceCompositeInterface, l_velocityProperties, l_x, l_y, l_x2, l_y2, l_width, l_height, l_displayInfo
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_velocityInterfaceCompositeInterface := (l_ownerLayerInterface)
        l_velocityProperties := l_velocityInterfaceCompositeInterface:getVelocityProperties_0()
        l_x := l_ownerLayerInterface:getXP_0()
        l_y := l_ownerLayerInterface:getYP_0()
        l_x2 := l_ownerLayerInterface:getX2_0()
        l_y2 := l_ownerLayerInterface:getY2_0()
        l_width := l_ownerLayerInterface:getWidth_0()
        l_height := l_ownerLayerInterface:getHeight_0()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( JR_I32( l_x2 + l_velocityProperties:getVelocityXBasicDecimalP_0():getScaled_0() ) > l_displayInfo:getLastWidth_0() )
            l_ownerLayerInterface:setPosition_3( JR_I32( l_displayInfo:getLastWidth_0() - l_width ), l_y, l_ownerLayerInterface:getZP_0() )
            l_velocityProperties:getVelocityYBasicDecimalP_0():setint_1( 0 )
        ENDIF
        IF ( JR_I32( l_y2 + l_velocityProperties:getVelocityYBasicDecimalP_0():getScaled_0() ) > l_displayInfo:getLastHeight_0() )
            l_ownerLayerInterface:setPosition_3( l_x, JR_I32( l_displayInfo:getLastHeight_0() - l_height ), l_ownerLayerInterface:getZP_0() )
            l_velocityProperties:getVelocityXBasicDecimalP_0():setint_1( 0 )
        ENDIF
        IF ( JR_I32( l_x + l_velocityProperties:getVelocityXBasicDecimalP_0():getScaled_0() ) < 0 )
            l_ownerLayerInterface:setPosition_3( 0, l_y, l_ownerLayerInterface:getZP_0() )
            l_velocityProperties:getVelocityYBasicDecimalP_0():setint_1( 0 )
        ENDIF
        IF ( JR_I32( l_y + l_velocityProperties:getVelocityYBasicDecimalP_0():getScaled_0() ) < 0 )
            l_ownerLayerInterface:setPosition_3( l_x, 0, l_ownerLayerInterface:getZP_0() )
            l_velocityProperties:getVelocityXBasicDecimalP_0():setint_1( 0 )
        ENDIF
    RETURN NIL



