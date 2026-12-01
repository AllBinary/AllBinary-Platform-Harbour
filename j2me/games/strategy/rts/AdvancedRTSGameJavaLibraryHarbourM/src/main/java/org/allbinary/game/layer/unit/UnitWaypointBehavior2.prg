// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS UnitWaypointBehavior2 INHERIT UnitWaypointBehavior
   VAR f_logUtil
   VAR f_unitWaypointStrings
   VAR f_basicColorFactory
   VAR f_layerDistanceUtil
   VAR f_pathFindingThreadPool
   VAR f_progressTimeDelayHelper
   VAR f_wanderPathsList
   VAR f_waypointPathRunnable
   VAR f_sensorRange INIT 0
   VAR f_closeRange INIT 0
   VAR f_nextUnvisitedPathGeographicMapCellPosition
   VAR f_afterNextUnvisitedPathGeograph_f7047c13cb
   VAR f_waitingOnTargetPath INIT .F.
   VAR f_waitingOnWaypointPath INIT .F.
   VAR f_targetWithoutCachedPathLayerInterface
   VAR f_buildingSteeringVisitor
   METHOD initFields_UnitWaypointBehavior2()
   METHOD jinit_UnitWaypointBehavior2_2(l_ownerAdvancedRTSGameLayer, l_fakeWaypoint)
   METHOD initRange_1(l_weaponRange)
   MESSAGE getNextUnvisitedPathGeographicMa_af600ac84f METHOD jm1()
   METHOD isRunning_0()
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD onEnemyMovement_1(l_layerInterface)
   METHOD processPossibleTarget_2(l_layerInterface, l_anotherTargetDistance)
   METHOD teleportIfNoProgress_0()
   METHOD setTarget_2(l_layerInterface, l_anotherTargetDistance)
   METHOD setTargetPath_0()
   METHOD setGeographicMapCellHistoryPath_1(l_geographicMapCellPositionBasicArrayList)
   METHOD processWaypoint_0()
   METHOD wander_0()
   METHOD visitIfAtMidPoint_1(l_geographicMapCellPosition)
   METHOD processTargetList_0()
   METHOD processTargeting_0()
   MESSAGE updateCurrentPathGeographicMapCellPosition_0 METHOD jm2()
   METHOD setWaypointPath_1(l_waypointLayer)
   METHOD runWaypointPathTask_1(l_waypointLayer)
   METHOD removeWaypoint_2(l_waypointLayer, l_reason)
   METHOD clearTarget_0()
   METHOD isWaypointListEmptyOrOnlyTargets_0()
   METHOD isCloseRange_2(l_layerInterface, l_targetDistance)
   METHOD isInSensorRange_2(l_layerInterface, l_targetDistance)
   METHOD getCurrentTargetingStateString_0()
   METHOD addWaypointFromUser_1(l_advancedRTSGameLayer)
   METHOD addBuildingChase_2(l_allbinaryLayer, l_cellPosition)
   METHOD buildingChase_2(l_allbinaryLayer, l_cellPosition)
ENDCLASS

CREATE CLASS UnitWaypointBehavior2_jstatics
   VAR f_runningWaypointPathList
   VAR f_TARGET_DISTANCE INIT e"Target Distance"
   VAR f_TARGET_LAYER INIT e"Target Layer"
   METHOD jclinit()
ENDCLASS

FUNCTION UnitWaypointBehavior2_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitWaypointBehavior2_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitWaypointBehavior2_jstatics
    ::f_runningWaypointPathList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD initFields_UnitWaypointBehavior2() CLASS UnitWaypointBehavior2
   UnitWaypointBehavior2_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_unitWaypointStrings := UnitWaypointStrings_jcls():getInstance_0()
    ::f_basicColorFactory := BasicColorFactory_jcls():getInstance_0()
    ::f_layerDistanceUtil := LayerDistanceUtil_jcls():getInstance_0()
    ::f_pathFindingThreadPool := PathFindingThreadPool_jcls():getInstance_0()
    ::f_sensorRange := 0
    ::f_closeRange := 0
    ::f_nextUnvisitedPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_afterNextUnvisitedPathGeograph_f7047c13cb := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_targetWithoutCachedPathLayerInterface := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
    ::f_buildingSteeringVisitor := UnitWaypointBehavior2_BuildingSt_db22363520():jinit_UnitWaypointBehavior2_Buil_846e02c6cc()
   RETURN Self

    
