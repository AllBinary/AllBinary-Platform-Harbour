// Generated Code Do Not Modify
// package org.allbinary.game.terrain
#include "hbclass.ch"

CREATE CLASS TerrainEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_TerrainEventListenerInterface_0 METHOD jm1()
   METHOD onTerrainEvent_1(l_trackingEvent)
ENDCLASS

CREATE CLASS TerrainEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TerrainEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TerrainEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TerrainEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TerrainEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS TerrainEventListenerInterface
   RETURN Self

    
METHOD onTerrainEvent_1(l_trackingEvent) CLASS TerrainEventListenerInterface
   Break( JR_AbstractMethod( "onTerrainEvent" ) )
   RETURN NIL



