// Generated Code Do Not Modify
// package org.allbinary.game.tracking
#include "hbclass.ch"

CREATE CLASS TrackingEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_TrackingEventListenerInterface_0 METHOD jm1()
   METHOD onMovement_1(l_trackingEvent)
ENDCLASS

CREATE CLASS TrackingEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TrackingEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TrackingEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TrackingEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TrackingEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS TrackingEventListenerInterface
   RETURN Self

    
METHOD onMovement_1(l_trackingEvent) CLASS TrackingEventListenerInterface
   Break( JR_AbstractMethod( "onMovement" ) )
   RETURN NIL



