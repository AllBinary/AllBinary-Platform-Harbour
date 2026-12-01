// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS Waypoint2SelectedLogHelper INHERIT Waypoint2LogHelper
   VAR f_logUtil
   VAR f_commonSeps
   VAR f_positionStrings
   VAR f_stringUtil
   VAR f_ENEMY_POSSIBLE_TARGET
   VAR f_CLOSE_RANGE
   VAR f_SENSOR_RANGE
   VAR f_ONLY_TARGETS
   VAR f_SHORTER_THAN_CURRENT_TARGET_DISTANCE
   VAR f_CURRENT_TARGET_DESTROYED
   VAR f_CURRENT_TARGET_NOT_AVAILABLE
   VAR f_PROCESS_POSSIBLE_TARGET
   MESSAGE initFields_Waypoint2SelectedLogHelper METHOD jm1()
   METHOD jinit_Waypoint2SelectedLogHelper_0()
   METHOD initRange_3(l_associatedAdvancedRTSGameLayer, l_closeRange, l_sensorRange)
   METHOD processPossibleTarget_6(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed)
   METHOD processSetTarget_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance)
   METHOD processPossibleTargetCloser_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance)
   METHOD setTarget_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance)
   METHOD setTargetPath_1(l_associatedAdvancedRTSGameLayer)
   METHOD setTargetPathIgnoreNewPath_2(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase)
   METHOD processWaypoint_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_targetLayer, l_size)
   METHOD processWaypointTracked_2(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase)
   METHOD processWaypointTrackedVisit_2(l_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition)
   MESSAGE processWaypointTrackedWithoutProgress_2 METHOD jm2(l_associatedAdvancedRTSGameLayer, l_reason)
   METHOD wander_1(l_associatedAdvancedRTSGameLayer)
   METHOD targetDestroyed_1(l_associatedAdvancedRTSGameLayer)
   METHOD processTargeting_3(l_associatedAdvancedRTSGameLayer, l_dx, l_dy)
   METHOD processTargetingNonWayPoint_3(l_associatedAdvancedRTSGameLayer, l_dx, l_dy)
   METHOD removeWaypoint_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_waypointLayer, l_reason)
   METHOD removeWaypointList_3(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_list)
   METHOD removeWaypointClear_1(l_associatedAdvancedRTSGameLayer)
   METHOD clearTarget_1(l_associatedAdvancedRTSGameLayer)
   METHOD addWaypointFromUser_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer)
   METHOD targetMovedSoRetarget_1(l_associatedAdvancedRTSGameLayer)
ENDCLASS

CREATE CLASS Waypoint2SelectedLogHelper_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION Waypoint2SelectedLogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Waypoint2SelectedLogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Waypoint2SelectedLogHelper_jstatics
    ::f_instanceC := Waypoint2SelectedLogHelper():jinit_Waypoint2SelectedLogHelper_0()
   RETURN Self

METHOD jm1() CLASS Waypoint2SelectedLogHelper
   Waypoint2SelectedLogHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_positionStrings := PositionStrings_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
    ::f_ENEMY_POSSIBLE_TARGET := e" Enemy Possible Target: "
    ::f_CLOSE_RANGE := e"closeRange: "
    ::f_SENSOR_RANGE := e" sensorRange: "
    ::f_ONLY_TARGETS := e" Only Targets: "
    ::f_SHORTER_THAN_CURRENT_TARGET_DISTANCE := e" isShorterThanCurrentTargetDistance: "
    ::f_CURRENT_TARGET_DESTROYED := e" isCurrentTargetDestroyed: "
    ::f_CURRENT_TARGET_NOT_AVAILABLE := e" isCurrentTargetNotAvailable: "
    ::f_PROCESS_POSSIBLE_TARGET := e"selected: processPossibleTarget1"
   RETURN Self

METHOD jinit_Waypoint2SelectedLogHelper_0() CLASS Waypoint2SelectedLogHelper
   ::Waypoint2LogHelper:jinit_Waypoint2LogHelper_0()
   ::initFields_Waypoint2SelectedLogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS Waypoint2SelectedLogHelper_jstatics
        RETURN Waypoint2SelectedLogHelper_jcls():f_instanceC

    
