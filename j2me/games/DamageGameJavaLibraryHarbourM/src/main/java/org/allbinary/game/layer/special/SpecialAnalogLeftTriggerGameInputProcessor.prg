// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialAnalogLeftTriggerGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialAnalogLeftTrig_867fe5eaf3 METHOD jm1()
   MESSAGE jinit_SpecialAnalogLeftTriggerGa_bf30bafb1e METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue)
ENDCLASS

CREATE CLASS SpecialAnalogLeftTriggerGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialAnalogLeftTriggerGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialAnalogLeftTriggerGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialAnalogLeftTriggerGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialAnalogLeftTriggerGameInputProcessor
   SpecialAnalogLeftTriggerGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialAnalogLeftTriggerGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialAnalogLeftTrig_867fe5eaf3()
   RETURN Self

    
METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue) CLASS SpecialAnalogLeftTriggerGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:leftTrigger_3( l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue )
    RETURN NIL



