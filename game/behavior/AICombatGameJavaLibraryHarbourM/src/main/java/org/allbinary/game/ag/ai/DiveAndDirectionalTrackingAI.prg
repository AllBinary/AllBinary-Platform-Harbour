// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai
#include "hbclass.ch"

CREATE CLASS DiveAndDirectionalTrackingAI INHERIT BasicAI
   VAR f_mathUtil
   VAR f_directionFactory
   VAR f_gameTickTimeDelayHelper
   VAR f_timeDelayHelper
   VAR f_list
   VAR f_directionalInterface
   VAR f_velocityInterface
   VAR f_directionToKeyMap
   VAR f_initialDropped INIT .F.
   VAR f_diveP INIT .F.
   VAR f_directionOfTarget
   VAR f_MIN_DISTANCE INIT 0
   VAR f_lastTrackingLayerInterface
   VAR f_artificialIntelligenceInterface
   VAR f_aiVistor
   VAR f_lastDirection
   MESSAGE initFields_DiveAndDirectionalTrackingAI METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_DiveAndDirectionalTrackingAI_4 METHOD jm2(l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitor)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD init_0()
   METHOD target_1(l_allBinaryLayerManager)
   METHOD verticalTargeting_1(l_x)
   METHOD horizontalTargeting_1(l_y)
   METHOD setDive_0()
   METHOD moveRight_0()
   METHOD moveLeft_0()
   METHOD moveDown_0()
   METHOD moveUp_0()
   METHOD dive_0()
   METHOD attack_0()
   METHOD drop_0()
   METHOD isBeyondTarget_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onMovement_1(l_trackingEvent)
   METHOD onDestroyed_1(l_destroyedEvent)
   METHOD setLastDirection_1(l_lastDirection)
   METHOD setLastKey_1(l_lastKey)
   METHOD getLastDirection_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS DiveAndDirectionalTrackingAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DiveAndDirectionalTrackingAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DiveAndDirectionalTrackingAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DiveAndDirectionalTrackingAI_jstatics
   RETURN Self

METHOD jm1() CLASS DiveAndDirectionalTrackingAI
   DiveAndDirectionalTrackingAI_jcls()
    ::f_mathUtil := MathUtil_jcls():getInstance_0()
    ::f_directionFactory := DirectionFactory_jcls():getInstance_0()
    ::f_gameTickTimeDelayHelper := GameTickTimeDelayHelperFactory_jcls():getInstance_0()
    ::f_timeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 500 )
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_directionToKeyMap := { Canvas_jcls():f_LEFT, Canvas_jcls():f_DOWN, Canvas_jcls():f_UP, Canvas_jcls():f_RIGHT }
    ::f_directionOfTarget := Direction_jcls():getInstance_1( 0 )
    ::f_MIN_DISTANCE := 40
    ::f_lastTrackingLayerInterface := AllBinaryLayer_jcls():f_NULL_ALLBINARY_LAYER
    ::f_lastDirection := DirectionFactory_jcls():getInstance_0():f_NO_DIRECTION
   RETURN Self

METHOD jifaces() CLASS DiveAndDirectionalTrackingAI
   RETURN " TrackingEventListenerInterface DestroyedEventListenerInterface " + ::BasicAI:jifaces()

    
METHOD jm2(l_ownerLayerInterface, l_artificialIntelligenceInterface, l_gameInput, l_visitor) CLASS DiveAndDirectionalTrackingAI
   LOCAL l_directionalCompositeInterface, l_velocityInterfaceCompositeInterface
        ::BasicAI:jinit_BasicAI_2( l_ownerLayerInterface, l_gameInput )
        ::initFields_DiveAndDirectionalTrackingAI()
        Self:f_aiVistor := l_visitor
        Self:f_artificialIntelligenceInterface := l_artificialIntelligenceInterface
        l_directionalCompositeInterface := ::getOwnerLayerInterface_0()
        Self:f_directionalInterface := l_directionalCompositeInterface:getDirectionalInterface_0()
        l_velocityInterfaceCompositeInterface := ::getOwnerLayerInterface_0()
        Self:f_velocityInterface := l_velocityInterfaceCompositeInterface:getVelocityProperties_0()
        DestroyedEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
        ::init_0()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS DiveAndDirectionalTrackingAI
        IF ::isBeyondTarget_0()
            ::init_0()
            Self:f_velocityInterface:zero_0()
        ENDIF
        IF ( ! Self:f_diveP )
            ::target_1( l_allBinaryLayerManager )
        ELSE
            ::dive_0()
            ::attack_0()
        ENDIF
        Self:f_list:clear_0()
    RETURN NIL

    
