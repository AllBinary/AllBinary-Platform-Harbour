// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS UnitGameInputProcessor INHERIT GameInputProcessor
   VAR f_unitLayer
   METHOD initFields_UnitGameInputProcessor()
   METHOD jinit_UnitGameInputProcessor_1(l_unitLayer)
ENDCLASS

CREATE CLASS UnitGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UnitGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitGameInputProcessor_jstatics
   RETURN Self

METHOD initFields_UnitGameInputProcessor() CLASS UnitGameInputProcessor
   UnitGameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_UnitGameInputProcessor_1(l_unitLayer) CLASS UnitGameInputProcessor
   ::GameInputProcessor:jinit_GameInputProcessor_0()
   ::initFields_UnitGameInputProcessor()
        Self:f_unitLayer := l_unitLayer
   RETURN Self



