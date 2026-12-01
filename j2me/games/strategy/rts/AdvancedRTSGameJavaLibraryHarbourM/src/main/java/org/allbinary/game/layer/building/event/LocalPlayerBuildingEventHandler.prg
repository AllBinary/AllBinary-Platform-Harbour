// Generated Code Do Not Modify
// package org.allbinary.game.layer.building.event
#include "hbclass.ch"

CREATE CLASS LocalPlayerBuildingEventHandler INHERIT BasicEventHandler
   MESSAGE initFields_LocalPlayerBuildingEventHandler METHOD jm1()
   MESSAGE jinit_LocalPlayerBuildingEventHandler_0 METHOD jm2()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS LocalPlayerBuildingEventHandler_jstatics
   VAR f_eventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LocalPlayerBuildingEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LocalPlayerBuildingEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LocalPlayerBuildingEventHandler_jstatics
    ::f_eventHandler := LocalPlayerBuildingEventHandler():jinit_LocalPlayerBuildingEventHandler_0()
   RETURN Self

METHOD jm1() CLASS LocalPlayerBuildingEventHandler
   LocalPlayerBuildingEventHandler_jcls()
   RETURN Self

    
METHOD jm2() CLASS LocalPlayerBuildingEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_LocalPlayerBuildingEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS LocalPlayerBuildingEventHandler_jstatics
        RETURN LocalPlayerBuildingEventHandler_jcls():f_eventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS LocalPlayerBuildingEventHandler
   LOCAL l_buildingEventListenerInterface
        l_buildingEventListenerInterface := (l_eventListenerInterface)
        l_buildingEventListenerInterface:onBuildingEvent_1( l_eventObject )
    RETURN NIL



