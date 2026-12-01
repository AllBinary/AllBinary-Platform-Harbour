// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonVisitor INHERIT JObject
   METHOD initFields_TouchButtonVisitor()
   METHOD jinit_TouchButtonVisitor_0()
   METHOD process_2(l_touchButtonInput, l_string)
ENDCLASS

CREATE CLASS TouchButtonVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonVisitor_jstatics
   RETURN Self

METHOD initFields_TouchButtonVisitor() CLASS TouchButtonVisitor
   TouchButtonVisitor_jcls()
   RETURN Self

METHOD jinit_TouchButtonVisitor_0() CLASS TouchButtonVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_TouchButtonVisitor()
   RETURN Self

    
METHOD process_2(l_touchButtonInput, l_string) CLASS TouchButtonVisitor
    RETURN NIL



