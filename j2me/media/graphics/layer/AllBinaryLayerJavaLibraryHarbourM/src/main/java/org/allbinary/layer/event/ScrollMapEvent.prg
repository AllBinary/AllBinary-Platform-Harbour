// Generated Code Do Not Modify
// package org.allbinary.layer.event
#include "hbclass.ch"

CREATE CLASS ScrollMapEvent INHERIT AllBinaryEventObject
   VAR f_dx INIT 0
   VAR f_dy INIT 0
   METHOD initFields_ScrollMapEvent()
   METHOD jinit_ScrollMapEvent_1(l_anyType)
   METHOD setDx_1(l_dx)
   METHOD getDx_0()
   METHOD setDy_1(l_dy)
   METHOD getDy_0()
   METHOD setDxDy_2(l_dx, l_dy)
ENDCLASS

CREATE CLASS ScrollMapEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollMapEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapEvent_jstatics
   RETURN Self

METHOD initFields_ScrollMapEvent() CLASS ScrollMapEvent
   ScrollMapEvent_jcls()
   RETURN Self

    
METHOD jinit_ScrollMapEvent_1(l_anyType) CLASS ScrollMapEvent
        ::AllBinaryEventObject:jinit_AllBinaryEventObject_1( l_anyType )
        ::initFields_ScrollMapEvent()
   RETURN Self

    
METHOD setDx_1(l_dx) CLASS ScrollMapEvent
        Self:f_dx := l_dx
    RETURN NIL

    
METHOD getDx_0() CLASS ScrollMapEvent
        RETURN Self:f_dx

    
METHOD setDy_1(l_dy) CLASS ScrollMapEvent
        Self:f_dy := l_dy
    RETURN NIL

    
METHOD getDy_0() CLASS ScrollMapEvent
        RETURN Self:f_dy

    
METHOD setDxDy_2(l_dx, l_dy) CLASS ScrollMapEvent
        Self:f_dx := l_dx
        Self:f_dy := l_dy
    RETURN NIL



