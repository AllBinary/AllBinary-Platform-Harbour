// Generated Code Do Not Modify
// package org.allbinary.bounds.event
#include "hbclass.ch"

CREATE CLASS BoundsChangeEventHandler INHERIT BasicEventHandler
   METHOD initFields_BoundsChangeEventHandler()
   METHOD jinit_BoundsChangeEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS BoundsChangeEventHandler_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BoundsChangeEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BoundsChangeEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BoundsChangeEventHandler_jstatics
    ::f_SINGLETON := BoundsChangeEventHandler():jinit_BoundsChangeEventHandler_0()
   RETURN Self

METHOD initFields_BoundsChangeEventHandler() CLASS BoundsChangeEventHandler
   BoundsChangeEventHandler_jcls()
   RETURN Self

    
METHOD jinit_BoundsChangeEventHandler_0() CLASS BoundsChangeEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_BoundsChangeEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS BoundsChangeEventHandler_jstatics
        RETURN BoundsChangeEventHandler_jcls():f_SINGLETON

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS BoundsChangeEventHandler
   LOCAL l_boundsChangeEventListener
        l_boundsChangeEventListener := l_eventListenerInterface
        l_boundsChangeEventListener:onBoundsChangeEvent_1( l_eventObject )
    RETURN NIL



