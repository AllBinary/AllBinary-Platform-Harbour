// Generated Code Do Not Modify
// package org.allbinary.game.part.weapon
#include "hbclass.ch"

CREATE CLASS BasicWeaponPartFactoryInterface INHERIT JObject
   MESSAGE jinit_BasicWeaponPartFactoryInterface_0 METHOD jm1()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS BasicWeaponPartFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicWeaponPartFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicWeaponPartFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicWeaponPartFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS BasicWeaponPartFactoryInterface
   RETURN Self

    
METHOD getInstance_0() CLASS BasicWeaponPartFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