METHOD jinit_UnitWaypointBehavior2_2(l_ownerAdvancedRTSGameLayer, l_fakeWaypoint) CLASS UnitWaypointBehavior2
   LOCAL l_features
        ::UnitWaypointBehavior:jinit_UnitWaypointBehavior_2( l_ownerAdvancedRTSGameLayer, l_fakeWaypoint )
        ::initFields_UnitWaypointBehavior2()
        Self:f_progressTimeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 5000 )
        Self:f_wanderPathsList := BasicArrayListD():jinit_BasicArrayListD_0()
        l_features := Features_jcls():getInstance_0()
        Self:f_waypointPathRunnable := IIF( J2MEUtil_jcls():isHTML_0(), MultipassWaypointPathRunnable():jinit_MultipassWaypointPathRunnable_0(), WaypointPathRunnable():jinit_WaypointPathRunnable_0() )
   RETURN Self

    
METHOD initRange_1(l_weaponRange) CLASS UnitWaypointBehavior2
        ::UnitWaypointBehavior:initRange_1( l_weaponRange )
        Self:f_closeRange := l_weaponRange
        Self:f_sensorRange := JR_I32( l_weaponRange * 4 )
        Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:initRange_3( Self:f_associatedAdvancedRTSGameLayer, Self:f_closeRange, Self:f_sensorRange )
    RETURN NIL

    
METHOD jm1() CLASS UnitWaypointBehavior2
        RETURN Self:f_nextUnvisitedPathGeographicMapCellPosition

    
METHOD isRunning_0() CLASS UnitWaypointBehavior2
        IF Self:f_waypointPathRunnable:isRunning_0()
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS UnitWaypointBehavior2
        IF Self:f_waypointPathRunnable:isRunning_0()
            IF ( ! JR_Eq( Self:f_waypointPathsListP, UnitWaypointBehavior2_jcls():f_runningWaypointPathList ) )
                Self:f_waypointPathRunnable:setRunning_1( .F. )
                IF Self:f_waitingOnTargetPath
                    ::setTargetPath_0()
                ELSEIF Self:f_waitingOnWaypointPath
                    ::setWaypointPath_1( Self:f_waypointPathRunnable:getTargetLayer_0() )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Should not happen" ) ) )
                ENDIF
            ELSE
                RETURN NIL
            ENDIF
        ENDIF
        ::processTargetList_0()
        IF ( ! Self:f_waypointPathRunnable:isRunning_0() )
            ::processWaypoint_0()
        ELSE
            RETURN NIL
        ENDIF
        IF ( ! Self:f_waypointPathRunnable:isRunning_0() )
            ::processTargeting_0()
        ELSE
            RETURN NIL
        ENDIF
        IF ( ! Self:f_waypointPathRunnable:isRunning_0() )
            ::teleportIfNoProgress_0()
        ELSE
            RETURN NIL
        ENDIF
    RETURN NIL

    
METHOD onEnemyMovement_1(l_layerInterface) CLASS UnitWaypointBehavior2
   LOCAL l_anotherTargetDistance
        l_anotherTargetDistance := Self:f_layerDistanceUtil:getDistance_2( Self:f_associatedAdvancedRTSGameLayer, l_layerInterface )
        IF ( JR_Eq( l_layerInterface, Self:f_currentTargetLayerInterfaceP ) )
            ::setCurrentTargetDistance_1( l_anotherTargetDistance )
        ELSE
            ::processPossibleTarget_2( l_layerInterface, l_anotherTargetDistance )
        ENDIF
    RETURN NIL

    
