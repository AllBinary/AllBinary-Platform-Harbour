// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special3GameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_Special3GameInputInte_bc5997ef26 METHOD jm1()
   MESSAGE jinit_Special3GameInputInterfaceProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special3GameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special3GameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special3GameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special3GameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special3GameInputInterfaceProcessor
   Special3GameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS Special3GameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special3GameInputInte_bc5997ef26()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special3GameInputInterfaceProcessor
        Self:f_specialGameInputInterface:special3_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



