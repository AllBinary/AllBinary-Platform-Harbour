// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickedUpLayerInterfaceFactoryInterface INHERIT JObject
   MESSAGE jinit_PickedUpLayerInterfaceFact_efc0d29d0d METHOD jm1()
   METHOD getPickedUpLayerType_0()
   METHOD getIconLayer_0()
   METHOD getAnimationInterface_0()
ENDCLASS

CREATE CLASS PickedUpLayerInterfaceFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickedUpLayerInterfaceFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickedUpLayerInterfaceFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickedUpLayerInterfaceFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS PickedUpLayerInterfaceFactoryInterface
   RETURN Self

    
METHOD getPickedUpLayerType_0() CLASS PickedUpLayerInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getPickedUpLayerType" ) )
   RETURN NIL

    
METHOD getIconLayer_0() CLASS PickedUpLayerInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getIconLayer" ) )
   RETURN NIL

    
METHOD getAnimationInterface_0() CLASS PickedUpLayerInterfaceFactoryInterface
   Break( JR_AbstractMethod( "getAnimationInterface" ) )
   RETURN NIL



