// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special5GameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_Special5GameInputInte_5c3b39fde4 METHOD jm1()
   MESSAGE jinit_Special5GameInputInterfaceProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special5GameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special5GameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special5GameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special5GameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special5GameInputInterfaceProcessor
   Special5GameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS Special5GameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special5GameInputInte_5c3b39fde4()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special5GameInputInterfaceProcessor
        Self:f_specialGameInputInterface:special5_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



