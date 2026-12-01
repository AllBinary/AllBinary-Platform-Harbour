// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping.event
#include "hbclass.ch"

CREATE CLASS InputMappingEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_InputMappingEventListenerInterface_0 METHOD jm1()
   METHOD onInputMappingEvent_1(l_inputMappingEvent)
ENDCLASS

CREATE CLASS InputMappingEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputMappingEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputMappingEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputMappingEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS InputMappingEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS InputMappingEventListenerInterface
   RETURN Self

    
METHOD onInputMappingEvent_1(l_inputMappingEvent) CLASS InputMappingEventListenerInterface
   Break( JR_AbstractMethod( "onInputMappingEvent" ) )
   RETURN NIL



