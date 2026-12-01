// Generated Code Do Not Modify
// package org.allbinary.game.input.mapping.event
#include "hbclass.ch"

CREATE CLASS InputMappingEvent INHERIT AllBinaryEventObject
   VAR f_inputToGameKeyMapping
   METHOD initFields_InputMappingEvent()
   METHOD jinit_InputMappingEvent_1(l_anyType)
   METHOD setInputToGameKeyMapping_1(l_inputToGameKeyMapping)
   METHOD getInputToGameKeyMapping_0()
ENDCLASS

CREATE CLASS InputMappingEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputMappingEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputMappingEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputMappingEvent_jstatics
   RETURN Self

METHOD initFields_InputMappingEvent() CLASS InputMappingEvent
   InputMappingEvent_jcls()
    ::f_inputToGameKeyMapping := InputToGameKeyMapping_jcls():getNullInstance_0()
   RETURN Self

    
METHOD jinit_InputMappingEvent_1(l_anyType) CLASS InputMappingEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_InputMappingEvent()
   RETURN Self

    
METHOD setInputToGameKeyMapping_1(l_inputToGameKeyMapping) CLASS InputMappingEvent
        Self:f_inputToGameKeyMapping := l_inputToGameKeyMapping
    RETURN NIL

    
METHOD getInputToGameKeyMapping_0() CLASS InputMappingEvent
        RETURN Self:f_inputToGameKeyMapping