METHOD initRange_3(l_associatedAdvancedRTSGameLayer, l_closeRange, l_sensorRange) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_CLOSE_RANGE )
        l_stringBuffer:appendint_1( l_closeRange )
        l_stringBuffer:append_1( Self:f_SENSOR_RANGE )
        l_stringBuffer:appendint_1( l_sensorRange )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: initRange" )
    RETURN NIL

    
METHOD processPossibleTarget_6(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        IF ( l_waypointBehaviorBase:isWaypointListEmptyOrOnlyTargets_0() .AND. l_waypointBehaviorBase:isInSensorRange_2( l_layerInterface, l_anotherTargetDistance ) )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
            l_stringBuffer:append_1( Self:f_ONLY_TARGETS )
            l_stringBuffer:appendboolean_1( l_waypointBehaviorBase:isWaypointListEmptyOrOnlyTargets_0() )
            l_stringBuffer:append_1( Self:f_SHORTER_THAN_CURRENT_TARGET_DISTANCE )
            l_stringBuffer:appendboolean_1( l_isShorterThanCurrentTargetDistance )
            l_stringBuffer:append_1( Self:f_CURRENT_TARGET_DESTROYED )
            l_stringBuffer:appendboolean_1( l_isCurrentTargetDestroyed )
            l_stringBuffer:append_1( Self:f_CURRENT_TARGET_NOT_AVAILABLE )
            l_stringBuffer:appendboolean_1( (( l_waypointBehaviorBase:getCurrentTargetLayerInterface_0() == NIL )) )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_PROCESS_POSSIBLE_TARGET )
        ENDIF
    RETURN NIL

    
METHOD processSetTarget_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_waypointBehaviorBase:getCurrentTargetingStateString_0() )
        l_stringBuffer:append_1( Self:f_ENEMY_POSSIBLE_TARGET )
        l_stringBuffer:append_1( l_layerInterface:getName_0() )
        l_stringBuffer:append_1( e" anotherTargetDistance: " )
        l_stringBuffer:appendint_1( l_anotherTargetDistance )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: processPossibleTarget2" )
    RETURN NIL

    
METHOD processPossibleTargetCloser_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_waypointBehaviorBase:getCurrentTargetingStateString_0() )
        l_stringBuffer:append_1( Self:f_ENEMY_POSSIBLE_TARGET )
        l_stringBuffer:append_1( l_layerInterface:getName_0() )
        l_stringBuffer:append_1( e" anotherTargetDistance: " )
        l_stringBuffer:appendint_1( l_anotherTargetDistance )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: processPossibleTarget3" )
    RETURN NIL

    
