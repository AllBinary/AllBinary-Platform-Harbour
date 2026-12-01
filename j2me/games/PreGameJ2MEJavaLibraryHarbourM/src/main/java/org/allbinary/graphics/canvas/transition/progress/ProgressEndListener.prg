// Generated Code Do Not Modify
// package org.allbinary.graphics.canvas.transition.progress
#include "hbclass.ch"

CREATE CLASS ProgressEndListener INHERIT JObject
   METHOD initFields_ProgressEndListener()
   METHOD jinit_ProgressEndListener_0()
   METHOD onEndEvent_0()
ENDCLASS

CREATE CLASS ProgressEndListener_jstatics
   VAR f_instance
   METHOD jclinit()
ENDCLASS

FUNCTION ProgressEndListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ProgressEndListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ProgressEndListener_jstatics
    ::f_instance := ProgressEndListener():jinit_ProgressEndListener_0()
   RETURN Self

METHOD initFields_ProgressEndListener() CLASS ProgressEndListener
   ProgressEndListener_jcls()
   RETURN Self

METHOD jinit_ProgressEndListener_0() CLASS ProgressEndListener
   ::JObject:jinit_JObject_0()
   ::initFields_ProgressEndListener()
   RETURN Self

    
METHOD onEndEvent_0() CLASS ProgressEndListener
    RETURN NIL



