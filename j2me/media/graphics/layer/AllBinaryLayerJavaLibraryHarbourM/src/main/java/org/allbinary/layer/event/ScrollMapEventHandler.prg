// Generated Code Do Not Modify
// package org.allbinary.layer.event
#include "hbclass.ch"

CREATE CLASS ScrollMapEventHandler INHERIT BasicEventHandler
   METHOD initFields_ScrollMapEventHandler()
   METHOD jinit_ScrollMapEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS ScrollMapEventHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ScrollMapEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapEventHandler_jstatics
    ::f_SINGLETON := ScrollMapEventHandler():jinit_ScrollMapEventHandler_0()
   RETURN Self

METHOD initFields_ScrollMapEventHandler() CLASS ScrollMapEventHandler
   ScrollMapEventHandler_jcls()
   RETURN Self

    
METHOD jinit_ScrollMapEventHandler_0() CLASS ScrollMapEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_ScrollMapEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS ScrollMapEventHandler_jstatics
        RETURN ScrollMapEventHandler_jcls():f_SINGLETON

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS ScrollMapEventHandler
   LOCAL l_scrollMapEventListenerInterface
        l_scrollMapEventListenerInterface := (l_eventListenerInterface)
        l_scrollMapEventListenerInterface:onMoveEvent_1( l_eventObject )
    RETURN NIL



