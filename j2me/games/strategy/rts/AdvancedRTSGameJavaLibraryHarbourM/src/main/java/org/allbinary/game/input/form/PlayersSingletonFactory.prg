// Generated Code Do Not Modify
// package org.allbinary.game.input.form
#include "hbclass.ch"

CREATE CLASS PlayersSingletonFactory INHERIT JObject
   METHOD initFields_PlayersSingletonFactory()
   METHOD jinit_PlayersSingletonFactory_0()
ENDCLASS

CREATE CLASS PlayersSingletonFactory_jstatics
   VAR f_total INIT 0
   METHOD jclinit()
ENDCLASS

FUNCTION PlayersSingletonFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlayersSingletonFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlayersSingletonFactory_jstatics
   RETURN Self

METHOD initFields_PlayersSingletonFactory() CLASS PlayersSingletonFactory
   PlayersSingletonFactory_jcls()
   RETURN Self

METHOD jinit_PlayersSingletonFactory_0() CLASS PlayersSingletonFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PlayersSingletonFactory()
   RETURN Self



