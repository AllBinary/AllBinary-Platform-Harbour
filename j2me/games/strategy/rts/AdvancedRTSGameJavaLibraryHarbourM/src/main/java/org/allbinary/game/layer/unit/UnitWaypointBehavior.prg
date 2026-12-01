// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS UnitWaypointBehavior INHERIT WaypointBehaviorBase
   VAR f_commonSeps
   VAR f_unitWaypointStrings
   VAR f_longWeaponRange INIT 0
   VAR f_sensorAction
   VAR f_completeTimeDelayHelper
   VAR f_currentGeographicMapCellHistoryP
   VAR f_lastPathGeographicMapCellPosition
   VAR f_currentPathGeographicMapCellPosition
   VAR f_FAKE_WAYPOINT_LAYER
   VAR f_targetList
   VAR f_possibleTargetList
   VAR f_associatedAdvancedRTSGameLayer
   VAR f_moving INIT .F.
   VAR f_movingFromStopped INIT .F.
   VAR f_waypointPathsListP
   VAR f_currentTargetDistance INIT 0
   VAR f_currentTargetLayerInterfaceP
   VAR f_trackingWaypoint INIT .F.
   VAR f_repeatedToLong
   METHOD initFields_UnitWaypointBehavior()
   METHOD jifaces()
   METHOD jinit_UnitWaypointBehavior_2(l_associatedAdvancedRTSGameLayer, l_fakeWaypoint)
   METHOD initRange_1(l_weaponRange)
   METHOD onEvent_1(l_eventObject)
   METHOD onWaypointEvent_1(l_event)
   METHOD addWaypointFromUser_1(l_advancedRTSGameLayer)
   METHOD addWaypointFromBuilding_1(l_advancedRTSGameLayer)
   METHOD isWaypointListEmptyOrOnlyTargets_0()
   METHOD insertWaypoint_2(l_index, l_rtsLayer)
   METHOD move_0()
   METHOD setRandomGeographicMapCellHistory_1(l_pathsList)
   METHOD setGeographicMapCellHistoryPath_1(l_geographicMapCellPositionBasicArrayList)
   METHOD canInsertWaypoint_2(l_index, l_rtsLayer)
   METHOD addBuildingChase_2(l_allbinaryLayer, l_cellPosition)
   METHOD moveAwayFromBuilding_1(l_buildingLayer)
   METHOD needToMove_0()
   METHOD getMovementLogicAsString_0()
   METHOD isMovingFromStopped_0()
   METHOD setMovingFromStopped_1(l_movingFromStopped)
   METHOD setWaypointPathsList_1(l_waypointPathsList)
   METHOD getWaypointPathsList_0()
   METHOD isMoving_0()
   METHOD setMoving_1(l_moving)
   METHOD isTrackingWaypoint_0()
   METHOD getPossibleTargetList_0()
   METHOD setLastPathGeographicMapCellPosition_1(l_lastPathGeographicMapCellPosition)
   METHOD getLastPathGeographicMapCellPosition_0()
   METHOD setCurrentPathGeographicMapCellPosition_1(l_currentPathGeographicMapCellPosition)
   METHOD getCurrentPathGeographicMapCellPosition_0()
   METHOD setSensorAction_1(l_sensorAction)
   METHOD getSensorAction_0()
   METHOD setCurrentTargetLayerInterface_1(l_currentTargetLayerInterface)
   METHOD getCurrentTargetLayerInterface_0()
   METHOD setCurrentTargetDistance_1(l_currentTargetDistance)
   METHOD getCurrentTargetDistance_0()
   METHOD getCompleteTimeDelayHelper_0()
   METHOD getCurrentGeographicMapCellHistory_0()
   METHOD setTrackingWaypoint_1(l_trackingWaypoint)
ENDCLASS

CREATE CLASS UnitWaypointBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UnitWaypointBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitWaypointBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitWaypointBehavior_jstatics
   RETURN Self

METHOD initFields_UnitWaypointBehavior() CLASS UnitWaypointBehavior
   UnitWaypointBehavior_jcls()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_unitWaypointStrings := UnitWaypointStrings_jcls():getInstance_0()
    ::f_longWeaponRange := 0
    ::f_sensorAction := SensorActionFactory_jcls():getInstance_0():f_ATTACK
    ::f_lastPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_currentPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
    ::f_moving := .F.
    ::f_movingFromStopped := .F.
    ::f_waypointPathsListP := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
    ::f_currentTargetDistance := Integer_jcls():f_MAX_VALUE
    ::f_currentTargetLayerInterfaceP := CollidableDestroyableDamageableLayer_jcls():getNullInstance_0()
    ::f_repeatedToLong := TimeDelayHelper():jinit_TimeDelayHelper_1( 22000 )
   RETURN Self

