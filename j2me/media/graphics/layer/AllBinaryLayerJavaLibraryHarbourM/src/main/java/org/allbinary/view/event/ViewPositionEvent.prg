// Generated Code Do Not Modify
// package org.allbinary.view.event
#include "hbclass.ch"

CREATE CLASS ViewPositionEvent INHERIT AllBinaryEventObject
   METHOD initFields_ViewPositionEvent()
   METHOD jinit_ViewPositionEvent_1(l_anyType)
ENDCLASS

CREATE CLASS ViewPositionEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewPositionEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewPositionEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewPositionEvent_jstatics
   RETURN Self

METHOD initFields_ViewPositionEvent() CLASS ViewPositionEvent
   ViewPositionEvent_jcls()
   RETURN Self

    
METHOD jinit_ViewPositionEvent_1(l_anyType) CLASS ViewPositionEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_ViewPositionEvent()
   RETURN Self



