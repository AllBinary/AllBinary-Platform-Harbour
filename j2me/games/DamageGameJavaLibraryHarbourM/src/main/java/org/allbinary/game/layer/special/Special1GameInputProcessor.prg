// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special1GameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_Special1GameInputProcessor METHOD jm1()
   METHOD jinit_Special1GameInputProcessor_1(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special1GameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special1GameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special1GameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special1GameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special1GameInputProcessor
   Special1GameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_Special1GameInputProcessor_1(l_collidableDestroyableDamageableLayer) CLASS Special1GameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special1GameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special1GameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:special1_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



