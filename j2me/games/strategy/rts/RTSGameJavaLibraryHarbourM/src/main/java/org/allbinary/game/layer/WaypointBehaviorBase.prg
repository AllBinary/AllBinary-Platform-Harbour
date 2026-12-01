// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS WaypointBehaviorBase INHERIT JObject
   VAR f_ownedWaypointList
   VAR f_waypointOverridesAttacking INIT .F.
   VAR f_waypoint
   VAR f_steeringVisitorList
   METHOD initFields_WaypointBehaviorBase()
   METHOD jifaces()
   METHOD jinit_WaypointBehaviorBase_0()
   METHOD getName_0()
   METHOD isRunning_0()
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD getOwnedWaypointList_0()
   METHOD getWaypoint_0()
   METHOD setWaypoint_1(l_waypoint)
   METHOD getSteeringVisitorList_0()
   METHOD getMovementLogicAsString_0()
   METHOD isWaypointListEmptyOrOnlyTargets_0()
   METHOD isInSensorRange_2(l_layerInterface, l_targetDistance)
   METHOD getCurrentTargetLayerInterface_0()
   METHOD getCurrentTargetingStateString_0()
   METHOD isTrackingWaypoint_0()
   METHOD getCurrentPathGeographicMapCellPosition_0()
   METHOD getCurrentGeographicMapCellHistory_0()
   METHOD isWaypointOverridesAttacking_0()
   MESSAGE getNextUnvisitedPathGeographicMa_af600ac84f METHOD jm1()
   METHOD needToMove_0()
   METHOD setWaypointPathsList_1(l_waypointPathsList)
   METHOD getWaypointPathsList_0()
   METHOD setTarget_1(l_layerInterface)
   METHOD setTargetWithDistance_2(l_layerInterface, l_anotherTargetDistance)
   METHOD clearTarget_0()
   METHOD updatePathOnTargetMove_1(l_reason)
ENDCLASS

CREATE CLASS WaypointBehaviorBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointBehaviorBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointBehaviorBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointBehaviorBase_jstatics
   RETURN Self

METHOD initFields_WaypointBehaviorBase() CLASS WaypointBehaviorBase
   WaypointBehaviorBase_jcls()
    ::f_waypointOverridesAttacking := .T.
    ::f_waypoint := WaypointBase_jcls():f_NULL_WAYPOINT_BASE
    ::f_steeringVisitorList := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

METHOD jifaces() CLASS WaypointBehaviorBase
   RETURN " TickableInterface " + ::JObject:jifaces()

    
METHOD jinit_WaypointBehaviorBase_0() CLASS WaypointBehaviorBase
   ::JObject:jinit_JObject_0()
   ::initFields_WaypointBehaviorBase()
        Self:f_ownedWaypointList := BasicArrayListS():jinit_BasicArrayListS_1( 1 )
   RETURN Self

    
METHOD getName_0() CLASS WaypointBehaviorBase
        RETURN JR_GetClass( Self ):getName_0()

    
METHOD isRunning_0() CLASS WaypointBehaviorBase
        RETURN .F.

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS WaypointBehaviorBase
    RETURN NIL

    
METHOD getOwnedWaypointList_0() CLASS WaypointBehaviorBase
        RETURN Self:f_ownedWaypointList

    
METHOD getWaypoint_0() CLASS WaypointBehaviorBase
        RETURN Self:f_waypoint

    
METHOD setWaypoint_1(l_waypoint) CLASS WaypointBehaviorBase
        Self:f_waypoint := l_waypoint
    RETURN NIL

    
METHOD getSteeringVisitorList_0() CLASS WaypointBehaviorBase
        RETURN Self:f_steeringVisitorList

    
METHOD getMovementLogicAsString_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isWaypointListEmptyOrOnlyTargets_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isInSensorRange_2(l_layerInterface, l_targetDistance) CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getCurrentTargetLayerInterface_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getCurrentTargetingStateString_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isTrackingWaypoint_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getCurrentPathGeographicMapCellPosition_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getCurrentGeographicMapCellHistory_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD isWaypointOverridesAttacking_0() CLASS WaypointBehaviorBase
        RETURN Self:f_waypointOverridesAttacking

    
METHOD jm1() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD needToMove_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setWaypointPathsList_1(l_waypointPathsList) CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getWaypointPathsList_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setTarget_1(l_layerInterface) CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD setTargetWithDistance_2(l_layerInterface, l_anotherTargetDistance) CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD clearTarget_0() CLASS WaypointBehaviorBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD updatePathOnTargetMove_1(l_reason) CLASS WaypointBehaviorBase
    RETURN NIL



