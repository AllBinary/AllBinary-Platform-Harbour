// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS TestInputExample INHERIT JObject
   VAR f_testValue INIT 0
   METHOD initFields_TestInputExample()
   METHOD jifaces()
   METHOD jinit_TestInputExample_0()
   METHOD up_0()
   METHOD down_0()
   METHOD left_0()
   METHOD right_0()
   METHOD strafeLeft_0()
   METHOD strafeRight_0()
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
ENDCLASS

CREATE CLASS TestInputExample_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TestInputExample_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TestInputExample_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TestInputExample_jstatics
   RETURN Self

METHOD initFields_TestInputExample() CLASS TestInputExample
   TestInputExample_jcls()
   RETURN Self

METHOD jifaces() CLASS TestInputExample
   RETURN " TestInputInterface " + ::JObject:jifaces()

METHOD jinit_TestInputExample_0() CLASS TestInputExample
   ::JObject:jinit_JObject_0()
   ::initFields_TestInputExample()
   RETURN Self

    
METHOD up_0() CLASS TestInputExample
    RETURN NIL

    
METHOD down_0() CLASS TestInputExample
    RETURN NIL

    
METHOD left_0() CLASS TestInputExample
        Self:f_testValue++
    RETURN NIL

    
METHOD right_0() CLASS TestInputExample
        Self:f_testValue--
    RETURN NIL

    
METHOD strafeLeft_0() CLASS TestInputExample
    RETURN NIL

    
METHOD strafeRight_0() CLASS TestInputExample
    RETURN NIL

    
METHOD paint_1(l_graphics) CLASS TestInputExample
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS TestInputExample
    RETURN NIL



