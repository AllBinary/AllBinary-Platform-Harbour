// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup
#include "hbclass.ch"

CREATE CLASS FallingPickupLayerFactory INHERIT JObject
   METHOD initFields_FallingPickupLayerFactory()
   METHOD jifaces()
   METHOD jinit_FallingPickupLayerFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS FallingPickupLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION FallingPickupLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FallingPickupLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FallingPickupLayerFactory_jstatics
   RETURN Self

METHOD initFields_FallingPickupLayerFactory() CLASS FallingPickupLayerFactory
   FallingPickupLayerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS FallingPickupLayerFactory
   RETURN " AllBinaryLayerFactoryInterface " + ::JObject:jifaces()

METHOD jinit_FallingPickupLayerFactory_0() CLASS FallingPickupLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FallingPickupLayerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS FallingPickupLayerFactory
        RETURN FallingPickupLayer():jinit_FallingPickupLayer_1( RemoteInfo_jcls():f_REMOTE_INFO )



