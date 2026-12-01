// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint
#include "hbclass.ch"

CREATE CLASS WaypointRunnableLogHelper INHERIT JObject
   METHOD initFields_WaypointRunnableLogHelper()
   METHOD jinit_WaypointRunnableLogHelper_0()
   METHOD start_1(l_pathFindingLayerInterface)
   METHOD end_1(l_pathFindingLayerInterface)
ENDCLASS

CREATE CLASS WaypointRunnableLogHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION WaypointRunnableLogHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointRunnableLogHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointRunnableLogHelper_jstatics
    ::f_instance := WaypointRunnableLogHelper():jinit_WaypointRunnableLogHelper_0()
   RETURN Self

METHOD initFields_WaypointRunnableLogHelper() CLASS WaypointRunnableLogHelper
   WaypointRunnableLogHelper_jcls()
   RETURN Self

METHOD jinit_WaypointRunnableLogHelper_0() CLASS WaypointRunnableLogHelper
   ::JObject:jinit_JObject_0()
   ::initFields_WaypointRunnableLogHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS WaypointRunnableLogHelper_jstatics
        RETURN WaypointRunnableLogHelper_jcls():f_instance

    
METHOD start_1(l_pathFindingLayerInterface) CLASS WaypointRunnableLogHelper
    RETURN NIL

    
METHOD end_1(l_pathFindingLayerInterface) CLASS WaypointRunnableLogHelper
    RETURN NIL