METHOD processPossibleTarget_2(l_layerInterface, l_anotherTargetDistance) CLASS UnitWaypointBehavior2
   LOCAL l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed
        l_isShorterThanCurrentTargetDistance := ( ::getCurrentTargetDistance_0() > l_anotherTargetDistance )
        l_isCurrentTargetDestroyed := ( ( ! JR_Eq( Self:f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) .AND. Self:f_currentTargetLayerInterfaceP:isDestroyed_0() )
        Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:processPossibleTarget_6( Self:f_associatedAdvancedRTSGameLayer, Self, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed )
        IF ( ( ::isWaypointListEmptyOrOnlyTargets_0() .AND. ::isInSensorRange_2( l_layerInterface, l_anotherTargetDistance ) ) .AND. (( l_isShorterThanCurrentTargetDistance .OR. l_isCurrentTargetDestroyed )) )
            Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:processSetTarget_4( Self:f_associatedAdvancedRTSGameLayer, Self, l_layerInterface, l_anotherTargetDistance )
            ::setTarget_2( l_layerInterface, l_anotherTargetDistance )
        ELSEIF ( ::isCloseRange_2( l_layerInterface, l_anotherTargetDistance ) .AND. (( l_isShorterThanCurrentTargetDistance .OR. l_isCurrentTargetDestroyed )) )
            Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:processPossibleTargetCloser_4( Self:f_associatedAdvancedRTSGameLayer, Self, l_layerInterface, l_anotherTargetDistance )
            ::setTarget_2( l_layerInterface, l_anotherTargetDistance )
        ENDIF
    RETURN NIL

    
METHOD teleportIfNoProgress_0() CLASS UnitWaypointBehavior2
   LOCAL l_geographicMapCellPosition
        IF ( ::isTrackingWaypoint_0() .OR. Self:f_associatedAdvancedRTSGameLayer:getParentLayer_0():isDestroyed_0() )
            IF ( Self:f_progressTimeDelayHelper:isTimeTNT_0() .AND. ( ! JR_Eq( Self:f_nextUnvisitedPathGeographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) ) )
                Self:f_associatedAdvancedRTSGameLayer:teleportTo_1( Self:f_nextUnvisitedPathGeographicMapCellPosition )
            ENDIF
            IF ::getCompleteTimeDelayHelper_0():isTimeTNT_0()
                l_geographicMapCellPosition := Self:f_currentGeographicMapCellHistoryP:getTracked_0():get_1( JR_I32( Self:f_currentGeographicMapCellHistoryP:getSize_0() - 1 ) )
                Self:f_associatedAdvancedRTSGameLayer:teleportTo_1( l_geographicMapCellPosition )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD setTarget_2(l_layerInterface, l_anotherTargetDistance) CLASS UnitWaypointBehavior2
   LOCAL l_geographicMapCellPosition, l_pathFindingLayerInterface, l_waypoint, l_list
        Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:setTarget_4( Self:f_associatedAdvancedRTSGameLayer, Self, l_layerInterface, l_anotherTargetDistance )
        Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_TARGET, BasicColorFactory_jcls():getInstance_0():f_GREEN )
        Self:f_associatedAdvancedRTSGameLayer:setLoad_1( 0 )
        ::setCurrentTargetDistance_1( l_anotherTargetDistance )
        ::setCurrentTargetLayerInterface_1( l_layerInterface )
        ::setTrackingWaypoint_1( .F. )
        Self:f_targetList:clear_0()
        IF ( ( ! ::isCloseRange_2( l_layerInterface, l_anotherTargetDistance ) ) .AND. ::canInsertWaypoint_2( 0, Self:f_currentTargetLayerInterfaceP ) )
            l_geographicMapCellPosition := Self:f_associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition_0()
            l_pathFindingLayerInterface := (Self:f_currentTargetLayerInterfaceP)
            l_waypoint := l_pathFindingLayerInterface:getWaypointBehavior_0():getWaypoint_0()
            l_list := l_waypoint:getPathsListFromCacheOnly_1( l_geographicMapCellPosition )
            ::setWaypointPathsList_1( l_list )
            IF ( Self:f_waypointPathsListP == NIL )
                Self:f_targetWithoutCachedPathLayerInterface := Self:f_currentTargetLayerInterfaceP
            ELSEIF ( Self:f_waypointPathsListP:size_0() != 0 )
                ::setTargetPath_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD setTargetPath_0() CLASS UnitWaypointBehavior2
        IF ( ! JR_Eq( Self:f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            IF Self:f_currentTargetLayerInterfaceP:isDestroyed_0()
                Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:setTargetPath_1( Self:f_associatedAdvancedRTSGameLayer )
                Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_KILL, Self:f_basicColorFactory:f_ORANGE )
                ::clearTarget_0()
                RETURN NIL
            ENDIF
            IF ( JR_Eq( Self:f_currentTargetLayerInterfaceP, Self:f_waypointPathRunnable:getTargetLayer_0() ) )
                Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:setTargetPathIgnoreNewPath_2( Self:f_associatedAdvancedRTSGameLayer, Self )
                ::insertWaypoint_2( 0, Self:f_currentTargetLayerInterfaceP )
                ::setRandomGeographicMapCellHistory_1( Self:f_waypointPathsListP )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD setGeographicMapCellHistoryPath_1(l_geographicMapCellPositionBasicArrayList) CLASS UnitWaypointBehavior2
        ::setCurrentPathGeographicMapCellPosition_1( SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION )
        Self:f_nextUnvisitedPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        ::UnitWaypointBehavior:setGeographicMapCellHistoryPath_1( l_geographicMapCellPositionBasicArrayList )
    RETURN NIL

    
METHOD processWaypoint_0() CLASS UnitWaypointBehavior2
   LOCAL l_size, l_targetLayer, l_geographicMapCellPosition, l_oldWaypointLayer, l_list
        l_size := Self:f_targetList:size_0()
        IF ( l_size > 0 )
            l_targetLayer := Self:f_targetList:get_1( 0 )
            Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:processWaypoint_4( Self:f_associatedAdvancedRTSGameLayer, Self, l_targetLayer, l_size )
            IF l_targetLayer:isDestroyed_0()
                Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_WAYPOINT_DESTROYED_SHORT, Self:f_basicColorFactory:f_YELLOW )
                ::removeWaypoint_2( l_targetLayer, Self:f_unitWaypointStrings:f_WAYPOINT_DESTROYED )
            ELSE
                l_geographicMapCellPosition := Self:f_associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition_0()
                IF ::isTrackingWaypoint_0()
                    Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:processWaypointTracked_2( Self:f_associatedAdvancedRTSGameLayer, Self )
                    IF ::visitIfAtMidPoint_1( l_geographicMapCellPosition )
                        Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:processWaypointTrackedVisit_2( Self:f_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition )
                    ENDIF
                    IF ( Self:f_currentGeographicMapCellHistoryP:isAllVisited2_0() .AND. ( ! JR_Eq( Self:f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) )
                        l_oldWaypointLayer := Self:f_currentTargetLayerInterfaceP
                        l_oldWaypointLayer:getWaypointBehavior_0():getWaypoint_0():visit_1( Self:f_associatedAdvancedRTSGameLayer )
                        Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_ALL_VISITED_SHORT, Self:f_basicColorFactory:f_GREEN )
                        ::removeWaypoint_2( Self:f_currentTargetLayerInterfaceP, Self:f_unitWaypointStrings:f_ALL_VISITED )
                    ENDIF
                ELSEIF ( ( Self:f_currentTargetLayerInterfaceP == NIL ) .OR. Self:f_waypointOverridesAttacking )
                    l_list := l_targetLayer:getWaypointBehavior_0():getWaypoint_0():getPathsListFromCacheOnly_1( l_geographicMapCellPosition )
                    ::setWaypointPathsList_1( l_list )
                    IF ( Self:f_waypointPathsListP == NIL )
                        Self:f_waitingOnWaypointPath := .T.
                        Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_THINKING, Self:f_basicColorFactory:f_GREEN )
                        ::runWaypointPathTask_1( l_targetLayer )
                        RETURN NIL
                    ENDIF
                    ::setWaypointPath_1( l_targetLayer )
                ENDIF
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD wander_0() CLASS UnitWaypointBehavior2
        IF Self:f_currentGeographicMapCellHistoryP:isAllVisited2_0()
            Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:wander_1( Self:f_associatedAdvancedRTSGameLayer )
            Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_WANDERING, Self:f_basicColorFactory:f_RED )
            Self:f_wanderPathsList:clear_0()
            Self:f_wanderPathsList:add_1( Self:f_associatedAdvancedRTSGameLayer:getSurroundingGeographicMapCellP_bc9e72174c() )
            ::setRandomGeographicMapCellHistory_1( Self:f_wanderPathsList )
        ENDIF
        ::visitIfAtMidPoint_1( ::getCurrentPathGeographicMapCellPosition_0() )
        ::updateCurrentPathGeographicMapCellPosition_0()
        Self:f_associatedAdvancedRTSGameLayer:trackTo_1( Self:f_unitWaypointStrings:f_NEXT_PATH_NODE )
    RETURN NIL

    
