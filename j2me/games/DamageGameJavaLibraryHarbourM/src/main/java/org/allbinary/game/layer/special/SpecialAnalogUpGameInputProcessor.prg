// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialAnalogUpGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialAnalogUpGameInputProcessor METHOD jm1()
   MESSAGE jinit_SpecialAnalogUpGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue)
ENDCLASS

CREATE CLASS SpecialAnalogUpGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialAnalogUpGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialAnalogUpGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialAnalogUpGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialAnalogUpGameInputProcessor
   SpecialAnalogUpGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialAnalogUpGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialAnalogUpGameInputProcessor()
   RETURN Self

    
METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue) CLASS SpecialAnalogUpGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:upAnalog_1( l_yAnalogValue )
    RETURN NIL



