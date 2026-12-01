// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping.event
#include "hbclass.ch"

CREATE CLASS InputMappingEventHandler INHERIT BasicEventHandler
   METHOD initFields_InputMappingEventHandler()
   METHOD jinit_InputMappingEventHandler_0()
   METHOD process_2(l_eventObject, l_eventListenerInterface)
ENDCLASS

CREATE CLASS InputMappingEventHandler_jstatics
   VAR f_gameKeyEventHandler
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputMappingEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputMappingEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputMappingEventHandler_jstatics
    ::f_gameKeyEventHandler := InputMappingEventHandler():jinit_InputMappingEventHandler_0()
   RETURN Self

METHOD initFields_InputMappingEventHandler() CLASS InputMappingEventHandler
   InputMappingEventHandler_jcls()
   RETURN Self

    
METHOD jinit_InputMappingEventHandler_0() CLASS InputMappingEventHandler
   ::BasicEventHandler:jinit_BasicEventHandler_0()
   ::initFields_InputMappingEventHandler()
   RETURN Self

    
METHOD getInstance_0() CLASS InputMappingEventHandler_jstatics
        RETURN InputMappingEventHandler_jcls():f_gameKeyEventHandler

    
METHOD process_2(l_eventObject, l_eventListenerInterface) CLASS InputMappingEventHandler
   LOCAL l_inputMappingEventListenerInterface
        l_inputMappingEventListenerInterface := l_eventListenerInterface
        l_inputMappingEventListenerInterface:onInputMappingEvent_1( l_eventObject )
    RETURN NIL



