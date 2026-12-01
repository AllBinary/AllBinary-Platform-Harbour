// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialUpGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialUpGameInputProcessor METHOD jm1()
   METHOD jinit_SpecialUpGameInputProcessor_1(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialUpGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialUpGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialUpGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialUpGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialUpGameInputProcessor
   SpecialUpGameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_SpecialUpGameInputProcessor_1(l_collidableDestroyableDamageableLayer) CLASS SpecialUpGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialUpGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialUpGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:up_0()
    RETURN NIL



