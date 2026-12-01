// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint.event
#include "hbclass.ch"

CREATE CLASS WaypointEventHandler INHERIT BasicEventHandler
   METHOD initFields_WaypointEventHandler()
   METHOD jinit_WaypointEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS WaypointEventHandler_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointEventHandler_jstatics
   RETURN Self

METHOD initFields_WaypointEventHandler() CLASS WaypointEventHandler
   WaypointEventHandler_jcls()
   RETURN Self

    
METHOD jinit_WaypointEventHandler_0() CLASS WaypointEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_WaypointEventHandler()
   RETURN Self

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS WaypointEventHandler
   LOCAL l_waypointEventListenerInterface
        l_waypointEventListenerInterface := (l_eventListenerInterface)
        l_waypointEventListenerInterface:onWaypointEvent_1( l_eventObject )
    RETURN NIL



