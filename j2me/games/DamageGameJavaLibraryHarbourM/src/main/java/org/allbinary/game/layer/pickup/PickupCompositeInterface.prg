// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickupCompositeInterface INHERIT JObject
   METHOD jinit_PickupCompositeInterface_0()
   METHOD getPickupBehavior_0()
   METHOD setPickupBehavior_1(l_pickupBehavior)
ENDCLASS

CREATE CLASS PickupCompositeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickupCompositeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickupCompositeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickupCompositeInterface_jstatics
   RETURN Self

METHOD jinit_PickupCompositeInterface_0() CLASS PickupCompositeInterface
   RETURN Self

    
METHOD getPickupBehavior_0() CLASS PickupCompositeInterface
   Break( JR_AbstractMethod( "getPickupBehavior" ) )
   RETURN NIL

    
METHOD setPickupBehavior_1(l_pickupBehavior) CLASS PickupCompositeInterface
   Break( JR_AbstractMethod( "setPickupBehavior" ) )
   RETURN NIL



