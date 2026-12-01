// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickupProcessorInterface INHERIT JObject
   METHOD jinit_PickupProcessorInterface_0()
   METHOD process_1(l_sourceLayerInterface)
ENDCLASS

CREATE CLASS PickupProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickupProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickupProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickupProcessorInterface_jstatics
   RETURN Self

METHOD jinit_PickupProcessorInterface_0() CLASS PickupProcessorInterface
   RETURN Self

    
METHOD process_1(l_sourceLayerInterface) CLASS PickupProcessorInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL



