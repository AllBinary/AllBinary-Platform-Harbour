// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable.event
#include "hbclass.ch"

CREATE CLASS DisplayChangeEvent INHERIT AllBinaryEventObject
   METHOD initFields_DisplayChangeEvent()
   METHOD jinit_DisplayChangeEvent_1(l_anyType)
ENDCLASS

CREATE CLASS DisplayChangeEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DisplayChangeEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisplayChangeEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisplayChangeEvent_jstatics
   RETURN Self

METHOD initFields_DisplayChangeEvent() CLASS DisplayChangeEvent
   DisplayChangeEvent_jcls()
   RETURN Self

    
METHOD jinit_DisplayChangeEvent_1(l_anyType) CLASS DisplayChangeEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_DisplayChangeEvent()
   RETURN Self



