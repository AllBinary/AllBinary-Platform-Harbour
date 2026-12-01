// Generated Code Do Not Modify
// package org.allbinary.input.event
#include "hbclass.ch"

CREATE CLASS VirtualKeyboardEvent INHERIT AllBinaryEventObject
   METHOD initFields_VirtualKeyboardEvent()
   METHOD jinit_VirtualKeyboardEvent_1(l_anyType)
ENDCLASS

CREATE CLASS VirtualKeyboardEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION VirtualKeyboardEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := VirtualKeyboardEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS VirtualKeyboardEvent_jstatics
   RETURN Self

METHOD initFields_VirtualKeyboardEvent() CLASS VirtualKeyboardEvent
   VirtualKeyboardEvent_jcls()
   RETURN Self

    
METHOD jinit_VirtualKeyboardEvent_1(l_anyType) CLASS VirtualKeyboardEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_VirtualKeyboardEvent()
   RETURN Self