METHOD jifaces() CLASS UnitWaypointBehavior
   RETURN " WaypointEventListenerInterface " + ::WaypointBehaviorBase:jifaces()

    
METHOD jinit_UnitWaypointBehavior_2(l_associatedAdvancedRTSGameLayer, l_fakeWaypoint) CLASS UnitWaypointBehavior
   ::WaypointBehaviorBase:jinit_WaypointBehaviorBase_0()
   ::initFields_UnitWaypointBehavior()
        Self:f_associatedAdvancedRTSGameLayer := l_associatedAdvancedRTSGameLayer
        Self:f_completeTimeDelayHelper := TimeDelayHelper():jinit_TimeDelayHelper_1( 30000 )
        Self:f_targetList := BasicArrayListD():jinit_BasicArrayListD_0()
        Self:f_possibleTargetList := BasicArrayListD():jinit_BasicArrayListD_0()
        ::setWaypointPathsList_1( BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0() )
        Self:f_currentGeographicMapCellHistoryP := GeographicMapCellHistory():jinit_GeographicMapCellHistory_0()
        Self:f_FAKE_WAYPOINT_LAYER := l_fakeWaypoint
   RETURN Self

    
METHOD initRange_1(l_weaponRange) CLASS UnitWaypointBehavior
        Self:f_longWeaponRange := JR_IDiv( l_weaponRange, 2 )
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS UnitWaypointBehavior
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD onWaypointEvent_1(l_event) CLASS UnitWaypointBehavior
   LOCAL l_advancedRTSGameLayer
        l_advancedRTSGameLayer := l_event:getRtsLayer_0()
        Self:f_associatedAdvancedRTSGameLayer:f_waypointLogHelperP:onWaypointEvent_2( Self:f_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer )
        IF Self:f_associatedAdvancedRTSGameLayer:isSelected_0()
            ::addWaypointFromUser_1( l_advancedRTSGameLayer )
        ELSEIF l_advancedRTSGameLayer:shouldAddWaypointFromBuilding_0()
            ::addWaypointFromBuilding_1( l_advancedRTSGameLayer )
        ENDIF
    RETURN NIL

    
METHOD addWaypointFromUser_1(l_advancedRTSGameLayer) CLASS UnitWaypointBehavior
    RETURN NIL

    
METHOD addWaypointFromBuilding_1(l_advancedRTSGameLayer) CLASS UnitWaypointBehavior
        IF ( ( JR_Eq( l_advancedRTSGameLayer, PrimaryWaypointHelper_jcls():getInstance_0():getWaypointLayer_0() ) ) .OR. ( JR_Eq( l_advancedRTSGameLayer:getParentLayer_0(), Self:f_associatedAdvancedRTSGameLayer:getParentLayer_0() ) ) )
            IF ( ! Self:f_targetList:contains_1( l_advancedRTSGameLayer ) )
                Self:f_associatedAdvancedRTSGameLayer:f_waypointLogHelperP:addWaypointFromBuilding_2( Self:f_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer )
                IF l_advancedRTSGameLayer:isDestroyed_0()
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Trying to add a dead: " + JR_Str( l_advancedRTSGameLayer ) ) ) ) )
                ENDIF
                Self:f_targetList:add_1( l_advancedRTSGameLayer )
                Self:f_associatedAdvancedRTSGameLayer:f_waypointLogHelperP:addWaypointFromBuildingList_3( Self:f_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, Self:f_targetList )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD isWaypointListEmptyOrOnlyTargets_0() CLASS UnitWaypointBehavior
        RETURN .F.

    
METHOD insertWaypoint_2(l_index, l_rtsLayer) CLASS UnitWaypointBehavior
        IF ::canInsertWaypoint_2( l_index, l_rtsLayer )
            Self:f_associatedAdvancedRTSGameLayer:f_waypointLogHelperP:insertWaypoint_4( Self:f_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, ::getName_0() )
            IF l_rtsLayer:isDestroyed_0()
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Trying to add a dead: " + JR_Str( l_rtsLayer ) ) ) ) )
            ENDIF
            Self:f_targetList:addAt_2( l_index, l_rtsLayer )
            Self:f_associatedAdvancedRTSGameLayer:f_waypointLogHelperP:insertWaypointList_5( Self:f_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, ::getName_0(), Self:f_targetList )
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD move_0() CLASS UnitWaypointBehavior
        IF ::isMoving_0()
            ::setMovingFromStopped_1( .F. )
        ELSE
            ::setMovingFromStopped_1( .T. )
        ENDIF
        ::setMoving_1( .F. )
    RETURN NIL

    
