// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickupBehaviorInterface INHERIT JObject
   METHOD jinit_PickupBehaviorInterface_0()
   METHOD doPickup_1(l_pickupProcessorInterface)
   METHOD doPickupLayer_1(l_pickupLayerInterface)
ENDCLASS

CREATE CLASS PickupBehaviorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickupBehaviorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickupBehaviorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickupBehaviorInterface_jstatics
   RETURN Self

METHOD jinit_PickupBehaviorInterface_0() CLASS PickupBehaviorInterface
   RETURN Self

    
METHOD doPickup_1(l_pickupProcessorInterface) CLASS PickupBehaviorInterface
   Break( JR_AbstractMethod( "doPickup" ) )
   RETURN NIL

    
METHOD doPickupLayer_1(l_pickupLayerInterface) CLASS PickupBehaviorInterface
   Break( JR_AbstractMethod( "doPickupLayer" ) )
   RETURN NIL



