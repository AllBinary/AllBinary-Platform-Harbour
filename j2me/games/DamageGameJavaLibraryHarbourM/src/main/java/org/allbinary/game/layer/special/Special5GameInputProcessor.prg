// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special5GameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_Special5GameInputProcessor METHOD jm1()
   METHOD jinit_Special5GameInputProcessor_1(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special5GameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special5GameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special5GameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special5GameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special5GameInputProcessor
   Special5GameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_Special5GameInputProcessor_1(l_collidableDestroyableDamageableLayer) CLASS Special5GameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special5GameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special5GameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:special5_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



