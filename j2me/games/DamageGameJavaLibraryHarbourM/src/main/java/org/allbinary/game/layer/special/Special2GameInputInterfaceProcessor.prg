// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS Special2GameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_Special2GameInputInte_6c68c6e7c7 METHOD jm1()
   MESSAGE jinit_Special2GameInputInterfaceProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS Special2GameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Special2GameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Special2GameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Special2GameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS Special2GameInputInterfaceProcessor
   Special2GameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS Special2GameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_Special2GameInputInte_6c68c6e7c7()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS Special2GameInputInterfaceProcessor
        Self:f_specialGameInputInterface:special2_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



