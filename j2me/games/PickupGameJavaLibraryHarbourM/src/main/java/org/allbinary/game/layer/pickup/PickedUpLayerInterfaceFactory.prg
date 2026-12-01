// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickedUpLayerInterfaceFactory INHERIT PickedUpLayerInterfaceFactoryBase
   VAR f_pickedUpLayerType
   VAR f_iconLayer
   VAR f_animationInterface
   MESSAGE initFields_PickedUpLayerInterfaceFactory METHOD jm1()
   MESSAGE jinit_PickedUpLayerInterfaceFactory_3 METHOD jm2(l_pickeUpLayerType, l_iconLayer, l_animationInterface)
   METHOD getIconLayer_0()
   METHOD getAnimationInterface_0()
   METHOD getPickedUpLayerType_0()
ENDCLASS

CREATE CLASS PickedUpLayerInterfaceFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PickedUpLayerInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickedUpLayerInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickedUpLayerInterfaceFactory_jstatics
   RETURN Self

METHOD jm1() CLASS PickedUpLayerInterfaceFactory
   PickedUpLayerInterfaceFactory_jcls()
   RETURN Self

    
METHOD jm2(l_pickeUpLayerType, l_iconLayer, l_animationInterface) CLASS PickedUpLayerInterfaceFactory
   ::PickedUpLayerInterfaceFactoryBase:jinit_PickedUpLayerInterfaceFactoryBase_0()
   ::initFields_PickedUpLayerInterfaceFactory()
        Self:f_pickedUpLayerType := l_pickeUpLayerType
        Self:f_animationInterface := l_animationInterface
        Self:f_iconLayer := l_iconLayer
   RETURN Self

    
METHOD getIconLayer_0() CLASS PickedUpLayerInterfaceFactory
        RETURN Self:f_iconLayer

    
METHOD getAnimationInterface_0() CLASS PickedUpLayerInterfaceFactory
        RETURN Self:f_animationInterface

    
METHOD getPickedUpLayerType_0() CLASS PickedUpLayerInterfaceFactory
        RETURN Self:f_pickedUpLayerType