METHOD setTarget_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_layerInterface, l_anotherTargetDistance) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_waypointBehaviorBase:getName_0() )
        l_stringBuffer:append_1( e" targeting: " )
        l_stringBuffer:append_1( l_layerInterface:getName_0() )
        l_stringBuffer:append_1( e" at: " )
        l_stringBuffer:appendint_1( l_anotherTargetDistance )
        l_stringBuffer:append_1( e" instead of: " )
        l_stringBuffer:append_1( l_waypointBehaviorBase:getCurrentTargetingStateString_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: setTarget" )
    RETURN NIL

    
METHOD setTargetPath_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2SelectedLogHelper
        Self:f_logUtil:putF_3( e"Target Destroyed", Self, e"selected: setTargetPath" )
    RETURN NIL

    
METHOD setTargetPathIgnoreNewPath_2(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" Set Path To Target: " )
        l_stringBuffer:append_1( l_waypointBehaviorBase:getCurrentTargetLayerInterface_0():getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_waypointBehaviorBase:getCurrentTargetLayerInterface_0() ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: setTargetPath" )
    RETURN NIL

    
METHOD processWaypoint_4(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase, l_targetLayer, l_size) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" Size: " )
        l_stringBuffer:appendint_1( l_size )
        l_stringBuffer:append_1( e" Waypoint: " )
        l_stringBuffer:append_1( l_targetLayer:getName_0() )
        l_stringBuffer:append_1( e" Target: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_waypointBehaviorBase:getCurrentTargetLayerInterface_0() ) )
        l_stringBuffer:append_1( e" isTrackingWaypoint: " )
        l_stringBuffer:appendboolean_1( l_waypointBehaviorBase:isTrackingWaypoint_0() )
        l_stringBuffer:append_1( e" WaypointOverridesAttacking: " )
        l_stringBuffer:appendboolean_1( l_waypointBehaviorBase:isWaypointOverridesAttacking_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: processWaypoint" )
    RETURN NIL

    
METHOD processWaypointTracked_2(l_associatedAdvancedRTSGameLayer, l_waypointBehaviorBase) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" currentPathGeographicMapCellPosition: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_waypointBehaviorBase:getCurrentPathGeographicMapCellPosition_0() ) )
        l_stringBuffer:append_1( e" nextUnvisitedPathGeographicMapCellPosition: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_waypointBehaviorBase:getNextUnvisitedPathGeographicMa_af600ac84f() ) )
        l_stringBuffer:append_1( e" Tracked: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_waypointBehaviorBase:getCurrentGeographicMapCellHistory_0():getTracked_0() ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: processWaypoint" )
    RETURN NIL

    
METHOD processWaypointTrackedVisit_2(l_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" Visited: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_geographicMapCellPosition ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: processWaypoint" )
    RETURN NIL

    
METHOD jm2(l_associatedAdvancedRTSGameLayer, l_reason) CLASS Waypoint2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( l_reason ):toString_0(), Self, e"turnTo" )
    RETURN NIL

    
METHOD wander_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2SelectedLogHelper
        Self:f_logUtil:putF_3( l_associatedAdvancedRTSGameLayer:getName_0(), Self, e"wander" )
    RETURN NIL

    
METHOD targetDestroyed_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" Target Destroyed" ):toString_0(), Self, e"selected: processTargeting" )
    RETURN NIL

    
METHOD processTargeting_3(l_associatedAdvancedRTSGameLayer, l_dx, l_dy) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_positionStrings:f_DX_LABEL )
        l_stringBuffer:appendint_1( l_dx )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_positionStrings:f_DY_LABEL )
        l_stringBuffer:appendint_1( l_dy )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: processTargeting" )
    RETURN NIL

    
METHOD processTargetingNonWayPoint_3(l_associatedAdvancedRTSGameLayer, l_dx, l_dy) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" Targeting Non Waypoint " )
        l_stringBuffer:append_1( Self:f_positionStrings:f_DX_LABEL )
        l_stringBuffer:appendint_1( l_dx )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( Self:f_positionStrings:f_DY_LABEL )
        l_stringBuffer:appendint_1( l_dy )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: processTargeting" )
    RETURN NIL

    
METHOD removeWaypoint_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_waypointLayer, l_reason) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_unitWaypointBehavior2:getName_0() )
        l_stringBuffer:append_1( e" remove: " )
        l_stringBuffer:append_1( l_waypointLayer:getName_0() )
        l_stringBuffer:append_1( e" because: " )
        l_stringBuffer:append_1( l_reason )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: removeWaypoint" )
    RETURN NIL

    
METHOD removeWaypointList_3(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_list) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_unitWaypointBehavior2:getName_0() )
        l_stringBuffer:append_1( e" Waypoints: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_list ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: removeWaypoint" )
    RETURN NIL

    
METHOD removeWaypointClear_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" Clearing removed waypoint" ):toString_0(), Self, e"selected: removeWaypoint" )
    RETURN NIL

    
METHOD clearTarget_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" Cleared Target" ):toString_0(), Self, e"selected: clearTarget" )
    RETURN NIL

    
METHOD addWaypointFromUser_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) CLASS Waypoint2SelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" Adding Waypoint to Selected: " )
        l_stringBuffer:append_1( l_advancedRTSGameLayer:getName_0() )
        IF ( l_advancedRTSGameLayer:getParentLayer_0() != NIL )
            l_stringBuffer:append_1( e" With Parent: " )
            l_stringBuffer:append_1( l_advancedRTSGameLayer:getParentLayer_0():getName_0() )
        ENDIF
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: onWaypointEvent" )
    RETURN NIL

    
METHOD targetMovedSoRetarget_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2SelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" - target moved so retargeting" ):toString_0(), Self, e"turnTo" )
    RETURN NIL



