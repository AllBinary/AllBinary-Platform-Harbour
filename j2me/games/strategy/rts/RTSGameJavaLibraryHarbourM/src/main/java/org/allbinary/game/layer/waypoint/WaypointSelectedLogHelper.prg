// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointSelectedLogHelper INHERIT WaypointLogHelper
   VAR f_logUtil
   VAR f_commonSeps
   VAR f_stringUtil
   METHOD initFields_WaypointSelectedLogHelper()
   METHOD jinit_WaypointSelectedLogHelper_0()
   METHOD onWaypointEvent_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer)
   METHOD addWaypointFromBuilding_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer)
   METHOD addWaypointFromBuildingList_3(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, l_list)
   METHOD insertWaypoint_4(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName)
   METHOD insertWaypointList_5(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName, l_list)
   MESSAGE setRandomGeographicMapCellHistoryList_2 METHOD jm1(l_associatedAdvancedRTSGameLayer, l_pathsList)
   METHOD moveAwayFromBuilding_1(l_associatedAdvancedRTSGameLayer)
   METHOD needToMove_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior)
   METHOD setRandomGeographicMapCellHistory_1(l_associatedAdvancedRTSGameLayer)
   MESSAGE setCurrentPathGeographicMapCellPosition_3 METHOD jm2(l_associatedAdvancedRTSGameLayer, l_existingCurrentPathGeographicM_5b75ea4d55, l_currentPathGeographicMapCellPosition)
   MESSAGE setNextUnvisitedPathGeographicMa_f8e1c4935e METHOD jm3(l_associatedAdvancedRTSGameLayer, l_existingNextUnvisitedPathGeogr_79586ec1f0, l_nextUnvisitedPathGeographicMapCellPosition)
ENDCLASS

CREATE CLASS WaypointSelectedLogHelper_jstatics
   VAR f_instanceC
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WaypointSelectedLogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointSelectedLogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointSelectedLogHelper_jstatics
    ::f_instanceC := WaypointSelectedLogHelper():jinit_WaypointSelectedLogHelper_0()
   RETURN Self

METHOD initFields_WaypointSelectedLogHelper() CLASS WaypointSelectedLogHelper
   WaypointSelectedLogHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_stringUtil := StringUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_WaypointSelectedLogHelper_0() CLASS WaypointSelectedLogHelper
   ::WaypointLogHelper:jinit_WaypointLogHelper_0()
   ::initFields_WaypointSelectedLogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS WaypointSelectedLogHelper_jstatics
        RETURN WaypointSelectedLogHelper_jcls():f_instanceC

    
METHOD onWaypointEvent_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) CLASS WaypointSelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" onWaypointEvent: " )
        l_stringBuffer:append_1( l_advancedRTSGameLayer:getName_0() )
        IF ( l_advancedRTSGameLayer:getParentLayer_0() != NIL )
            l_stringBuffer:append_1( e" With Parent: " )
            l_stringBuffer:append_1( l_advancedRTSGameLayer:getParentLayer_0():getName_0() )
        ENDIF
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"onWaypointEvent" )
    RETURN NIL

    
METHOD addWaypointFromBuilding_2(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer) CLASS WaypointSelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" Adding Waypoint: " )
        l_stringBuffer:append_1( l_advancedRTSGameLayer:getName_0() )
        IF ( l_advancedRTSGameLayer:getParentLayer_0() != NIL )
            l_stringBuffer:append_1( e" With Parent: " )
            l_stringBuffer:append_1( l_advancedRTSGameLayer:getParentLayer_0():getName_0() )
        ENDIF
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: onWaypointEvent" )
    RETURN NIL

    
METHOD addWaypointFromBuildingList_3(l_associatedAdvancedRTSGameLayer, l_advancedRTSGameLayer, l_list) CLASS WaypointSelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( e" Waypoints: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_list ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: onWaypointEvent" )
    RETURN NIL

    
METHOD insertWaypoint_4(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName) CLASS WaypointSelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_waypointName )
        l_stringBuffer:append_1( e" Insert: " )
        l_stringBuffer:append_1( l_rtsLayer:getName_0() )
        l_stringBuffer:append_1( e" for Waypoint: " )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: insertWaypoint" )
    RETURN NIL

    
METHOD insertWaypointList_5(l_associatedAdvancedRTSGameLayer, l_index, l_rtsLayer, l_waypointName, l_list) CLASS WaypointSelectedLogHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( l_waypointName )
        l_stringBuffer:append_1( e" Insert: " )
        l_stringBuffer:append_1( l_rtsLayer:getName_0() )
        l_stringBuffer:append_1( e" Waypoints: " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_list ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: insertWaypoint" )
    RETURN NIL

    
METHOD jm1(l_associatedAdvancedRTSGameLayer, l_pathsList) CLASS WaypointSelectedLogHelper
   LOCAL l_size, l_stringBuffer
        l_size := l_pathsList:size_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( l_associatedAdvancedRTSGameLayer:getName_0() )
        l_stringBuffer:append_1( Self:f_commonSeps:f_SPACE )
        l_stringBuffer:append_1( CommonLabels_jcls():getInstance_0():f_START )
        l_stringBuffer:appendint_1( l_size )
        l_stringBuffer:append_1( e" -> " )
        l_stringBuffer:append_1( Self:f_stringUtil:toString_1( l_pathsList ) )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"selected: setRandomGeographicMapCellHistory" )
    RETURN NIL

    
METHOD moveAwayFromBuilding_1(l_associatedAdvancedRTSGameLayer) CLASS WaypointSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" Trying to move away from building" ):toString_0(), Self, e"selected: moveAwayFromBuilding" )
    RETURN NIL

    
METHOD needToMove_2(l_associatedAdvancedRTSGameLayer, l_unitWaypointBehavior) CLASS WaypointSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( l_unitWaypointBehavior:getMovementLogicAsString_0() ):toString_0(), Self, e"needToMove" )
    RETURN NIL

    
METHOD setRandomGeographicMapCellHistory_1(l_associatedAdvancedRTSGameLayer) CLASS WaypointSelectedLogHelper
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" pathsList is null" ):toString_0(), Self, e"setRandomGeographicMapCellHistory" )
    RETURN NIL

    
METHOD jm2(l_associatedAdvancedRTSGameLayer, l_existingCurrentPathGeographicM_5b75ea4d55, l_currentPathGeographicMapCellPosition) CLASS WaypointSelectedLogHelper
        IF ( l_existingCurrentPathGeographicM_5b75ea4d55 == NIL )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" currentPathGeographicMapCellPosition: " ):append_1( Self:f_stringUtil:toString_1( l_currentPathGeographicMapCellPosition ) ):toString_0(), Self, e"setCurrentPathGeographicMapCellPosition" )
        ENDIF
    RETURN NIL

    
METHOD jm3(l_associatedAdvancedRTSGameLayer, l_existingNextUnvisitedPathGeogr_79586ec1f0, l_nextUnvisitedPathGeographicMapCellPosition) CLASS WaypointSelectedLogHelper
        IF ( ! JR_Eq( l_existingNextUnvisitedPathGeogr_79586ec1f0, l_nextUnvisitedPathGeographicMapCellPosition ) )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( l_associatedAdvancedRTSGameLayer:getName_0() ):append_1( e" nextUnvisitedPathGeographicMapCellPosition: " ):append_1( Self:f_stringUtil:toString_1( l_nextUnvisitedPathGeographicMapCellPosition ) ):toString_0(), Self, e"setNextUnvisitedPathGeographicMa_ff75b66a2a" )
        ENDIF
    RETURN NIL



