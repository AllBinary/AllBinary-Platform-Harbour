// Generated Code Do Not Modify
// package org.allbinary.game.layer.building.event
#include "hbclass.ch"

CREATE CLASS BuildingEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_BuildingEventListenerInterface_0 METHOD jm1()
   METHOD onBuildingEvent_1(l_event)
ENDCLASS

CREATE CLASS BuildingEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BuildingEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS BuildingEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS BuildingEventListenerInterface
   RETURN Self

    
METHOD onBuildingEvent_1(l_event) CLASS BuildingEventListenerInterface
   Break( JR_AbstractMethod( "onBuildingEvent" ) )
   RETURN NIL