METHOD setRandomGeographicMapCellHistory_1(l_pathsList) CLASS UnitWaypointBehavior
   LOCAL l_size, l_geographicMapCellPositionBasicArrayList
        l_size := l_pathsList:size_0()
        Self:f_associatedAdvancedRTSGameLayer:f_waypointLogHelperP:setRandomGeographicMapCellHistoryList_2( Self:f_associatedAdvancedRTSGameLayer, l_pathsList )
        IF ( l_size > 0 )
            l_geographicMapCellPositionBasicArrayList := BasicArrayListUtil_jcls():getInstance_0():getRandom_1( l_pathsList )
            ::setGeographicMapCellHistoryPath_1( l_geographicMapCellPositionBasicArrayList )
        ENDIF
    RETURN NIL

    
METHOD setGeographicMapCellHistoryPath_1(l_geographicMapCellPositionBasicArrayList) CLASS UnitWaypointBehavior
        Self:f_lastPathGeographicMapCellPosition := SimpleGeographicMapCellPositionFactory_jcls():f_NULL_GEOGRAPHIC_MAP_CELL_POSITION
        IF Self:f_associatedAdvancedRTSGameLayer:f_showMoreCaptionStates
            Self:f_associatedAdvancedRTSGameLayer:getCaptionAnimationHelper_0():update_2( Self:f_unitWaypointStrings:f_PATHING, BasicColorFactory_jcls():getInstance_0():f_GREEN )
        ENDIF
        Self:f_currentGeographicMapCellHistoryP:init_0()
        Self:f_associatedAdvancedRTSGameLayer:init_2( Self:f_currentGeographicMapCellHistoryP, l_geographicMapCellPositionBasicArrayList )
        ::setTrackingWaypoint_1( .T. )
        ::getCompleteTimeDelayHelper_0():setStartTimeTNT_0()
    RETURN NIL

    
METHOD canInsertWaypoint_2(l_index, l_rtsLayer) CLASS UnitWaypointBehavior
        IF ( Self:f_targetList:size_0() > 4 )
        ELSEIF Self:f_targetList:contains_1( l_rtsLayer )
        ELSE
            RETURN .T.
        ENDIF
        RETURN .F.

    
METHOD addBuildingChase_2(l_allbinaryLayer, l_cellPosition) CLASS UnitWaypointBehavior
    RETURN NIL

    
METHOD moveAwayFromBuilding_1(l_buildingLayer) CLASS UnitWaypointBehavior
   LOCAL l_geographicMapCellPosition, l_list, l_pathsList
        l_geographicMapCellPosition := Self:f_associatedAdvancedRTSGameLayer:getCurrentGeographicMapCellPosition_0()
        l_list := l_buildingLayer:f_geographicMapCellPositionAreaBase:getOccupyingGeographicMapCellPositionList_0()
        IF l_list:contains_1( l_geographicMapCellPosition )
            IF ::insertWaypoint_2( 0, Self:f_FAKE_WAYPOINT_LAYER )
                Self:f_associatedAdvancedRTSGameLayer:f_waypointLogHelperP:moveAwayFromBuilding_1( Self:f_associatedAdvancedRTSGameLayer )
                ::setCurrentTargetLayerInterface_1( Self:f_FAKE_WAYPOINT_LAYER )
                l_pathsList := l_buildingLayer:getMoveOutOfBuildAreaPath_1( l_geographicMapCellPosition )
                Self:f_associatedAdvancedRTSGameLayer:setClosestGeographicMapCellHistory_1( l_pathsList )
            ENDIF
        ENDIF
    RETURN NIL

    
METHOD needToMove_0() CLASS UnitWaypointBehavior
   LOCAL l_message
        Self:f_associatedAdvancedRTSGameLayer:f_waypointLogHelperP:needToMove_2( Self:f_associatedAdvancedRTSGameLayer, Self )
        IF ( ( ::isTrackingWaypoint_0() .OR. ( JR_Eq( Self:f_sensorAction, SensorActionFactory_jcls():getInstance_0():f_EVADE ) ) ) .OR. (( ( ! JR_Eq( Self:f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) ) .AND. ( ::getCurrentTargetDistance_0() >= JR_I32( Self:f_longWeaponRange + Self:f_currentTargetLayerInterfaceP:getHalfHeight_0() ) ) )) )
            Self:f_repeatedToLong:setStartTimeTNT_0()
            RETURN .T.
        ENDIF
        IF Self:f_repeatedToLong:isTimeTNT_0()
            l_message := ( e"Repeating too long: " + JR_Str( ::getMovementLogicAsString_0() ) )
            ForcedLogUtil_jcls():log_2( l_message, Self:f_associatedAdvancedRTSGameLayer )
        ENDIF
        RETURN .F.

    
