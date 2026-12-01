// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS BasePatrolAI INHERIT BasicAI
   VAR f_maxDistance
   VAR f_currentDistance INIT 0
   VAR f_xTotalDistance INIT 0
   VAR f_lastKeyDirection INIT 0
   VAR f_keyDirection INIT 0
   METHOD initFields_BasePatrolAI()
   METHOD jinit_BasePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
   METHOD update_0()
   METHOD updateTotalDistance_0()
   METHOD changeDirectionIfReachedPacingAreaMax_0()
   METHOD nextDirection_0()
   METHOD disable_0()
ENDCLASS

CREATE CLASS BasePatrolAI_jstatics
   VAR f_MAX_DISTANCE
   VAR f_DIRECTION_ARRAY
   VAR f_FIRING_DISTANCE
   VAR f_SPEED
   METHOD jclinit()
ENDCLASS

FUNCTION BasePatrolAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasePatrolAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasePatrolAI_jstatics
    ::f_MAX_DISTANCE := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 2 )
    ::f_DIRECTION_ARRAY := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 3 )
    ::f_FIRING_DISTANCE := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 4 )
    ::f_SPEED := SmallIntegerSingletonFactory_jcls():getInstance_0():getAt_1( 5 )
   RETURN Self

METHOD initFields_BasePatrolAI() CLASS BasePatrolAI
   BasePatrolAI_jcls()
    ::f_lastKeyDirection := Canvas_jcls():f_RIGHT
    ::f_keyDirection := Canvas_jcls():f_RIGHT
   RETURN Self

    
METHOD jinit_BasePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS BasePatrolAI
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_BasePatrolAI()
        Self:f_maxDistance := l_hashtable:get_1( BasePatrolAI_jcls():f_MAX_DISTANCE )
        Self:f_currentDistance := Self:f_maxDistance:intValue_0()
   RETURN Self

    
METHOD update_0() CLASS BasePatrolAI
        ::updateTotalDistance_0()
        ::changeDirectionIfReachedPacingAreaMax_0()
    RETURN NIL

    
METHOD updateTotalDistance_0() CLASS BasePatrolAI
   LOCAL l_velocityInterfaceCompositeInterface, l_velocityProperties
        l_velocityInterfaceCompositeInterface := ::getOwnerLayerInterface_0()
        l_velocityProperties := l_velocityInterfaceCompositeInterface:getVelocityProperties_0()
        Self:f_xTotalDistance := JR_I32( Self:f_xTotalDistance + l_velocityProperties:getVelocityXBasicDecimalP_0():getScaled_0() )
    RETURN NIL

    
METHOD changeDirectionIfReachedPacingAreaMax_0() CLASS BasePatrolAI
   LOCAL l_mathUtil, l_totalDistance
        l_mathUtil := MathUtil_jcls():getInstance_0()
        l_totalDistance := l_mathUtil:abs_1( Self:f_xTotalDistance )
        IF ( l_totalDistance > Self:f_currentDistance )
            ::nextDirection_0()
        ENDIF
    RETURN NIL

    
METHOD nextDirection_0() CLASS BasePatrolAI
        IF ( JR_Eq( Self:f_lastKeyDirection, Canvas_jcls():f_LEFT ) )
            Self:f_keyDirection := Canvas_jcls():f_RIGHT
            Self:f_lastKeyDirection := Self:f_keyDirection
            Self:f_xTotalDistance := 0
        ELSEIF ( JR_Eq( Self:f_lastKeyDirection, Canvas_jcls():f_RIGHT ) )
            Self:f_keyDirection := Canvas_jcls():f_LEFT
            Self:f_lastKeyDirection := Self:f_keyDirection
            Self:f_xTotalDistance := 0
        ENDIF
    RETURN NIL

    
METHOD disable_0() CLASS BasePatrolAI
    RETURN NIL



