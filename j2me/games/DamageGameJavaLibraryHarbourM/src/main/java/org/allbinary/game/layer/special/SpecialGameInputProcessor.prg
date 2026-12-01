// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialGameInputProcessor INHERIT GameInputProcessor
   VAR f_collidableDestroyableDamageableLayer
   METHOD initFields_SpecialGameInputProcessor()
   METHOD jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
ENDCLASS

CREATE CLASS SpecialGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialGameInputProcessor_jstatics
   RETURN Self

METHOD initFields_SpecialGameInputProcessor() CLASS SpecialGameInputProcessor
   SpecialGameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_SpecialGameInputProcessor_1(l_collidableDestroyableDamageableLayer) CLASS SpecialGameInputProcessor
   ::GameInputProcessor:jinit_GameInputProcessor_0()
   ::initFields_SpecialGameInputProcessor()
        Self:f_collidableDestroyableDamageableLayer := l_collidableDestroyableDamageableLayer
   RETURN Self



