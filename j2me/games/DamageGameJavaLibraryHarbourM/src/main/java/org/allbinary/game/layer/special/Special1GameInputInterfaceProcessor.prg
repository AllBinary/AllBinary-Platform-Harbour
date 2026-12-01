// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special1GameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_Special1GameInputInte_1c77f5e068 METHOD jm1()
   MESSAGE jinit_Special1GameInputInterfaceProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special1GameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special1GameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special1GameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special1GameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special1GameInputInterfaceProcessor
   Special1GameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS Special1GameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special1GameInputInte_1c77f5e068()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special1GameInputInterfaceProcessor
        Self:f_specialGameInputInterface:special1_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



