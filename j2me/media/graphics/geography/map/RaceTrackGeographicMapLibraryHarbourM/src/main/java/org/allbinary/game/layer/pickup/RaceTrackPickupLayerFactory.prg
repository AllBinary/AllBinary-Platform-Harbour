// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS RaceTrackPickupLayerFactory INHERIT JObject
   MESSAGE initFields_RaceTrackPickupLayerFactory METHOD jm1()
   METHOD jifaces()
   METHOD jinit_RaceTrackPickupLayerFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS RaceTrackPickupLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTrackPickupLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackPickupLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackPickupLayerFactory_jstatics
   RETURN Self

METHOD jm1() CLASS RaceTrackPickupLayerFactory
   RaceTrackPickupLayerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS RaceTrackPickupLayerFactory
   RETURN " AllBinaryLayerFactoryInterface " + ::JObject:jifaces()

METHOD jinit_RaceTrackPickupLayerFactory_0() CLASS RaceTrackPickupLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTrackPickupLayerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS RaceTrackPickupLayerFactory
        RETURN RaceTrackPickupLayer():jinit_RaceTrackPickupLayer_0()



