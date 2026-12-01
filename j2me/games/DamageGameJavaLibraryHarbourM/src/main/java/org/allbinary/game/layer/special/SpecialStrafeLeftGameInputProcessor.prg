// Generated Code Do Not Modify
// package org.allbinary.game.layer.special
#include "hbclass.ch"

CREATE CLASS SpecialStrafeLeftGameInputProcessor INHERIT SpecialGameInputProcessor
   MESSAGE initFields_SpecialStrafeLeftGame_9f495dd3d8 METHOD jm1()
   MESSAGE jinit_SpecialStrafeLeftGameInputProcessor_1 METHOD jm2(l_collidableDestroyableDamageableLayer)
   METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent)
ENDCLASS

CREATE CLASS SpecialStrafeLeftGameInputProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SpecialStrafeLeftGameInputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SpecialStrafeLeftGameInputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SpecialStrafeLeftGameInputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS SpecialStrafeLeftGameInputProcessor
   SpecialStrafeLeftGameInputProcessor_jcls()
   RETURN Self

    
METHOD jm2(l_collidableDestroyableDamageableLayer) CLASS SpecialStrafeLeftGameInputProcessor
        ::SpecialGameInputProcessor:jinit_SpecialGameInputProcessor_1( l_collidableDestroyableDamageableLayer )
        ::initFields_SpecialStrafeLeftGame_9f495dd3d8()
   RETURN Self

    
METHOD processEvent_2(l_allbinaryLayerManager, l_gameKeyEvent) CLASS SpecialStrafeLeftGameInputProcessor
        Self:f_collidableDestroyableDamageableLayer:strafeLeft_0()
    RETURN NIL



