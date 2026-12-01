// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special3GameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_Special3GameInputProcessor METHOD jm1()
   METHOD jinit_Special3GameInputProcessor_1(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special3GameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special3GameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special3GameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special3GameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special3GameInputProcessor
   Special3GameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_Special3GameInputProcessor_1(l_collidableDestroyableDamageableLayer) CLASS Special3GameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special3GameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special3GameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:special3_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



