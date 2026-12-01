// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialFireGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialFireGameInputProcessor METHOD jm1()
   MESSAGE jinit_SpecialFireGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialFireGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialFireGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialFireGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialFireGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialFireGameInputProcessor
   SpecialFireGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialFireGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialFireGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialFireGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:fire_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



