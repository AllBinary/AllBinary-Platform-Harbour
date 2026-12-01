// Generated Code Do Not Modify
// package org.allbinary.bounds.event
#include "hbclass.ch"

CREATE CLASS BoundsChangeEvent INHERIT AllBinaryEventObject
   METHOD initFields_BoundsChangeEvent()
   METHOD jinit_BoundsChangeEvent_1(l_rectangle)
   METHOD getRectangle_0()
ENDCLASS

CREATE CLASS BoundsChangeEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BoundsChangeEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BoundsChangeEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BoundsChangeEvent_jstatics
   RETURN Self

METHOD initFields_BoundsChangeEvent() CLASS BoundsChangeEvent
   BoundsChangeEvent_jcls()
   RETURN Self

    
METHOD jinit_BoundsChangeEvent_1(l_rectangle) CLASS BoundsChangeEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_rectangle )
        ::initFields_BoundsChangeEvent()
   RETURN Self

    
METHOD getRectangle_0() CLASS BoundsChangeEvent
        RETURN ::getSource_0()



