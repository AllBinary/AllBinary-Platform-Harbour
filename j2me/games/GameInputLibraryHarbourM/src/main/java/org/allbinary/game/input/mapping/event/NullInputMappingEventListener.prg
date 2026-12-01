// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping.event
#include "hbclass.ch"

CREATE CLASS NullInputMappingEventListener INHERIT JObject
   MESSAGE initFields_NullInputMappingEventListener METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_NullInputMappingEventListener_0 METHOD jm2()
   METHOD onInputMappingEvent_1(l_inputMappingEvent)
   METHOD onEvent_1(l_eventObject)
ENDCLASS

CREATE CLASS NullInputMappingEventListener_jstatics
   VAR f_NULL_INPUT_MAPPING_EVENT_LISTENER
   METHOD jclinit()
ENDCLASS

FUNCTION NullInputMappingEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NullInputMappingEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NullInputMappingEventListener_jstatics
    ::f_NULL_INPUT_MAPPING_EVENT_LISTENER := NullInputMappingEventListener():jinit_NullInputMappingEventListener_0()
   RETURN Self

METHOD jm1() CLASS NullInputMappingEventListener
   NullInputMappingEventListener_jcls()
   RETURN Self

METHOD jifaces() CLASS NullInputMappingEventListener
   RETURN " InputMappingEventListenerInterface " + ::JObject:jifaces()

METHOD jm2() CLASS NullInputMappingEventListener
   ::JObject:jinit_JObject_0()
   ::initFields_NullInputMappingEventListener()
   RETURN Self

    
METHOD onInputMappingEvent_1(l_inputMappingEvent) CLASS NullInputMappingEventListener
    RETURN NIL

    
METHOD onEvent_1(l_eventObject) CLASS NullInputMappingEventListener
    RETURN NIL



