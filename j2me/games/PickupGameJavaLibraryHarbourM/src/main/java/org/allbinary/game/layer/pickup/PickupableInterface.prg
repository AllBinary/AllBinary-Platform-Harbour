// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickupableInterface INHERIT JObject
   METHOD jinit_PickupableInterface_0()
ENDCLASS

CREATE CLASS PickupableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickupableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickupableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickupableInterface_jstatics
   RETURN Self

METHOD jinit_PickupableInterface_0() CLASS PickupableInterface
   RETURN Self



