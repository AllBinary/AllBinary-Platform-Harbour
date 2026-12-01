// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialFireGameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_SpecialFireGameInputI_9b2328e053 METHOD jm1()
   MESSAGE jinit_SpecialFireGameInputInterf_70f04b9cfe METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialFireGameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialFireGameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialFireGameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialFireGameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialFireGameInputInterfaceProcessor
   SpecialFireGameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialFireGameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialFireGameInputI_9b2328e053()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialFireGameInputInterfaceProcessor
        Self:f_specialGameInputInterface:fire_2( l_allbinaryLayerManager, l_gameKeyEvent )
    RETURN NIL



