// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup
#include "hbclass.ch"

CREATE CLASS FallingPickupLayer INHERIT PickupLayer
   METHOD initFields_FallingPickupLayer()
   METHOD jifaces()
   METHOD jinit_FallingPickupLayer_1(l_remoteInfo)
   METHOD processTick_1(l_allBinaryLayerManager)
   METHOD implmentsTickableInterface_0()
ENDCLASS

CREATE CLASS FallingPickupLayer_jstatics
   VAR f_NAME INIT e"FallingPickupLayer"
   METHOD jclinit()
ENDCLASS

FUNCTION FallingPickupLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FallingPickupLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FallingPickupLayer_jstatics
   RETURN Self

METHOD initFields_FallingPickupLayer() CLASS FallingPickupLayer
   FallingPickupLayer_jcls()
   RETURN Self

METHOD jifaces() CLASS FallingPickupLayer
   RETURN " TickableInterface " + ::PickupLayer:jifaces()

    
METHOD jinit_FallingPickupLayer_1(l_remoteInfo) CLASS FallingPickupLayer
        ::PickupLayer:jinit_PickupLayer_7( FallingPickupLayer_jcls():f_NAME, l_remoteInfo, 0, CountedPickedUpLayerInterfaceFactory_jcls():f_NULL_COUNTED_PICKUP_LAYER_FACTORY, NullAnimationFactory_jcls():getFactoryInstance_0():getInstance_1( 0 ), Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, 0, 0 ), ViewPosition_jcls():getInstanceD_0() )
        ::initFields_FallingPickupLayer()
   RETURN Self

    
METHOD processTick_1(l_allBinaryLayerManager) CLASS FallingPickupLayer
        ::setPosition_3( Self:f_x, ( Self:f_y + 1 ), Self:f_z )
    RETURN NIL

    
METHOD implmentsTickableInterface_0() CLASS FallingPickupLayer
        RETURN .T.



