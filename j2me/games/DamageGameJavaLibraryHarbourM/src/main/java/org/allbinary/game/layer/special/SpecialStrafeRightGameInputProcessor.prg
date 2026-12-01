// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialStrafeRightGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialStrafeRightGam_0c772f439f METHOD jm1()
   MESSAGE jinit_SpecialStrafeRightGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialStrafeRightGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialStrafeRightGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialStrafeRightGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialStrafeRightGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialStrafeRightGameInputProcessor
   SpecialStrafeRightGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialStrafeRightGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialStrafeRightGam_0c772f439f()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialStrafeRightGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:strafeRight_0()
    RETURN NIL



