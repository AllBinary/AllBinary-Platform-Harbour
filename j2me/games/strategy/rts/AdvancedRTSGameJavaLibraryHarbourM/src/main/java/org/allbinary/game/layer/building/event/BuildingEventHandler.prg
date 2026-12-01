// Generated Code Do Not Modify
// package org.allbinary.game.layer.building.event
#include "hbclass.ch"

CREATE CLASS BuildingEventHandler INHERIT BasicEventHandler
   METHOD initFields_BuildingEventHandler()
   METHOD jinit_BuildingEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS BuildingEventHandler_jstatics
   VAR f_eventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BuildingEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BuildingEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BuildingEventHandler_jstatics
    ::f_eventHandler := BuildingEventHandler():jinit_BuildingEventHandler_0()
   RETURN Self

METHOD initFields_BuildingEventHandler() CLASS BuildingEventHandler
   BuildingEventHandler_jcls()
   RETURN Self

    
METHOD jinit_BuildingEventHandler_0() CLASS BuildingEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_BuildingEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS BuildingEventHandler_jstatics
        RETURN BuildingEventHandler_jcls():f_eventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS BuildingEventHandler
   LOCAL l_buildingEventListenerInterface
        l_buildingEventListenerInterface := (l_eventListenerInterface)
        l_buildingEventListenerInterface:onBuildingEvent_1( l_eventObject )
    RETURN NIL



