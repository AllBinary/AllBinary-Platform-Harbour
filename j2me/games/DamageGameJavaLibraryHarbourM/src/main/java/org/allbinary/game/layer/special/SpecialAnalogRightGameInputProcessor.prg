// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialAnalogRightGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialAnalogRightGam_99ce554e9e METHOD jm1()
   MESSAGE jinit_SpecialAnalogRightGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_xAnalogValue)
ENDCLASS

CREATE CLASS SpecialAnalogRightGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialAnalogRightGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialAnalogRightGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialAnalogRightGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialAnalogRightGameInputProcessor
   SpecialAnalogRightGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialAnalogRightGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialAnalogRightGam_99ce554e9e()
   RETURN Self

    
METHOD processAnalog_3(l_allbinaryLayerManager, l_gameKeyEvent, l_xAnalogValue) CLASS SpecialAnalogRightGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:rightAnalog_1( l_xAnalogValue )
    RETURN NIL



