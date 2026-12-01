// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS CountedPickedUpLayerInterfaceFactory INHERIT PickedUpLayerInterfaceFactory
   VAR f_id INIT 0
   MESSAGE initFields_CountedPickedUpLayerI_ce4c9a216a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_CountedPickedUpLayerInterfaceFactory_3 METHOD jm2(l_pickeUpLayerType, l_iconLayer, l_animationInterface)
   METHOD getNextInstance_4(l_hashtable, l_x, l_y, l_z)
   METHOD getTotal_0()
   METHOD getId_0()
ENDCLASS

CREATE CLASS CountedPickedUpLayerInterfaceFactory_jstatics
   VAR f_NULL_COUNTED_PICKUP_LAYER_FACTORY
   METHOD jclinit()
ENDCLASS

FUNCTION CountedPickedUpLayerInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CountedPickedUpLayerInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CountedPickedUpLayerInterfaceFactory_jstatics
    ::f_NULL_COUNTED_PICKUP_LAYER_FACTORY := CountedPickedUpLayerInterfaceFactory():jinit_CountedPickedUpLayerInterfaceFactory_3( PickedUpLayerTypeFactory_jcls():getInstance_0():f_NONE, IconLayer_jcls():f_NULL_ICON_LAYER, NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 ) )
   RETURN Self

METHOD jm1() CLASS CountedPickedUpLayerInterfaceFactory
   CountedPickedUpLayerInterfaceFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS CountedPickedUpLayerInterfaceFactory
   RETURN " CountedPickedUpLayerInterfaceFactoryInterface " + ::PickedUpLayerInterfaceFactory:jifaces()

    
METHOD jm2(l_pickeUpLayerType, l_iconLayer, l_animationInterface) CLASS CountedPickedUpLayerInterfaceFactory
   LOCAL l_list
        ::PickedUpLayerInterfaceFactory:jinit_PickedUpLayerInterfaceFactory_3( l_pickeUpLayerType, l_iconLayer, l_animationInterface )
        ::initFields_CountedPickedUpLayerI_ce4c9a216a()
        l_list := CountedPickedUpLayerInterfaceFactoryPool_jcls():getInstance_0():getList_0()
        Self:f_id := l_list:size_0()
        l_list:add_1( Self )
   RETURN Self

    
METHOD getNextInstance_4(l_hashtable, l_x, l_y, l_z) CLASS CountedPickedUpLayerInterfaceFactory
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )

    
METHOD getTotal_0() CLASS CountedPickedUpLayerInterfaceFactory
        RETURN JR_I32( - ( 1 ) )

    
METHOD getId_0() CLASS CountedPickedUpLayerInterfaceFactory
        RETURN Self:f_id