METHOD getMovementLogicAsString_0() CLASS UnitWaypointBehavior
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"isTrackingWaypoint: " )
        l_stringBuffer:appendboolean_1( ::isTrackingWaypoint_0() )
        l_stringBuffer:append_1( e" sensorAction: " )
        l_stringBuffer:append_1( Self:f_sensorAction:f_name )
        l_stringBuffer:append_1( e" getCurrentTargetLayerInterface: " )
        l_stringBuffer:append_1( StringUtil_jcls():getInstance_0():toString_1( Self:f_currentTargetLayerInterfaceP ) )
        IF ( ! JR_Eq( Self:f_currentTargetLayerInterfaceP, CollidableDestroyableDamageableLayer_jcls():getNullInstance_0() ) )
            l_stringBuffer:append_1( e" Target Range: " )
            l_stringBuffer:appendint_1( ::getCurrentTargetDistance_0() )
            l_stringBuffer:append_1( e" >= " )
            l_stringBuffer:appendint_1( JR_I32( Self:f_longWeaponRange + Self:f_currentTargetLayerInterfaceP:getHalfHeight_0() ) )
        ENDIF
        RETURN l_stringBuffer:toString_0()

    
METHOD isMovingFromStopped_0() CLASS UnitWaypointBehavior
        RETURN Self:f_movingFromStopped

    
METHOD setMovingFromStopped_1(l_movingFromStopped) CLASS UnitWaypointBehavior
        Self:f_movingFromStopped := l_movingFromStopped
    RETURN NIL

    
METHOD setWaypointPathsList_1(l_waypointPathsList) CLASS UnitWaypointBehavior
        Self:f_waypointPathsListP := l_waypointPathsList
    RETURN NIL

    
METHOD getWaypointPathsList_0() CLASS UnitWaypointBehavior
        RETURN Self:f_waypointPathsListP

    
METHOD isMoving_0() CLASS UnitWaypointBehavior
        RETURN Self:f_moving

    
METHOD setMoving_1(l_moving) CLASS UnitWaypointBehavior
        Self:f_moving := l_moving
    RETURN NIL

    
METHOD isTrackingWaypoint_0() CLASS UnitWaypointBehavior
        RETURN Self:f_trackingWaypoint

    
METHOD getPossibleTargetList_0() CLASS UnitWaypointBehavior
        RETURN Self:f_possibleTargetList

    
METHOD setLastPathGeographicMapCellPosition_1(l_lastPathGeographicMapCellPosition) CLASS UnitWaypointBehavior
        Self:f_lastPathGeographicMapCellPosition := l_lastPathGeographicMapCellPosition
    RETURN NIL

    
METHOD getLastPathGeographicMapCellPosition_0() CLASS UnitWaypointBehavior
        RETURN Self:f_lastPathGeographicMapCellPosition

    
METHOD setCurrentPathGeographicMapCellPosition_1(l_currentPathGeographicMapCellPosition) CLASS UnitWaypointBehavior
        Self:f_currentPathGeographicMapCellPosition := l_currentPathGeographicMapCellPosition
    RETURN NIL

    
METHOD getCurrentPathGeographicMapCellPosition_0() CLASS UnitWaypointBehavior
        RETURN Self:f_currentPathGeographicMapCellPosition

    
METHOD setSensorAction_1(l_sensorAction) CLASS UnitWaypointBehavior
        Self:f_sensorAction := l_sensorAction
    RETURN NIL

    
METHOD getSensorAction_0() CLASS UnitWaypointBehavior
        RETURN Self:f_sensorAction

    
METHOD setCurrentTargetLayerInterface_1(l_currentTargetLayerInterface) CLASS UnitWaypointBehavior
        Self:f_currentTargetLayerInterfaceP := l_currentTargetLayerInterface
    RETURN NIL

    
METHOD getCurrentTargetLayerInterface_0() CLASS UnitWaypointBehavior
        RETURN Self:f_currentTargetLayerInterfaceP

    
METHOD setCurrentTargetDistance_1(l_currentTargetDistance) CLASS UnitWaypointBehavior
        Self:f_currentTargetDistance := l_currentTargetDistance
    RETURN NIL

    
METHOD getCurrentTargetDistance_0() CLASS UnitWaypointBehavior
        RETURN Self:f_currentTargetDistance

    
METHOD getCompleteTimeDelayHelper_0() CLASS UnitWaypointBehavior
        RETURN Self:f_completeTimeDelayHelper

    
METHOD getCurrentGeographicMapCellHistory_0() CLASS UnitWaypointBehavior
        RETURN Self:f_currentGeographicMapCellHistoryP

    
METHOD setTrackingWaypoint_1(l_trackingWaypoint) CLASS UnitWaypointBehavior
        Self:f_trackingWaypoint := l_trackingWaypoint
    RETURN NIL