METHOD init_0() CLASS DiveAndDirectionalTrackingAI
        Self:f_diveP := .F.
        Self:f_directionOfTarget := DirectionFactory_jcls():getInstance_0():f_NOT_BORDERED_WITH
        TrackingEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
    RETURN NIL

    
METHOD target_1(l_allBinaryLayerManager) CLASS DiveAndDirectionalTrackingAI
   LOCAL l_lastTrackingEvent, l_layerInterface, l_ownerLayerInterface, l_groupArray, l_ownerGroupArray, l_x, l_y, l_yDistance, l_xDistance, l_directionFactory
        IF ( Self:f_list:size_0() == 0 )
            RETURN NIL
        ENDIF
        l_lastTrackingEvent := Self:f_list:removeAt_1( 0 )
        Self:f_lastTrackingLayerInterface := l_lastTrackingEvent:getLayerInterface_0()
        l_layerInterface := Self:f_lastTrackingLayerInterface
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_groupArray := l_layerInterface:getGroupInterface_0()
        l_ownerGroupArray := l_ownerLayerInterface:getGroupInterface_0()
        IF ( JR_Eq( l_groupArray, l_ownerGroupArray ) )
            RETURN NIL
        ENDIF
        l_x := Self:f_lastTrackingLayerInterface:getXP_0()
        l_y := Self:f_lastTrackingLayerInterface:getYP_0()
        l_yDistance := JR_I32( JR_I32( l_ownerLayerInterface:getYP_0() - l_y ) - l_ownerLayerInterface:getHeight_0() )
        l_xDistance := JR_I32( JR_I32( l_ownerLayerInterface:getXP_0() - l_x ) - l_ownerLayerInterface:getWidth_0() )
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        IF ( Self:f_mathUtil:abs_1( l_yDistance ) > Self:f_mathUtil:abs_1( l_xDistance ) )
            IF ( l_yDistance > Self:f_MIN_DISTANCE )
                Self:f_directionOfTarget := l_directionFactory:f_UP
            ELSEIF ( l_yDistance < JR_I32( - ( Self:f_MIN_DISTANCE ) ) )
                Self:f_directionOfTarget := l_directionFactory:f_DOWN
            ENDIF
        ELSE
            IF ( l_xDistance > Self:f_MIN_DISTANCE )
                Self:f_directionOfTarget := l_directionFactory:f_LEFT
            ELSEIF ( l_xDistance < JR_I32( - ( Self:f_MIN_DISTANCE ) ) )
                Self:f_directionOfTarget := l_directionFactory:f_RIGHT
            ENDIF
        ENDIF
        IF ( ( ! Self:f_initialDropped ) .AND. ( ! JR_Eq( Self:f_directionOfTarget, l_directionFactory:f_NOT_BORDERED_WITH ) ) )
            ::drop_0()
        ENDIF
        IF Self:f_initialDropped
            IF ( ( JR_Eq( Self:f_directionOfTarget, l_directionFactory:f_UP ) ) .OR. ( JR_Eq( Self:f_directionOfTarget, l_directionFactory:f_DOWN ) ) )
                ::verticalTargeting_1( l_x )
            ELSEIF ( ( JR_Eq( Self:f_directionOfTarget, l_directionFactory:f_LEFT ) ) .OR. ( JR_Eq( Self:f_directionOfTarget, l_directionFactory:f_RIGHT ) ) )
                ::horizontalTargeting_1( l_y )
            ELSE
                Self:f_artificialIntelligenceInterface:processAI_1( l_allBinaryLayerManager )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD verticalTargeting_1(l_x) CLASS DiveAndDirectionalTrackingAI
   LOCAL l_ownerLayerInterface
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        IF ( l_ownerLayerInterface:getXP_0() < l_x )
            ::moveRight_0()
        ENDIF
        IF ( l_ownerLayerInterface:getXP_0() > l_x )
            ::moveLeft_0()
        ENDIF
        IF ( ( l_ownerLayerInterface:getXP_0() > JR_I32( l_x - 3 ) ) .AND. ( l_ownerLayerInterface:getXP_0() < JR_I32( l_x + 3 ) ) )
            ::setDive_0()
        ENDIF
    RETURN NIL

    
