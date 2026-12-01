// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialUpGameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_SpecialUpGameInputInt_5a86194ece METHOD jm1()
   MESSAGE jinit_SpecialUpGameInputInterfaceProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialUpGameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialUpGameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialUpGameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialUpGameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialUpGameInputInterfaceProcessor
   SpecialUpGameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialUpGameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialUpGameInputInt_5a86194ece()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialUpGameInputInterfaceProcessor
        Self:f_specialGameInputInterface:up_0()
    RETURN NIL



