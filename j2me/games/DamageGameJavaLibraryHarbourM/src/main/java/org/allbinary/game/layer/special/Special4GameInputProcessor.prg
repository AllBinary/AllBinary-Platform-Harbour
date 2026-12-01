// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special4GameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_Special4GameInputProcessor METHOD jm1()
   METHOD jinit_Special4GameInputProcessor_1(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special4GameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special4GameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special4GameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special4GameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special4GameInputProcessor
   Special4GameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_Special4GameInputProcessor_1(l_collidableDestroyableDamageableLayer) CLASS Special4GameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special4GameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special4GameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:special4_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