METHOD horizontalTargeting_1(l_y) CLASS DiveAndDirectionalTrackingAI
   LOCAL l_ownerLayerInterface
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        IF ( l_ownerLayerInterface:getYP_0() < l_y )
            ::moveDown_0()
        ENDIF
        IF ( l_ownerLayerInterface:getYP_0() > l_y )
            ::moveUp_0()
        ENDIF
        IF ( ( l_ownerLayerInterface:getYP_0() > JR_I32( l_y - 3 ) ) .AND. ( l_ownerLayerInterface:getYP_0() < JR_I32( l_y + 3 ) ) )
            ::setDive_0()
        ENDIF
    RETURN NIL

    
METHOD setDive_0() CLASS DiveAndDirectionalTrackingAI
        Self:f_diveP := .T.
        Self:f_velocityInterface:zero_0()
        TrackingEventHandler_jcls():getInstance_0():removeListener_1( Self )
    RETURN NIL

    
METHOD moveRight_0() CLASS DiveAndDirectionalTrackingAI
        ::setLastDirection_1( Self:f_directionFactory:f_RIGHT )
        Self:f_directionalInterface:setFrameByDirection_1( Self:f_lastDirection )
        Self:f_aiVistor:visit_1( Self )
    RETURN NIL

    
METHOD moveLeft_0() CLASS DiveAndDirectionalTrackingAI
        ::setLastDirection_1( Self:f_directionFactory:f_LEFT )
        Self:f_directionalInterface:setFrameByDirection_1( Self:f_lastDirection )
        Self:f_aiVistor:visit_1( Self )
    RETURN NIL

    
METHOD moveDown_0() CLASS DiveAndDirectionalTrackingAI
        ::setLastDirection_1( Self:f_directionFactory:f_DOWN )
        Self:f_directionalInterface:setFrameByDirection_1( Self:f_lastDirection )
        Self:f_aiVistor:visit_1( Self )
    RETURN NIL

    
METHOD moveUp_0() CLASS DiveAndDirectionalTrackingAI
        ::setLastDirection_1( Self:f_directionFactory:f_UP )
        Self:f_directionalInterface:setFrameByDirection_1( Self:f_lastDirection )
        Self:f_aiVistor:visit_1( Self )
    RETURN NIL

    
METHOD dive_0() CLASS DiveAndDirectionalTrackingAI
        Self:f_directionalInterface:setFrameByDirection_1( Self:f_directionOfTarget )
        Self:f_aiVistor:visit_1( Self )
    RETURN NIL

    
METHOD attack_0() CLASS DiveAndDirectionalTrackingAI
        ::BasicAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM1 )
    RETURN NIL

    
METHOD drop_0() CLASS DiveAndDirectionalTrackingAI
        IF Self:f_timeDelayHelper:isTime_1( Self:f_gameTickTimeDelayHelper:f_startTime )
            Self:f_initialDropped := .T.
            Self:f_aiVistor:visit_1( Self )
        ENDIF
    RETURN NIL

    
