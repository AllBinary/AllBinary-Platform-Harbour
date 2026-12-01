// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS WaypointPathRunnableBase INHERIT JObject
   VAR f_layerDistanceUtil
   VAR f_pathFindingLayer
   VAR f_targetPathFindingLayer
   VAR f_priorityP INIT 0
   VAR f_runningP INIT .F.
   METHOD initFields_WaypointPathRunnableBase()
   METHOD jifaces()
   METHOD jinit_WaypointPathRunnableBase_0()
   METHOD isRunning_0()
   METHOD setRunning_1(l_isRunning)
   METHOD setThread_1(l_thread)
   METHOD setTargetLayer_1(l_waypointLayer)
   METHOD setPriority_0()
   METHOD getTargetLayer_0()
   METHOD setUnitLayer_1(l_unitLayer)
   METHOD getPriority_0()
   METHOD isDone_0()
   METHOD run_0()
   METHOD reset_0()
ENDCLASS

CREATE CLASS WaypointPathRunnableBase_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointPathRunnableBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointPathRunnableBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointPathRunnableBase_jstatics
   RETURN Self

METHOD initFields_WaypointPathRunnableBase() CLASS WaypointPathRunnableBase
   WaypointPathRunnableBase_jcls()
    ::f_layerDistanceUtil := LayerDistanceUtil_jcls():getInstance_0()
    ::f_pathFindingLayer := NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER
    ::f_targetPathFindingLayer := NullPathFindingLayer_jcls():f_NULL_PATH_FINDING_LAYER
    ::f_priorityP := Integer_jcls():f_MAX_VALUE
   RETURN Self

METHOD jifaces() CLASS WaypointPathRunnableBase
   RETURN " RunnableInterface PriorityRunnable " + ::JObject:jifaces()

METHOD jinit_WaypointPathRunnableBase_0() CLASS WaypointPathRunnableBase
   ::JObject:jinit_JObject_0()
   ::initFields_WaypointPathRunnableBase()
   RETURN Self

    
METHOD isRunning_0() CLASS WaypointPathRunnableBase
        RETURN Self:f_runningP

    
METHOD setRunning_1(l_isRunning) CLASS WaypointPathRunnableBase
        Self:f_runningP := l_isRunning
    RETURN NIL

    
METHOD setThread_1(l_thread) CLASS WaypointPathRunnableBase
    RETURN NIL

    
METHOD setTargetLayer_1(l_waypointLayer) CLASS WaypointPathRunnableBase
        Self:f_targetPathFindingLayer := l_waypointLayer
        ::setPriority_0()
    RETURN NIL

    
METHOD setPriority_0() CLASS WaypointPathRunnableBase
   LOCAL l_pathFindingLayer, l_targetLayer, l_distance, l_distanceCategory
        l_pathFindingLayer := Self:f_pathFindingLayer
        l_targetLayer := Self:f_targetPathFindingLayer
        IF ( l_targetLayer != NIL )
            l_distance := Self:f_layerDistanceUtil:getDistance_2( l_targetLayer, l_pathFindingLayer )
            l_distanceCategory := JR_IDiv( l_distance, 70 )
            Self:f_priorityP := l_distanceCategory
        ENDIF
    RETURN NIL

    
METHOD getTargetLayer_0() CLASS WaypointPathRunnableBase
        RETURN Self:f_targetPathFindingLayer

    
METHOD setUnitLayer_1(l_unitLayer) CLASS WaypointPathRunnableBase
        Self:f_pathFindingLayer := l_unitLayer
    RETURN NIL

    
METHOD getPriority_0() CLASS WaypointPathRunnableBase
        RETURN Self:f_priorityP

    
METHOD isDone_0() CLASS WaypointPathRunnableBase
        RETURN .T.

    
METHOD run_0() CLASS WaypointPathRunnableBase
    RETURN NIL

    
METHOD reset_0() CLASS WaypointPathRunnableBase
    RETURN NIL