METHOD visitIfAtMidPoint_1(l_geographicMapCellPosition) CLASS UnitWaypointBehavior2
   LOCAL l_unitLayer, l_point, l_afterNextPoint, l_beyondMidPoint
        l_unitLayer := Self:f_associatedAdvancedRTSGameLayer
        IF ( ( ! JR_Eq( l_geographicMapCellPosition, SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION ) ) .AND. ( JR_Eq( Self:f_nextUnvisitedPathGeographicMapCellPosition, l_geographicMapCellPosition ) ) )
            l_point := l_geographicMapCellPosition:getMidPoint_0()
            l_afterNextPoint := Self:f_afterNextUnvisitedPathGeograph_f7047c13cb:getMidPoint_0()
            l_beyondMidPoint := .T.
            IF ( l_geographicMapCellPosition:getColumn_0() == Self:f_afterNextUnvisitedPathGeograph_f7047c13cb:getColumn_0() )
            ELSEIF ( l_point:getX_0() < l_afterNextPoint:getX_0() )
                IF ( JR_I32( l_unitLayer:getXP_0() + l_unitLayer:getHalfWidth_0() ) < l_point:getX_0() )
                    l_beyondMidPoint := .F.
                ENDIF
            ELSE
                IF ( JR_I32( l_unitLayer:getXP_0() + l_unitLayer:getHalfWidth_0() ) > l_point:getX_0() )
                    l_beyondMidPoint := .F.
                ENDIF
            ENDIF
            IF ( l_geographicMapCellPosition:getRow_0() == Self:f_afterNextUnvisitedPathGeograph_f7047c13cb:getRow_0() )
            ELSEIF ( l_point:getY_0() < l_afterNextPoint:getY_0() )
                IF ( JR_I32( l_unitLayer:getYP_0() + l_unitLayer:getHalfHeight_0() ) < l_point:getY_0() )
                    l_beyondMidPoint := .F.
                ENDIF
            ELSE
                IF ( JR_I32( l_unitLayer:getYP_0() + l_unitLayer:getHalfHeight_0() ) > l_point:getY_0() )
                    l_beyondMidPoint := .F.
                ENDIF
            ENDIF
            IF l_beyondMidPoint
                RETURN Self:f_currentGeographicMapCellHistoryP:visit_1( l_geographicMapCellPosition )
            ENDIF
        ENDIF
        RETURN .F.

    
