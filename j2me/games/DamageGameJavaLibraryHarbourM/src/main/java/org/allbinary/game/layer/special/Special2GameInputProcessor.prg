// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special2GameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_Special2GameInputProcessor METHOD jm1()
   METHOD jinit_Special2GameInputProcessor_1(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special2GameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special2GameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special2GameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special2GameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special2GameInputProcessor
   Special2GameInputProcessor_jcls()
   RETURN Self

    
METHOD jinit_Special2GameInputProcessor_1(l_collidableDestroyableDamageableLayer) CLASS Special2GameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special2GameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special2GameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:special2_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



