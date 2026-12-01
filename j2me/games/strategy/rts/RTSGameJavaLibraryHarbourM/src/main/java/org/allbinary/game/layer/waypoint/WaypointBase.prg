// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointBase INHERIT JObject
   VAR f_connectedWaypointList
   VAR f_sound
   VAR f_allBinaryGameLayerManagerP
   METHOD initFields_WaypointBase()
   METHOD jifaces()
   METHOD jinit_WaypointBase_1(l_sound)
   METHOD getSound_0()
   METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager)
   METHOD getConnectedWaypointList_0()
   METHOD onEvent_1(l_eventObject)
   METHOD getPathFindingInfo_1(l_geographicMapCellPosition)
   METHOD getPathsList_3(l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState)
   METHOD getPathsListRunnable_1(l_geographicMapCellPosition)
   METHOD getPathsListFromCacheOnly_1(l_geographicMapCellPosition)
   METHOD visit_1(l_unitLayer)
   METHOD reset_0()
   METHOD getType_0()
ENDCLASS

CREATE CLASS WaypointBase_jstatics
   VAR f_NULL_WAYPOINT_BASE
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointBase_jstatics
    ::f_NULL_WAYPOINT_BASE := WaypointBase():jinit_WaypointBase_1( NoSound_jcls():getInstance_0() )
   RETURN Self

METHOD initFields_WaypointBase() CLASS WaypointBase
   WaypointBase_jcls()
    ::f_connectedWaypointList := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_allBinaryGameLayerManagerP := AllBinaryGameLayerManager_jcls():getNullInstance_0()
   RETURN Self

METHOD jifaces() CLASS WaypointBase
   RETURN " EventListenerInterface " + ::JObject:jifaces()

    
METHOD jinit_WaypointBase_1(l_sound) CLASS WaypointBase
   ::JObject:jinit_JObject_0()
   ::initFields_WaypointBase()
        Self:f_sound := l_sound
   RETURN Self

    
METHOD getSound_0() CLASS WaypointBase
        RETURN Self:f_sound

    
METHOD setAllBinaryGameLayerManager_1(l_allBinaryGameLayerManager) CLASS WaypointBase
        Self:f_allBinaryGameLayerManagerP := l_allBinaryGameLayerManager
    RETURN NIL

    
METHOD getConnectedWaypointList_0() CLASS WaypointBase
        RETURN Self:f_connectedWaypointList

    
METHOD onEvent_1(l_eventObject) CLASS WaypointBase
        ForcedLogUtil_jcls():log_2( EventStrings_jcls():getInstance_0():f_PERFORMANCE_MESSAGE, Self )
    RETURN NIL

    
METHOD getPathFindingInfo_1(l_geographicMapCellPosition) CLASS WaypointBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getPathsList_3(l_geographicMapCellPosition, l_pathFindingInfo, l_multipassState) CLASS WaypointBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getPathsListRunnable_1(l_geographicMapCellPosition) CLASS WaypointBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getPathsListFromCacheOnly_1(l_geographicMapCellPosition) CLASS WaypointBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD visit_1(l_unitLayer) CLASS WaypointBase
    RETURN NIL

    
METHOD reset_0() CLASS WaypointBase
    RETURN NIL

    
METHOD getType_0() CLASS WaypointBase
        RETURN 0



