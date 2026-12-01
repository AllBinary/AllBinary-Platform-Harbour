// Generated Code Do Not Modify
// package org.allbinary.game.midlet
#include "hbclass.ch"

CREATE CLASS DemoGameMidletState INHERIT JObject
   METHOD initFields_DemoGameMidletState()
   METHOD jinit_DemoGameMidletState_0()
ENDCLASS

CREATE CLASS DemoGameMidletState_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DemoGameMidletState_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DemoGameMidletState_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DemoGameMidletState_jstatics
   RETURN Self

METHOD initFields_DemoGameMidletState() CLASS DemoGameMidletState
   DemoGameMidletState_jcls()
   RETURN Self

    
METHOD jinit_DemoGameMidletState_0() CLASS DemoGameMidletState
   ::JObject:jinit_JObject_0()
   ::initFields_DemoGameMidletState()
   RETURN Self



