// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialRightGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialRightGameInputProcessor METHOD jm1()
   MESSAGE jinit_SpecialRightGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialRightGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialRightGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialRightGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialRightGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialRightGameInputProcessor
   SpecialRightGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialRightGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialRightGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialRightGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:right_0()
    RETURN NIL



