// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialRightGameInputInterfaceProcessor INHERIT SpecialGameInputInterfaceProcessor
   MESSAGE initFields_SpecialRightGameInput_b30c1593bd METHOD jm1()
   MESSAGE jinit_SpecialRightGameInputInter_4ce4556196 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialRightGameInputInterfaceProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialRightGameInputInterfaceProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialRightGameInputInterfaceProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialRightGameInputInterfaceProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialRightGameInputInterfaceProcessor
   SpecialRightGameInputInterfaceProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialRightGameInputInterfaceProcessor
        ::SpecialGameInputInterfaceProcessor:jinit_SpecialGameInputInterfaceProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialRightGameInput_b30c1593bd()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialRightGameInputInterfaceProcessor
        Self:f_specialGameInputInterface:right_0()
    RETURN NIL



