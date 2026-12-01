// Generated Code Do Not Modify
// package org.allbinary.logic.util.event
#include "hbclass.ch"

CREATE CLASS NullEventListener INHERIT JObject
   METHOD initFields_NullEventListener()
   METHOD jifaces()
   METHOD jinit_NullEventListener_0()
   METHOD onEvent_1(l_eventObject)
ENDCLASS

CREATE CLASS NullEventListener_jstatics
   VAR f_NULL_EVENT_LISTENER
   METHOD jclinit()
ENDCLASS

FUNCTION NullEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullEventListener_jstatics
    ::f_NULL_EVENT_LISTENER := NullEventListener():jinit_NullEventListener_0()
   RETURN Self

METHOD initFields_NullEventListener() CLASS NullEventListener
   NullEventListener_jcls()
   RETURN Self

METHOD jifaces() CLASS NullEventListener
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jinit_NullEventListener_0() CLASS NullEventListener
   ::JObject:jinit_JObject_0()
   ::initFields_NullEventListener()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS NullEventListener
    RETURN NIL



