// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS PickedUpLayerInterfaceFactoryBase INHERIT JObject
   MESSAGE initFields_PickedUpLayerInterfaceFactoryBase METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_PickedUpLayerInterfaceFactoryBase_0 METHOD jm2()
   METHOD getIconLayer_0()
   METHOD getAnimationInterface_0()
   METHOD getPickedUpLayerType_0()
ENDCLASS

CREATE CLASS PickedUpLayerInterfaceFactoryBase_jstatics
   VAR f_NULL_PICKED_UP_LAYER_FACTORY_BASE
   METHOD jclinit()
ENDCLASS

FUNCTION PickedUpLayerInterfaceFactoryBase_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PickedUpLayerInterfaceFactoryBase_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PickedUpLayerInterfaceFactoryBase_jstatics
    ::f_NULL_PICKED_UP_LAYER_FACTORY_BASE := PickedUpLayerInterfaceFactoryBase():jinit_PickedUpLayerInterfaceFactoryBase_0()
   RETURN Self

METHOD jm1() CLASS PickedUpLayerInterfaceFactoryBase
   PickedUpLayerInterfaceFactoryBase_jcls()
   RETURN Self

METHOD jifaces() CLASS PickedUpLayerInterfaceFactoryBase
   RETURN " PickedUpLayerInterfaceFactoryInterface " + ::JObject:jifaces()

METHOD jm2() CLASS PickedUpLayerInterfaceFactoryBase
   ::JObject:jinit_JObject_0()
   ::initFields_PickedUpLayerInterfaceFactoryBase()
   RETURN Self

    
METHOD getIconLayer_0() CLASS PickedUpLayerInterfaceFactoryBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getAnimationInterface_0() CLASS PickedUpLayerInterfaceFactoryBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )

    
METHOD getPickedUpLayerType_0() CLASS PickedUpLayerInterfaceFactoryBase
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



