// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special4GameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_Special4GameInputInte_0c4a68f685 METHOD jm1()
   MESSAGE jinit_Special4GameInputInterfaceProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special4GameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special4GameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special4GameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special4GameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special4GameInputInterfaceProcessor
   Special4GameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS Special4GameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special4GameInputInte_0c4a68f685()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special4GameInputInterfaceProcessor
        Self:f_specialGameInputInterface:special4_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



