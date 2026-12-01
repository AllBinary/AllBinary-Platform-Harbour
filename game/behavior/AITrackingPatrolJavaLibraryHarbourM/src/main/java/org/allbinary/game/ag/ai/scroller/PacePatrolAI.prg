// Generated Code Do Not Modify
// package org.allbinary.game.ag.ai.scroller
#include "hbclass.ch"

CREATE CLASS PacePatrolAI INHERIT BasePatrolAI
   VAR f_trackingList
   VAR f_firingDistance INIT 0
   VAR f_isFollowLimitedByTerrain INIT .F.
   METHOD initFields_PacePatrolAI()
   METHOD jifaces()
   METHOD jinit_PacePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput)
   METHOD processAI_1(l_allBinaryLayerManager)
   METHOD setFiringDirectionForTargetIfInRange_0()
   METHOD disable_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onMovement_1(l_trackingEvent)
   METHOD getFiringDistance_0()
   METHOD setFiringDistance_1(l_firingDistance)
ENDCLASS

CREATE CLASS PacePatrolAI_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PacePatrolAI_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PacePatrolAI_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PacePatrolAI_jstatics
   RETURN Self

METHOD initFields_PacePatrolAI() CLASS PacePatrolAI
   PacePatrolAI_jcls()
    ::f_isFollowLimitedByTerrain := .F.
   RETURN Self

METHOD jifaces() CLASS PacePatrolAI
   RETURN " TrackingEventListenerInterface " + ::BasePatrolAI:jifaces()

    
METHOD jinit_PacePatrolAI_3(l_hashtable, l_ownerLayerInterface, l_gameInput) CLASS PacePatrolAI
        ::BasePatrolAI:jinit_BasePatrolAI_3( l_hashtable, l_ownerLayerInterface, l_gameInput )
        ::initFields_PacePatrolAI()
        TrackingEventHandler_jcls():getInstance_0():addListenerInterface_1( Self )
        Self:f_trackingList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD processAI_1(l_allBinaryLayerManager) CLASS PacePatrolAI
   LOCAL l_direction, l_directionFactory
        ::update_0()
        l_direction := ::setFiringDirectionForTargetIfInRange_0()
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        IF ( JR_Eq( l_direction, l_directionFactory:f_LEFT ) )
            IF ( ( ! JR_Eq( Self:f_lastKeyDirection, ::f_keyDirection ) ) .OR. ( ! Self:f_isFollowLimitedByTerrain ) )
                ::BasePatrolAI:processKeyAI_1( Canvas_jcls():f_LEFT )
            ENDIF
            ::f_keyDirection := Canvas_jcls():f_LEFT
            Self:f_lastKeyDirection := ::f_keyDirection
            ::f_xTotalDistance := 0
            ::BasePatrolAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM1 )
        ELSEIF ( JR_Eq( l_direction, l_directionFactory:f_RIGHT ) )
            IF ( ( ! JR_Eq( Self:f_lastKeyDirection, ::f_keyDirection ) ) .OR. ( ! Self:f_isFollowLimitedByTerrain ) )
                ::BasePatrolAI:processKeyAI_1( Canvas_jcls():f_RIGHT )
            ENDIF
            ::f_keyDirection := Canvas_jcls():f_RIGHT
            Self:f_lastKeyDirection := ::f_keyDirection
            ::f_xTotalDistance := 0
            ::BasePatrolAI:processKeyAI_1( Canvas_jcls():f_KEY_NUM1 )
        ELSE
            ::BasePatrolAI:processKeyAI_1( Self:f_keyDirection )
        ENDIF
    RETURN NIL

    
METHOD setFiringDirectionForTargetIfInRange_0() CLASS PacePatrolAI
   LOCAL l_directionFactory, l_ownerLayerInterface, l_direction, l_lastTrackingEvent, l_lastTrackingLayerInterface, l_directionCompositeInterface, l_size, l_index, jvforN79282, l_x, l_y, l_yDistance, l_xDistance, l_absXDistance, l_absYDistance
        l_directionFactory := DirectionFactory_jcls():getInstance_0()
        l_ownerLayerInterface := ::getOwnerLayerInterface_0()
        l_direction := l_directionFactory:f_NOT_BORDERED_WITH
        l_lastTrackingEvent := NIL
        l_lastTrackingLayerInterface := NIL
        l_directionCompositeInterface := NIL
        l_size := Self:f_trackingList:size_0()
        l_index := 0
        jvforN79282 := .T.
        DO WHILE IIF( jvforN79282, ( jvforN79282 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_lastTrackingEvent := Self:f_trackingList:get_1( 0 )
            l_lastTrackingLayerInterface := l_lastTrackingEvent:getLayerInterface_0()
            l_x := l_lastTrackingLayerInterface:getXP_0()
            l_y := l_lastTrackingLayerInterface:getYP_0()
            l_yDistance := JR_I32( JR_I32( l_ownerLayerInterface:getYP_0() - l_y ) - l_ownerLayerInterface:getHeight_0() )
            l_xDistance := JR_I32( JR_I32( l_ownerLayerInterface:getXP_0() - l_x ) - l_ownerLayerInterface:getWidth_0() )
            l_absXDistance := Math_jcls():abs_1( l_xDistance )
            l_absYDistance := Math_jcls():abs_1( l_yDistance )
            IF ( l_absYDistance <= 100 )
                IF ( l_absXDistance < JR_IDiv( ::getFiringDistance_0(), 2 ) )
                    l_directionCompositeInterface := ::getOwnerLayerInterface_0()
                    IF ( ( l_xDistance < 0 ) .AND. ( JR_Eq( l_directionCompositeInterface:getDirection_0(), l_directionFactory:f_RIGHT ) ) )
                        l_direction := l_directionFactory:f_RIGHT
                    ELSEIF ( ( l_xDistance > 0 ) .AND. ( JR_Eq( l_directionCompositeInterface:getDirection_0(), l_directionFactory:f_LEFT ) ) )
                        l_direction := l_directionFactory:f_LEFT
                    ENDIF
                ENDIF
            ENDIF
        ENDDO
        RETURN l_direction

    
METHOD disable_0() CLASS PacePatrolAI
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS PacePatrolAI
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onMovement_1(l_trackingEvent) CLASS PacePatrolAI
        Self:f_trackingList:clear_0()
        Self:f_trackingList:add_1( l_trackingEvent )
    RETURN NIL

    
METHOD getFiringDistance_0() CLASS PacePatrolAI
        RETURN Self:f_firingDistance

    
METHOD setFiringDistance_1(l_firingDistance) CLASS PacePatrolAI
        Self:f_firingDistance := l_firingDistance
    RETURN NIL



