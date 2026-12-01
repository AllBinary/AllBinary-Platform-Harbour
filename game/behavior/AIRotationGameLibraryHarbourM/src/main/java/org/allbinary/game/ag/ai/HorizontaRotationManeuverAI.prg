// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS HorizontaRotationManeuverAI INHERIT BasicAI
   VAR f_circularIndexUtil
   VAR f_currentSpeedDivisor INIT 0
   VAR f_rotationAnimationInterface
   VAR f_baseVelocityInterface
   VAR f_velocityInterface
   MESSAGE initFields_HorizontaRotationManeuverAI METHOD jm1()
   METHOD jifaces()
   METHOD jinit_HorizontaRotationManeuverAI_2(l_ownerLayerInterface, l_gameInput)
   METHOD transition_0()
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD reverse_0()
   METHOD accelerate_0()
   METHOD drop_0()
   METHOD getId_0()
ENDCLASS

CREATE CLASS HorizontaRotationManeuverAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HorizontaRotationManeuverAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HorizontaRotationManeuverAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HorizontaRotationManeuverAI_jstatics
   RETURN Self

METHOD jm1() CLASS HorizontaRotationManeuverAI
   HorizontaRotationManeuverAI_jcls()
    ::f_circularIndexUtil := CircularIndexUtil_jcls():createInstanceAt_2( 10, Integer_jcls():f_MAX_VALUE )
    ::f_currentSpeedDivisor := 5
   RETURN Self

METHOD jifaces() CLASS HorizontaRotationManeuverAI
   RETURN " ArtificialIntelligenceTransitionInterface " + ::BasicAI:jifaces()

    
METHOD jinit_HorizontaRotationManeuverAI_2(l_ownerLayerInterface, l_gameInput) CLASS HorizontaRotationManeuverAI
   LOCAL l_rotationAnimationInterfaceComp_00c560ea1d, l_velocityInterfaceCompositeInterface, l_rotationAnimationInterface, l_angleIncrementInfo
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_HorizontaRotationManeuverAI()
        l_rotationAnimationInterfaceComp_00c560ea1d := ::getOwnerLayerInterface_0()
        Self:f_rotationAnimationInterface := l_rotationAnimationInterfaceComp_00c560ea1d:getRotationAnimationInterface_0()
        l_velocityInterfaceCompositeInterface := ::getOwnerLayerInterface_0()
        Self:f_baseVelocityInterface := l_velocityInterfaceCompositeInterface:getVelocityProperties_0()
        Self:f_velocityInterface := Self:f_baseVelocityInterface
        l_rotationAnimationInterface := Self:f_rotationAnimationInterface
        l_angleIncrementInfo := l_rotationAnimationInterface:getAngleInfoP_0():getAngleIncrementInfo_0()
        l_rotationAnimationInterfaceComp_00c560ea1d:setFrame_1( l_angleIncrementInfo:f_RIGHT_FRAME:intValue_0() )
   RETURN Self

    
