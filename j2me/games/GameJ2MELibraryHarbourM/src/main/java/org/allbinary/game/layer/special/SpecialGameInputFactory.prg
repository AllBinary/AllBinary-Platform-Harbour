// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialGameInputFactory INHERIT JObject
   METHOD initFields_SpecialGameInputFactory()
   METHOD jinit_SpecialGameInputFactory_0()
ENDCLASS

CREATE CLASS SpecialGameInputFactory_jstatics
   VAR f_NO_SPECIAL_GAME_INPUT
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialGameInputFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialGameInputFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialGameInputFactory_jstatics
    ::f_NO_SPECIAL_GAME_INPUT := SpecialGameInput():jinit_SpecialGameInput_0()
   RETURN Self

METHOD initFields_SpecialGameInputFactory() CLASS SpecialGameInputFactory
   SpecialGameInputFactory_jcls()
   RETURN Self

METHOD jinit_SpecialGameInputFactory_0() CLASS SpecialGameInputFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SpecialGameInputFactory()
   RETURN Self



