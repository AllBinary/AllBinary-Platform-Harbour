// Generated Code Do Not Modify
// package org.allbinary.bounds.event
#include "hbclass.ch"

CREATE CLASS BoundsChangeEventListener INHERIT JObject
   METHOD jifaces()
   METHOD jinit_BoundsChangeEventListener_0()
   METHOD onBoundsChangeEvent_1(l_boundsChangeEvent)
ENDCLASS

CREATE CLASS BoundsChangeEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BoundsChangeEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BoundsChangeEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BoundsChangeEventListener_jstatics
   RETURN Self

METHOD jifaces() CLASS BoundsChangeEventListener
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_BoundsChangeEventListener_0() CLASS BoundsChangeEventListener
   RETURN Self

    
METHOD onBoundsChangeEvent_1(l_boundsChangeEvent) CLASS BoundsChangeEventListener
   Break( JR_AbstractMethod( "onBoundsChangeEvent" ) )
   RETURN NIL



