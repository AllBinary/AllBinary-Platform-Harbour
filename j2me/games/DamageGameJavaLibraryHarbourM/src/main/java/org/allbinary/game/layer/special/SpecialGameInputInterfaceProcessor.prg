// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialGameInputInterfaceProcessor INHERIT GameInputProcessor
   VAR f_specialGameInputInterface
   MESSAGE initFields_SpecialGameInputInter_b8ba2bdc69 METHOD jm1()
   MESSAGE jinit_SpecialGameInputInterfaceProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
ENDCLASS

CREATE CLASS SpecialGameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialGameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialGameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialGameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialGameInputInterfaceProcessor
   SpecialGameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialGameInputInterfaceProcessor
   ::GameInputProcessor:jinit_GameInputProcessor_0()
   ::initFields_SpecialGameInputInter_b8ba2bdc69()
        Self:f_specialGameInputInterface := l_collidableDestroyableDamageableLayer
   RETURN Self



