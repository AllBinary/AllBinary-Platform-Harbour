// Generated Code Do Not Modify
// package org.allbinary.game.tracking
#include "hbclass.ch"

CREATE CLASS TrackingEventHandler INHERIT BasicEventHandler
   METHOD initFields_TrackingEventHandler()
   METHOD jinit_TrackingEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS TrackingEventHandler_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TrackingEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackingEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackingEventHandler_jstatics
    ::f_instance := TrackingEventHandler():jinit_TrackingEventHandler_0()
   RETURN Self

METHOD initFields_TrackingEventHandler() CLASS TrackingEventHandler
   TrackingEventHandler_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS TrackingEventHandler_jstatics
        RETURN TrackingEventHandler_jcls():f_instance

    
METHOD jinit_TrackingEventHandler_0() CLASS TrackingEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_TrackingEventHandler()
   RETURN Self

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS TrackingEventHandler
   LOCAL l_trackingEventListenerInterface
        l_trackingEventListenerInterface := l_eventListenerInterface
        l_trackingEventListenerInterface:onMovement_1( l_eventObject )
    RETURN NIL



