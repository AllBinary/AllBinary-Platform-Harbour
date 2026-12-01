// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialLeftGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialLeftGameInputProcessor METHOD jm1()
   MESSAGE jinit_SpecialLeftGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialLeftGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialLeftGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialLeftGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialLeftGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialLeftGameInputProcessor
   SpecialLeftGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialLeftGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialLeftGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialLeftGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:left_0()
    RETURN NIL



