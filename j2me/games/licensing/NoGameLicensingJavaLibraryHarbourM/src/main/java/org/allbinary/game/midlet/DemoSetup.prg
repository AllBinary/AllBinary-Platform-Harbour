// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoSetup INHERIT JObject
   METHOD initFields_DemoSetup()
   METHOD jinit_DemoSetup_0()
   METHOD init_1(l_gameMidlet)
ENDCLASS

CREATE CLASS DemoSetup_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoSetup_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoSetup_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoSetup_jstatics
   RETURN Self

METHOD initFields_DemoSetup() CLASS DemoSetup
   DemoSetup_jcls()
   RETURN Self

METHOD jinit_DemoSetup_0() CLASS DemoSetup
   ::JObject:jinit_JObject_0()
   ::initFields_DemoSetup()
   RETURN Self

    
METHOD init_1(l_gameMidlet) CLASS DemoSetup
    RETURN NIL



