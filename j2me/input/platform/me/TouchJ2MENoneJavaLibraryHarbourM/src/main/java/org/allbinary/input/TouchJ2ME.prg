// Generated Code Do Not Modify
// package org.allbinary.input
#include "hbclass.ch"

CREATE CLASS TouchJ2ME INHERIT JObject
   METHOD initFields_TouchJ2ME()
   METHOD jinit_TouchJ2ME_0()
   METHOD pointerDragged_2(l_x, l_y)
   METHOD pointerPressed_2(l_x, l_y)
   METHOD pointerReleased_2(l_x, l_y)
ENDCLASS

CREATE CLASS TouchJ2ME_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchJ2ME_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchJ2ME_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchJ2ME_jstatics
   RETURN Self

METHOD initFields_TouchJ2ME() CLASS TouchJ2ME
   TouchJ2ME_jcls()
   RETURN Self

    
METHOD jinit_TouchJ2ME_0() CLASS TouchJ2ME
   ::JObject:jinit_JObject_0()
   ::initFields_TouchJ2ME()
   RETURN Self

    
METHOD pointerDragged_2(l_x, l_y) CLASS TouchJ2ME
    RETURN NIL

    
METHOD pointerPressed_2(l_x, l_y) CLASS TouchJ2ME
    RETURN NIL

    
METHOD pointerReleased_2(l_x, l_y) CLASS TouchJ2ME
    RETURN NIL



