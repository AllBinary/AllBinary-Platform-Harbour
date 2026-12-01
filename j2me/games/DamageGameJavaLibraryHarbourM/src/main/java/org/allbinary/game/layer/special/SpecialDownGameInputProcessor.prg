// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialDownGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialDownGameInputProcessor METHOD jm1()
   MESSAGE jinit_SpecialDownGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialDownGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialDownGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialDownGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialDownGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialDownGameInputProcessor
   SpecialDownGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialDownGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialDownGameInputProcessor()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialDownGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:down_0()
    RETURN NIL



