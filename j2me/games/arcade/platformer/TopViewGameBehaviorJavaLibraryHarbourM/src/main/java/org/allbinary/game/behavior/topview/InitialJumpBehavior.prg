// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview
#include "hbclass.ch"

CREATE CLASS InitialJumpBehavior INHERIT JObject
   METHOD initFields_InitialJumpBehavior()
   METHOD jinit_InitialJumpBehavior_0()
   METHOD process_0()
ENDCLASS

CREATE CLASS InitialJumpBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitialJumpBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitialJumpBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitialJumpBehavior_jstatics
   RETURN Self

METHOD initFields_InitialJumpBehavior() CLASS InitialJumpBehavior
   InitialJumpBehavior_jcls()
   RETURN Self

METHOD jinit_InitialJumpBehavior_0() CLASS InitialJumpBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_InitialJumpBehavior()
   RETURN Self

    
METHOD process_0() CLASS InitialJumpBehavior
    RETURN NIL



