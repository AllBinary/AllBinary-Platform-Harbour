// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS LurchRotationAI INHERIT LurchAI
   VAR f_rotationAnimationInterface
   METHOD initFields_LurchRotationAI()
   METHOD jinit_LurchRotationAI_2(l_ownerLayerInterface, l_gameInput)
   METHOD reverse_0()
   METHOD update_0()
ENDCLASS

CREATE CLASS LurchRotationAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LurchRotationAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LurchRotationAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LurchRotationAI_jstatics
   RETURN Self

METHOD initFields_LurchRotationAI() CLASS LurchRotationAI
   LurchRotationAI_jcls()
   RETURN Self

    
METHOD jinit_LurchRotationAI_2(l_ownerLayerInterface, l_gameInput) CLASS LurchRotationAI
   LOCAL l_rotationAnimationInterfaceComp_00c560ea1d
        ::LurchAI:jinit_LurchAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_LurchRotationAI()
        l_rotationAnimationInterfaceComp_00c560ea1d := ::getOwnerLayerInterface_0()
        Self:f_rotationAnimationInterface := l_rotationAnimationInterfaceComp_00c560ea1d:getRotationAnimationInterface_0()
        ::update_0()
   RETURN Self

    
METHOD reverse_0() CLASS LurchRotationAI
        ::LurchAI:reverse_0()
        ::update_0()
    RETURN NIL

    
METHOD update_0() CLASS LurchRotationAI
   LOCAL l_rotationAnimationInterface, l_angleIncrementInfo, l_rotationAnimationInterfaceComp_00c560ea1d
        IF ( JR_Eq( Self:f_currentRelativeAngle, 0 ) )
            l_rotationAnimationInterface := Self:f_rotationAnimationInterface
            l_angleIncrementInfo := l_rotationAnimationInterface:getAngleInfoP_0():getAngleIncrementInfo_0()
            l_rotationAnimationInterfaceComp_00c560ea1d := ::getOwnerLayerInterface_0()
            l_rotationAnimationInterfaceComp_00c560ea1d:setFrame_1( l_angleIncrementInfo:f_RIGHT_FRAME:intValue_0() )
        ELSEIF ( JR_Eq( Self:f_currentRelativeAngle, 180 ) )
            l_rotationAnimationInterface := Self:f_rotationAnimationInterface
            l_angleIncrementInfo := l_rotationAnimationInterface:getAngleInfoP_0():getAngleIncrementInfo_0()
            l_rotationAnimationInterfaceComp_00c560ea1d := ::getOwnerLayerInterface_0()
            l_rotationAnimationInterfaceComp_00c560ea1d:setFrame_1( l_angleIncrementInfo:f_LEFT_FRAME:intValue_0() )
        ENDIF
    RETURN NIL



