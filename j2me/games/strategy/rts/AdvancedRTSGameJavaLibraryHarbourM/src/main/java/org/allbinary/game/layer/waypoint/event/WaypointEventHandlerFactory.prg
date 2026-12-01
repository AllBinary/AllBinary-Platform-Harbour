// Generated Code Do Not Modify
// package org.allbinary.game.layer.waypoint.event
#include "hbclass.ch"

CREATE CLASS WaypointEventHandlerFactory INHERIT JObject
   MESSAGE initFields_WaypointEventHandlerFactory METHOD jm1()
   METHOD jinit_WaypointEventHandlerFactory_0()
ENDCLASS

CREATE CLASS WaypointEventHandlerFactory_jstatics
   VAR f_eventHandlerArray
   METHOD jclinit()
   METHOD getInstance_1(l_groupInterface)
   METHOD removeAll_0()
ENDCLASS

FUNCTION WaypointEventHandlerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WaypointEventHandlerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WaypointEventHandlerFactory_jstatics
    ::f_eventHandlerArray := { WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0(), WaypointEventHandler():jinit_WaypointEventHandler_0() }
   RETURN Self

METHOD jm1() CLASS WaypointEventHandlerFactory
   WaypointEventHandlerFactory_jcls()
   RETURN Self

METHOD jinit_WaypointEventHandlerFactory_0() CLASS WaypointEventHandlerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_WaypointEventHandlerFactory()
   RETURN Self

    
METHOD getInstance_1(l_groupInterface) CLASS WaypointEventHandlerFactory_jstatics
   LOCAL l_groupId
        l_groupId := l_groupInterface:getGroupId_0()
        RETURN WaypointEventHandlerFactory_jcls():f_eventHandlerArray[ l_groupId + 1 ]

    
METHOD removeAll_0() CLASS WaypointEventHandlerFactory_jstatics
   LOCAL l_index, jvforN67900
        l_index := JR_I32( Len( WaypointEventHandlerFactory_jcls():f_eventHandlerArray ) - 1 )
        jvforN67900 := .T.
        DO WHILE IIF( jvforN67900, ( jvforN67900 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            WaypointEventHandlerFactory_jcls():f_eventHandlerArray[ l_index + 1 ]:removeAllListeners_0()
        ENDDO
    RETURN NIL



