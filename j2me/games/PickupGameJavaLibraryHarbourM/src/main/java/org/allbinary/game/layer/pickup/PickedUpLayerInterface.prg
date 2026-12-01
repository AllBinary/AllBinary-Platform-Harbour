// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickedUpLayerInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PickedUpLayerInterface_0()
   MESSAGE getPickedUpLayerInterfaceFactoryInterface_0 METHOD jm1()
   METHOD setPickedUp_0()
ENDCLASS

CREATE CLASS PickedUpLayerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickedUpLayerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickedUpLayerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickedUpLayerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PickedUpLayerInterface
   RETURN " LayerInterface " + ::JObject:jifaces()

METHOD jinit_PickedUpLayerInterface_0() CLASS PickedUpLayerInterface
   RETURN Self

    
METHOD jm1() CLASS PickedUpLayerInterface
   Break( JR_AbstractMethod( "getPickedUpLayerInterfaceFactoryInterface" ) )
   RETURN NIL

    
METHOD setPickedUp_0() CLASS PickedUpLayerInterface
   Break( JR_AbstractMethod( "setPickedUp" ) )
   RETURN NIL



