// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialStrafeLeftGameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_SpecialStrafeLeftGame_14b33f16d3 METHOD jm1()
   MESSAGE jinit_SpecialStrafeLeftGameInput_93d95044be METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialStrafeLeftGameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialStrafeLeftGameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialStrafeLeftGameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialStrafeLeftGameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialStrafeLeftGameInputInterfaceProcessor
   SpecialStrafeLeftGameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialStrafeLeftGameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialStrafeLeftGame_14b33f16d3()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialStrafeLeftGameInputInterfaceProcessor
        Self:f_specialGameInputInterface:strafeLeft_0()
    RETURN NIL