METHOD transition_0() CLASS HorizontaRotationManeuverAI
   LOCAL l_rotationAnimationInterface, l_angleIncrementInfo, l_rotationAnimationInterfaceComp_00c560ea1d, l_allbinaryLayer
        l_rotationAnimationInterface := Self:f_rotationAnimationInterface
        l_angleIncrementInfo := l_rotationAnimationInterface:getAngleInfoP_0():getAngleIncrementInfo_0()
        l_rotationAnimationInterfaceComp_00c560ea1d := ::getOwnerLayerInterface_0()
        l_rotationAnimationInterfaceComp_00c560ea1d:setFrame_1( l_angleIncrementInfo:f_RIGHT_FRAME:intValue_0() )
        l_allbinaryLayer := ::getOwnerLayerInterface_0()
        l_allbinaryLayer:setPosition_3( l_allbinaryLayer:getXP_0(), 1, l_allbinaryLayer:getZP_0() )
    RETURN NIL

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS HorizontaRotationManeuverAI
   LOCAL l_rotationAnimationInterface, l_angleIncrementInfo, l_frame, l_ownerLayerInterface, l_displayInfo, l_index
        l_rotationAnimationInterface := (Self:f_rotationAnimationInterface)
        l_angleIncrementInfo := l_rotationAnimationInterface:getAngleInfoP_0():getAngleIncrementInfo_0()
        l_frame := Self:f_rotationAnimationInterface:getFrame_0()
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        IF ( ( JR_I32( l_ownerLayerInterface:getXP_0() - l_ownerLayerInterface:getWidth_0() ) <= 0 ) .AND. ( l_frame == l_angleIncrementInfo:f_LEFT_FRAME:intValue_0() ) )
            ::reverse_0()
            ::drop_0()
        ENDIF
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        IF ( ( JR_I32( l_ownerLayerInterface:getX2_0() + l_ownerLayerInterface:getWidth_0() ) > l_displayInfo:getLastWidth_0() ) .AND. ( l_frame == l_angleIncrementInfo:f_RIGHT_FRAME:intValue_0() ) )
            ::reverse_0()
            ::accelerate_0()
            ::drop_0()
        ENDIF
        l_index := Self:f_circularIndexUtil:getIndex_0()
        IF ( ( JR_IRem( l_index, Self:f_currentSpeedDivisor ) == 0 ) .AND. ( JR_IRem( l_index, 2 ) == 0 ) )
            ::BasicAI:processKeyAI_1( Canvas_jcls():f_UP )
            Self:f_velocityInterface:limitMaxXYVelocity_1( JR_IDiv( Self:f_velocityInterface:getMaxForwardVelocity_0(), Self:f_currentSpeedDivisor ) )
        ENDIF
        Self:f_circularIndexUtil:next_0()
        IF ( l_frame == l_angleIncrementInfo:f_LEFT_FRAME:intValue_0() )
            ::BasicAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM0 )
        ELSEIF ( l_frame == l_angleIncrementInfo:f_RIGHT_FRAME:intValue_0() )
            ::BasicAI:processKeyAI_1( Canvas_jcls():f_KEY_POUND )
        ENDIF
    RETURN NIL

    
METHOD reverse_0() CLASS HorizontaRotationManeuverAI
   LOCAL l_rotationAnimationInterface, l_angleIncrementInfo, l_frame, l_rotationAnimationInterfaceComp_00c560ea1d
        l_rotationAnimationInterface := Self:f_rotationAnimationInterface
        l_angleIncrementInfo := l_rotationAnimationInterface:getAngleInfoP_0():getAngleIncrementInfo_0()
        l_frame := Self:f_rotationAnimationInterface:getFrame_0()
        IF ( l_frame == l_angleIncrementInfo:f_LEFT_FRAME:intValue_0() )
            l_rotationAnimationInterfaceComp_00c560ea1d := ::getOwnerLayerInterface_0()
            l_rotationAnimationInterfaceComp_00c560ea1d:setFrame_1( l_angleIncrementInfo:f_RIGHT_FRAME:intValue_0() )
            Self:f_baseVelocityInterface:zero_0()
        ELSEIF ( l_frame == l_angleIncrementInfo:f_RIGHT_FRAME:intValue_0() )
            l_rotationAnimationInterfaceComp_00c560ea1d := ::getOwnerLayerInterface_0()
            l_rotationAnimationInterfaceComp_00c560ea1d:setFrame_1( l_angleIncrementInfo:f_LEFT_FRAME:intValue_0() )
            Self:f_baseVelocityInterface:zero_0()
        ENDIF
    RETURN NIL

    
METHOD accelerate_0() CLASS HorizontaRotationManeuverAI
        IF ( Self:f_currentSpeedDivisor > 1 )
            Self:f_currentSpeedDivisor--
        ENDIF
    RETURN NIL

    
METHOD drop_0() CLASS HorizontaRotationManeuverAI
   LOCAL l_displayInfo, l_ownerLayerInterface, l_y
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_y := l_ownerLayerInterface:getYP_0()
        IF ( JR_I32( l_ownerLayerInterface:getY2_0() + l_ownerLayerInterface:getHeight_0() ) > l_displayInfo:getLastHeight_0() )
            l_y := 0
        ELSE
            l_y := JR_I32( l_y + JR_I32( l_ownerLayerInterface:getHeight_0() + 1 ) )
        ENDIF
        l_ownerLayerInterface:setPosition_3( l_ownerLayerInterface:getXP_0(), l_y, l_ownerLayerInterface:getZP_0() )
    RETURN NIL

    
METHOD getId_0() CLASS HorizontaRotationManeuverAI
        RETURN ArtificialIntelligence_jcls():f_AI_ID