METHOD isBeyondTarget_0() CLASS DiveAndDirectionalTrackingAI
        IF ( JR_Eq( Self:f_directionOfTarget, Self:f_directionFactory:f_DOWN ) )
            IF ( ::getOwnerLayerInterface_0():getYP_0() > JR_I32( Self:f_lastTrackingLayerInterface:getYP_0() + Self:f_MIN_DISTANCE ) )
                RETURN .T.
            ELSE
                RETURN .F.
            ENDIF
        ELSEIF ( JR_Eq( Self:f_directionOfTarget, Self:f_directionFactory:f_UP ) )
            IF ( ::getOwnerLayerInterface_0():getYP_0() < JR_I32( Self:f_lastTrackingLayerInterface:getYP_0() + Self:f_MIN_DISTANCE ) )
                RETURN .T.
            ELSE
                RETURN .F.
            ENDIF
        ELSEIF ( JR_Eq( Self:f_directionOfTarget, Self:f_directionFactory:f_RIGHT ) )
            IF ( ::getOwnerLayerInterface_0():getXP_0() > JR_I32( Self:f_lastTrackingLayerInterface:getXP_0() + Self:f_MIN_DISTANCE ) )
                RETURN .T.
            ELSE
                RETURN .F.
            ENDIF
        ELSEIF ( JR_Eq( Self:f_directionOfTarget, Self:f_directionFactory:f_LEFT ) )
            IF ( ::getOwnerLayerInterface_0():getXP_0() < JR_I32( Self:f_lastTrackingLayerInterface:getXP_0() + Self:f_MIN_DISTANCE ) )
                RETURN .T.
            ELSE
                RETURN .F.
            ENDIF
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS DiveAndDirectionalTrackingAI
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onMovement_1(l_trackingEvent) CLASS DiveAndDirectionalTrackingAI
        Self:f_list:add_1( l_trackingEvent )
    RETURN NIL

    
METHOD onDestroyed_1(l_destroyedEvent) CLASS DiveAndDirectionalTrackingAI
        IF ( JR_Eq( ::getOwnerLayerInterface_0(), l_destroyedEvent:getLayerInterface_0() ) )
            TrackingEventHandler_jcls():getInstance_0():removeListener_1( Self )
            DestroyedEventHandler_jcls():getInstance_0():removeListener_1( Self )
        ENDIF
    RETURN NIL

    
METHOD setLastDirection_1(l_lastDirection) CLASS DiveAndDirectionalTrackingAI
   LOCAL l_value
        Self:f_lastDirection := l_lastDirection
        l_value := ::getLastDirection_0():getValue_0()
        IF ( l_value < 4 )
            ::BasicAI:setLastKey_1( Self:f_directionToKeyMap[ l_value + 1 ] )
        ENDIF
    RETURN NIL

    
METHOD setLastKey_1(l_lastKey) CLASS DiveAndDirectionalTrackingAI
        ::BasicAI:setLastKey_1( l_lastKey )
        IF ( JR_Eq( ::getLastKey_0(), Canvas_jcls():f_LEFT ) )
            Self:f_lastDirection := DirectionFactory_jcls():getInstance_0():f_LEFT
        ELSEIF ( JR_Eq( ::getLastKey_0(), Canvas_jcls():f_DOWN ) )
            Self:f_lastDirection := DirectionFactory_jcls():getInstance_0():f_DOWN
        ELSEIF ( JR_Eq( ::getLastKey_0(), Canvas_jcls():f_UP ) )
            Self:f_lastDirection := DirectionFactory_jcls():getInstance_0():f_UP
        ELSEIF ( JR_Eq( ::getLastKey_0(), Canvas_jcls():f_RIGHT ) )
            Self:f_lastDirection := DirectionFactory_jcls():getInstance_0():f_RIGHT
        ENDIF
    RETURN NIL

    
METHOD getLastDirection_0() CLASS DiveAndDirectionalTrackingAI
        RETURN Self:f_lastDirection

    
METHOD toString_0() CLASS DiveAndDirectionalTrackingAI
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( ::BasicAI:toString_0() )
        l_stringBuffer:append_1( e" LastDirection: " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( ::getLastDirection_0() ) )
        RETURN l_stringBuffer:toString_0()



