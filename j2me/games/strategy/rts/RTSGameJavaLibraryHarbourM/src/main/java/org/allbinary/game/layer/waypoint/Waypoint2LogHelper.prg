// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS Waypoint2LogHelper INHERIT JObject
   METHOD initFields_Waypoint2LogHelper()
   METHOD jinit_Waypoint2LogHelper_0()
   METHOD initRange_3(l_associatedAdvancedRTSGameLayer, l_closeRange, l_sensorRange)
   METHOD processPossibleTarget_6(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed)
   METHOD processSetTarget_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_layerInterface, l_anotherTargetDistance)
   METHOD processPossibleTargetCloser_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_layerInterface, l_anotherTargetDistance)
   METHOD setTarget_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_layerInterface, l_anotherTargetDistance)
   METHOD setTargetPath_1(l_associatedAdvancedRTSGameLayer)
   METHOD setTargetPathIgnoreNewPath_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2)
   METHOD processWaypoint_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_targetLayer, l_size)
   METHOD processWaypointTracked_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2)
   METHOD processWaypointTrackedVisit_2(l_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition)
   METHOD processWaypointTrackedWithoutProgress_2(l_associatedAdvancedRTSGameLayer, l_reason)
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

CREATE CLASS Waypoint2LogHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION Waypoint2LogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Waypoint2LogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Waypoint2LogHelper_jstatics
    ::f_instance := Waypoint2LogHelper():jinit_Waypoint2LogHelper_0()
   RETURN Self

METHOD initFields_Waypoint2LogHelper() CLASS Waypoint2LogHelper
   Waypoint2LogHelper_jcls()
   RETURN Self

METHOD jinit_Waypoint2LogHelper_0() CLASS Waypoint2LogHelper
   ::JObject:jinit_JObject_0()
   ::initFields_Waypoint2LogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS Waypoint2LogHelper_jstatics
        RETURN Waypoint2LogHelper_jcls():f_instance

    
METHOD initRange_3(l_associatedAdvancedRTSGameLayer, l_closeRange, l_sensorRange) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processPossibleTarget_6(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_layerInterface, l_anotherTargetDistance, l_isShorterThanCurrentTargetDistance, l_isCurrentTargetDestroyed) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processSetTarget_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_layerInterface, l_anotherTargetDistance) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processPossibleTargetCloser_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_layerInterface, l_anotherTargetDistance) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD setTarget_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_layerInterface, l_anotherTargetDistance) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD setTargetPath_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD setTargetPathIgnoreNewPath_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processWaypoint_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_targetLayer, l_size) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processWaypointTracked_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processWaypointTrackedVisit_2(l_associatedAdvancedRTSGameLayer, l_geographicMapCellPosition) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processWaypointTrackedWithoutProgress_2(l_associatedAdvancedRTSGameLayer, l_reason) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD wander_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD targetDestroyed_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processTargeting_3(l_associatedAdvancedRTSGameLayer, l_dx, l_dy) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD processTargetingNonWayPoint_3(l_associatedAdvancedRTSGameLayer, l_dx, l_dy) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD removeWaypoint_4(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_waypointLayer, l_reason) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD removeWaypointList_3(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior2, l_list) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD removeWaypointClear_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD clearTarget_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD addWaypointFromUser_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) CLASS Waypoint2LogHelper
    RETURN NIL

    
METHOD targetMovedSoRetarget_1(l_associatedAdvancedRTSGameLayer) CLASS Waypoint2LogHelper
    RETURN NIL



