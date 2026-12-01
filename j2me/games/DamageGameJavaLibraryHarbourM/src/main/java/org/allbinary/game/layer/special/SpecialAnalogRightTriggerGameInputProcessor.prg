// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialAnalogRightTriggerGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialAnalogRightTri_c4dc4e55ae METHOD jm1()
   MESSAGE jinit_SpecialAnalogRightTriggerG_4843ea5fc7 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue)
ENDCLASS

CREATE CLASS SpecialAnalogRightTriggerGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialAnalogRightTriggerGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialAnalogRightTriggerGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialAnalogRightTriggerGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialAnalogRightTriggerGameInputProcessor
   SpecialAnalogRightTriggerGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialAnalogRightTriggerGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialAnalogRightTri_c4dc4e55ae()
   RETURN Self

    
METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue) CLASS SpecialAnalogRightTriggerGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:rightTrigger_3( l_allbinaryLayerManager, l_gameKeyEvent, l_yAnalogValue )
    RETURN NIL