METHOD processTargetList_0() CLASS UnitWaypointBehavior2
   LOCAL l_index, jvforN88532, l_layerInterface
        Self:f_targetWithoutCachedPathLayerInterface := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
        l_index := JR_I32( ::getPossibleTargetList_0():size_0() - 1 )
        jvforN88532 := .T.
        DO WHILE IIF( jvforN88532, ( jvforN88532 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_layerInterface := ::getPossibleTargetList_0():get_1( l_index )
            IF l_layerInterface:isDestroyed_0()
                ::getPossibleTargetList_0():remove_1( l_layerInterface )
            ELSE
                ::onEnemyMovement_1( l_layerInterface )
            ENDIF
        ENDDO
        IF ( ! JR_Eq( Self:f_targetWithoutCachedPathLayerInterface, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            Self:f_waitingOnTargetPath := .T.
            Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_THINKING_ABOUT_TARGET, Self:f_basicColorFactory:f_GREEN )
            ::runWaypointPathTask_1( Self:f_currentTargetLayerInterfaceP )
        ENDIF
        ::getPossibleTargetList_0():clear_0()
    RETURN NIL

    
METHOD processTargeting_0() CLASS UnitWaypointBehavior2
   LOCAL l_dx, l_dy, l_point
        IF ( ( ! JR_Eq( Self:f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) .AND. (( ::isInSensorRange_2( Self:f_currentTargetLayerInterfaceP, ::getCurrentTargetDistance_0() ) .OR. ::isTrackingWaypoint_0() )) )
            IF Self:f_currentTargetLayerInterfaceP:isDestroyed_0()
                Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:targetDestroyed_1( Self:f_associatedAdvancedRTSGameLayer )
                Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_KILL, Self:f_basicColorFactory:f_ORANGE )
                ::clearTarget_0()
                RETURN NIL
            ENDIF
            l_dx := 0
            l_dy := 0
            IF ::isTrackingWaypoint_0()
                ::updateCurrentPathGeographicMapCellPosition_0()
                l_point := Self:f_nextUnvisitedPathGeographicMapCellPosition:getMidPoint_0()
                l_dx := JR_I32( JR_I32( Self:f_associatedAdvancedRTSGameLayer:getXP_0() + Self:f_associatedAdvancedRTSGameLayer:getHalfWidth_0() ) - l_point:getX_0() )
                l_dy := JR_I32( JR_I32( Self:f_associatedAdvancedRTSGameLayer:getYP_0() + Self:f_associatedAdvancedRTSGameLayer:getHalfHeight_0() ) - l_point:getY_0() )
                Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:processTargeting_3( Self:f_associatedAdvancedRTSGameLayer, l_dx, l_dy )
            ELSE
                Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:processTargetingNonWayPoint_3( Self:f_associatedAdvancedRTSGameLayer, l_dx, l_dy )
                l_dx := JR_I32( (JR_I32( Self:f_associatedAdvancedRTSGameLayer:getXP_0() + Self:f_associatedAdvancedRTSGameLayer:getHalfWidth_0() )) - (JR_I32( Self:f_currentTargetLayerInterfaceP:getXP_0() + Self:f_currentTargetLayerInterfaceP:getHalfWidth_0() )) )
                l_dy := JR_I32( (JR_I32( Self:f_associatedAdvancedRTSGameLayer:getYP_0() + Self:f_associatedAdvancedRTSGameLayer:getHalfHeight_0() )) - (JR_I32( Self:f_currentTargetLayerInterfaceP:getYP_0() + Self:f_currentTargetLayerInterfaceP:getHalfHeight_0() )) )
            ENDIF
            Self:f_associatedAdvancedRTSGameLayer:trackToDXY_2( l_dx, l_dy )
        ELSE
            IF Self:f_associatedAdvancedRTSGameLayer:getParentLayer_0():isDestroyed_0()
                ::wander_0()
            ELSE
                IF Self:f_associatedAdvancedRTSGameLayer:f_showMoreCaptionStates
                    Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_STOP, Self:f_basicColorFactory:f_YELLOW )
                ENDIF
                Self:f_associatedAdvancedRTSGameLayer:allStop_0()
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD jm2() CLASS UnitWaypointBehavior2
        ::setLastPathGeographicMapCellPosition_1( ::getCurrentPathGeographicMapCellPosition_0() )
        ::setCurrentPathGeographicMapCellPosition_1( Self:f_nextUnvisitedPathGeographicMapCellPosition )
        Self:f_nextUnvisitedPathGeographicMapCellPosition := Self:f_currentGeographicMapCellHistoryP:getFirstUnvisited_0()
        Self:f_afterNextUnvisitedPathGeograph_f7047c13cb := Self:f_currentGeographicMapCellHistoryP:getAfterIfNotLast_1( Self:f_nextUnvisitedPathGeographicMapCellPosition )
        IF ( ! JR_Eq( ::getCurrentPathGeographicMapCellPosition_0(), Self:f_nextUnvisitedPathGeographicMapCellPosition ) )
            Self:f_progressTimeDelayHelper:setStartTimeTNT_0()
        ENDIF
    RETURN NIL

    
METHOD setWaypointPath_1(l_waypointLayer) CLASS UnitWaypointBehavior2
   LOCAL l_MAX
        IF ( Self:f_waypointPathsListP:size_0() != 0 )
            ::setCurrentTargetLayerInterface_1( l_waypointLayer )
            l_MAX := Integer_jcls():f_MAX_VALUE
            ::setCurrentTargetDistance_1( l_MAX )
            ::setRandomGeographicMapCellHistory_1( Self:f_waypointPathsListP )
        ELSE
            l_waypointLayer:getWaypointBehavior_0():getWaypoint_0():visit_1( Self:f_associatedAdvancedRTSGameLayer )
            Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_ALREADY_THERE_SHORT, Self:f_basicColorFactory:f_YELLOW )
            ::removeWaypoint_2( l_waypointLayer, Self:f_unitWaypointStrings:f_ALREADY_THERE )
        ENDIF
    RETURN NIL

    
METHOD runWaypointPathTask_1(l_waypointLayer) CLASS UnitWaypointBehavior2
        ::setWaypointPathsList_1( UnitWaypointBehavior2_jcls():f_runningWaypointPathList )
        IF Self:f_waypointPathRunnable:isRunning_0()
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Should never be running here" ) ) )
        ENDIF
        Self:f_waypointPathRunnable:setRunning_1( .T. )
        Self:f_waypointPathRunnable:setUnitLayer_1( Self:f_associatedAdvancedRTSGameLayer )
        Self:f_waypointPathRunnable:setTargetLayer_1( l_waypointLayer )
        Self:f_pathFindingThreadPool:runTask_1( Self:f_waypointPathRunnable )
    RETURN NIL

    
METHOD removeWaypoint_2(l_waypointLayer, l_reason) CLASS UnitWaypointBehavior2
        Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:removeWaypoint_4( Self:f_associatedAdvancedRTSGameLayer, Self, l_waypointLayer, l_reason )
        Self:f_targetList:remove_1( l_waypointLayer )
        Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:removeWaypointList_3( Self:f_associatedAdvancedRTSGameLayer, Self, Self:f_targetList )
        IF ( JR_Eq( Self:f_currentTargetLayerInterfaceP, l_waypointLayer ) )
            Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:removeWaypointClear_1( Self:f_associatedAdvancedRTSGameLayer )
            ::clearTarget_0()
        ENDIF
    RETURN NIL

    
METHOD clearTarget_0() CLASS UnitWaypointBehavior2
   LOCAL l_MAX
        Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:clearTarget_1( Self:f_associatedAdvancedRTSGameLayer )
        ::setCurrentTargetLayerInterface_1( CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() )
        ::setTrackingWaypoint_1( .F. )
        l_MAX := Integer_jcls():f_MAX_VALUE
        ::setCurrentTargetDistance_1( l_MAX )
        TrackingEventHandler_jcls():getInstance_0():fireEvent_1( Self:f_associatedAdvancedRTSGameLayer:getTrackingEvent_0() )
    RETURN NIL

    
METHOD isWaypointListEmptyOrOnlyTargets_0() CLASS UnitWaypointBehavior2
   LOCAL l_list, l_index, jvforN91959, l_layerInterface
        l_list := Self:f_targetList
        IF ( l_list:size_0() == 0 )
            RETURN .T.
        ENDIF
        l_index := JR_I32( l_list:size_0() - 1 )
        jvforN91959 := .T.
        DO WHILE IIF( jvforN91959, ( jvforN91959 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            l_layerInterface := l_list:get_1( l_index )
            IF l_layerInterface:isWaypointListEmptyOrOnlyTargets_0()
                RETURN .F.
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD isCloseRange_2(l_layerInterface, l_targetDistance) CLASS UnitWaypointBehavior2
        RETURN ( l_targetDistance < JR_I32( Self:f_closeRange + l_layerInterface:getHalfHeight_0() ) )

    
METHOD isInSensorRange_2(l_layerInterface, l_targetDistance) CLASS UnitWaypointBehavior2
        RETURN ( l_targetDistance < JR_I32( Self:f_sensorRange + l_layerInterface:getHalfHeight_0() ) )

    
METHOD getCurrentTargetingStateString_0() CLASS UnitWaypointBehavior2
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        IF ( ! JR_Eq( Self:f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            l_stringBuffer:append_1( UnitWaypointBehavior2_jcls():f_TARGET_LAYER )
            l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
            l_stringBuffer:append_1( Self:f_currentTargetLayerInterfaceP:getName_0() )
            l_stringBuffer:append_1( e" with " )
            l_stringBuffer:append_1( UnitWaypointBehavior2_jcls():f_TARGET_DISTANCE )
            l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
            l_stringBuffer:appendint_1( ::getCurrentTargetDistance_0() )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD addWaypointFromUser_1(l_advancedRTSGameLayer) CLASS UnitWaypointBehavior2
        IF l_advancedRTSGameLayer:isDestroyed_0()
            Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Trying to add a dead: " + JR_Str( l_advancedRTSGameLayer ) ) ) ) )
        ENDIF
        Self:f_associatedAdvancedRTSGameLayer:f_waypoint2LogHelperP:addWaypointFromUser_2( Self:f_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer )
        Self:f_targetList:clear_0()
        Self:f_targetList:add_1( l_advancedRTSGameLayer )
        ::clearTarget_0()
    RETURN NIL

    
METHOD addBuildingChase_2(l_allbinaryLayer, l_cellPosition) CLASS UnitWaypointBehavior2
        IF ( ! Self:f_buildingSteeringVisitor:getList_0():contains_1( l_allbinaryLayer ) )
            Self:f_buildingSteeringVisitor:getList_0():add_1( l_allbinaryLayer )
            Self:f_buildingSteeringVisitor:getPositionList_0():add_1( l_cellPosition )
        ENDIF
        IF ( ! ::getSteeringVisitorList_0():contains_1( Self:f_buildingSteeringVisitor ) )
            ::getSteeringVisitorList_0():add_1( Self:f_buildingSteeringVisitor )
        ENDIF
    RETURN NIL

    
METHOD buildingChase_2(l_allbinaryLayer, l_cellPosition) CLASS UnitWaypointBehavior2
        RETURN Self:f_associatedAdvancedRTSGameLayer:buildingChase_2( l_allbinaryLayer, l_cellPosition )


CREATE CLASS UnitWaypointBehavior2_BuildingSt_db22363520 INHERIT SteeringVisitor
   VAR f_positionList
   MESSAGE initFields_UnitWaypointBehavior2_53404213f4 METHOD jm1()
   MESSAGE jinit_UnitWaypointBehavior2_Buil_846e02c6cc METHOD jm2()
   METHOD visit_1(l_anyType)
   METHOD getPositionList_0()
ENDCLASS

CREATE CLASS UnitWaypointBehavior2_BuildingSt_db22363520_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UnitWaypointBehavior2_BuildingSt_db22363520_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitWaypointBehavior2_BuildingSt_db22363520_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitWaypointBehavior2_BuildingSt_db22363520_jstatics
   RETURN Self

METHOD jm1() CLASS UnitWaypointBehavior2_BuildingSt_db22363520
   UnitWaypointBehavior2_BuildingSt_db22363520_jcls()
        ::f_positionList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jm2() CLASS UnitWaypointBehavior2_BuildingSt_db22363520
   ::SteeringVisitor:jinit_SteeringVisitor_0()
   ::initFields_UnitWaypointBehavior2_53404213f4()
   RETURN Self

        
METHOD visit_1(l_anyType) CLASS UnitWaypointBehavior2_BuildingSt_db22363520
   LOCAL l_logUtil, l_allbinaryLayer, l_cellPosition, l_clear, jvrv, jvx := "", jvcN93358, l_e, l_commonStrings
            l_logUtil := LogUtil_jcls():getInstance_0()
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                IF ( ::getList_0():size_0() > 0 )
                    l_allbinaryLayer := ::getList_0():get_1( 0 )
                    l_cellPosition := ::getPositionList_0():get_1( 0 )
                    l_clear := ::buildingChase_2( l_allbinaryLayer, l_cellPosition )
                    IF l_clear
                        ::getList_0():clear_0()
                        Self:f_positionList:clear_0()
                        jvrv := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                    jvrv := BooleanFactory_jcls():getInstance_0():f_FALSE
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
                jvrv := NullUtil_jcls():getInstance_0():f_NULL_OBJECT
                jvx := "r"
                Break( JR_Esc() )
            RECOVER USING jvcN93358
                IF ValType( jvcN93358 ) != "C"
                    jvcN93358 := JR_Caught( jvcN93358 )
                    IF JR_InstanceOf( jvcN93358, "Exception" )
                    l_e := jvcN93358
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                l_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"visit", l_e )
                RETURN NullUtil_jcls():getInstance_0():f_NULL_OBJECT
                    ELSE
                        Break( jvcN93358 )
                    ENDIF
                ENDIF
            END SEQUENCE
            IF jvx == "r"
                RETURN jvrv
            ENDIF
            IF jvx == "r"
                RETURN jvrv
            ENDIF
            IF jvx == "r"
                RETURN jvrv
            ENDIF
        RETURN NIL

        
METHOD getPositionList_0() CLASS UnitWaypointBehavior2_BuildingSt_db22363520
            RETURN Self:f_positionList



