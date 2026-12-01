// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint.event
#include "hbclass.ch"

CREATE CLASS WaypointEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_WaypointEventListenerInterface_0 METHOD jm1()
   METHOD onWaypointEvent_1(l_event)
ENDCLASS

CREATE CLASS WaypointEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WaypointEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS WaypointEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS WaypointEventListenerInterface
   RETURN Self

    
METHOD onWaypointEvent_1(l_event) CLASS WaypointEventListenerInterface
   Break( JR_AbstractMethod( "onWaypointEvent" ) )
   RETURN NIL



