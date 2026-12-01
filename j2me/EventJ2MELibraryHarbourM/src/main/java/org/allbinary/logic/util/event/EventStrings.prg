// Generated Code Do Not Modify
// package org.allbinary.logic.util.event
#include "hbclass.ch"

CREATE CLASS EventStrings INHERIT JObject
   VAR f_PERFORMANCE_MESSAGE
   VAR f_TOTAL_LISTENERS
   VAR f_LISTENER_LABEL
   VAR f_FIRE_EVENT
   METHOD initFields_EventStrings()
   METHOD jinit_EventStrings_0()
ENDCLASS

CREATE CLASS EventStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION EventStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EventStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EventStrings_jstatics
    ::f_instance := EventStrings():jinit_EventStrings_0()
   RETURN Self

METHOD initFields_EventStrings() CLASS EventStrings
   EventStrings_jcls()
    ::f_PERFORMANCE_MESSAGE := e"Use Custom onEvent Methods for needed optimization"
    ::f_TOTAL_LISTENERS := e"Total Listeners: "
    ::f_LISTENER_LABEL := e" Listener: "
    ::f_FIRE_EVENT := e"fireEvent"
   RETURN Self

METHOD jinit_EventStrings_0() CLASS EventStrings
   ::JObject:jinit_JObject_0()
   ::initFields_EventStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS EventStrings_jstatics
        RETURN EventStrings_jcls():f_instance



