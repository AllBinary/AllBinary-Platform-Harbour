// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointLogHelper INHERIT JObject
   METHOD initFields_WaypointLogHelper()
   METHOD jinit_WaypointLogHelper_0()
   METHOD onWaypointEvent_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer)
   METHOD addWaypointFromBuilding_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer)
   METHOD addWaypointFromBuildingList_3(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, l_list)
   METHOD insertWaypoint_4(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName)
   METHOD insertWaypointList_5(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName, l_list)
   METHOD setRandomGeographicMapCellHistoryList_2(l_associatedAdvancedRTSGameLayer, l_pathsList)
   METHOD moveAwayFromBuilding_1(l_associatedAdvancedRTSGameLayer)
   METHOD needToMove_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior)
   METHOD setRandomGeographicMapCellHistory_1(l_associatedAdvancedRTSGameLayer)
   METHOD setCurrentPathGeographicMapCellPosition_3(l_associatedAdvancedRTSGameLayer, l_existingCurrentPathGeographicM_5b75ea4d55, l_currentPathGeographicMapCellPosition)
   METHOD setNextUnvisitedPathGeographicMa_f8e1c4935e(l_associatedAdvancedRTSGameLayer, l_existingNextUnvisitedPathGeogr_79586ec1f0, l_nextUnvisitedPathGeographicMapCellPosition)
ENDCLASS

CREATE CLASS WaypointLogHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WaypointLogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointLogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointLogHelper_jstatics
    ::f_instance := WaypointLogHelper():jinit_WaypointLogHelper_0()
   RETURN Self

METHOD initFields_WaypointLogHelper() CLASS WaypointLogHelper
   WaypointLogHelper_jcls()
   RETURN Self

METHOD jinit_WaypointLogHelper_0() CLASS WaypointLogHelper
   ::JObject:jinit_JObject_0()
   ::initFields_WaypointLogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS WaypointLogHelper_jstatics
        RETURN WaypointLogHelper_jcls():f_instance

    
METHOD onWaypointEvent_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD addWaypointFromBuilding_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD addWaypointFromBuildingList_3(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, l_list) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD insertWaypoint_4(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD insertWaypointList_5(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName, l_list) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD setRandomGeographicMapCellHistoryList_2(l_associatedAdvancedRTSGameLayer, l_pathsList) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD moveAwayFromBuilding_1(l_associatedAdvancedRTSGameLayer) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD needToMove_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD setRandomGeographicMapCellHistory_1(l_associatedAdvancedRTSGameLayer) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD setCurrentPathGeographicMapCellPosition_3(l_associatedAdvancedRTSGameLayer, l_existingCurrentPathGeographicM_5b75ea4d55, l_currentPathGeographicMapCellPosition) CLASS WaypointLogHelper
    RETURN NIL

    
METHOD setNextUnvisitedPathGeographicMa_f8e1c4935e(l_associatedAdvancedRTSGameLayer, l_existingNextUnvisitedPathGeogr_79586ec1f0, l_nextUnvisitedPathGeographicMapCellPosition) CLASS WaypointLogHelper
    RETURN NIL



