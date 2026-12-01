// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialAnalogLeftGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialAnalogLeftGame_4901daecf9 METHOD jm1()
   MESSAGE jinit_SpecialAnalogLeftGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_xAnalogValue)
ENDCLASS

CREATE CLASS SpecialAnalogLeftGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialAnalogLeftGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialAnalogLeftGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialAnalogLeftGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialAnalogLeftGameInputProcessor
   SpecialAnalogLeftGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialAnalogLeftGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialAnalogLeftGame_4901daecf9()
   RETURN Self

    
METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_xAnalogValue) CLASS SpecialAnalogLeftGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:leftAnalog_1( l_xAnalogValue )
    RETURN NIL



