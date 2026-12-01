// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialAnalogDownGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialAnalogDownGame_11db67a0d4 METHOD jm1()
   MESSAGE jinit_SpecialAnalogDownGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue)
ENDCLASS

CREATE CLASS SpecialAnalogDownGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialAnalogDownGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialAnalogDownGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialAnalogDownGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialAnalogDownGameInputProcessor
   SpecialAnalogDownGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialAnalogDownGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialAnalogDownGame_11db67a0d4()
   RETURN Self

    
METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue) CLASS SpecialAnalogDownGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:downAnalog_1( l_yAnalogValue )
    RETURN NIL



