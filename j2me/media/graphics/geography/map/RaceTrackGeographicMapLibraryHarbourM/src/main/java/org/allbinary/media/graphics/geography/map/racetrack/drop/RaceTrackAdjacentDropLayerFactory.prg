// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack.drop
#include "hbclass.ch"

CREATE CLASS RaceTrackAdjacentDropLayerFactory INHERIT JObject
   VAR f_list
   VAR f_basicArrayListUtil
   MESSAGE initFields_RaceTrackAdjacentDropLayerFactory METHOD jm1()
   MESSAGE jinit_RaceTrackAdjacentDropLayerFactory_0 METHOD jm2()
   METHOD clear_0()
   METHOD getSize_0()
   METHOD getRandomInstance_0()
   METHOD add_1(l_layerInterfaceFactoryInterface)
ENDCLASS

CREATE CLASS RaceTrackAdjacentDropLayerFactory_jstatics
   VAR f_DROP_LAYER_FACTORY
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION RaceTrackAdjacentDropLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTrackAdjacentDropLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTrackAdjacentDropLayerFactory_jstatics
    ::f_DROP_LAYER_FACTORY := RaceTrackAdjacentDropLayerFactory():jinit_RaceTrackAdjacentDropLayerFactory_0()
   RETURN Self

METHOD jm1() CLASS RaceTrackAdjacentDropLayerFactory
   RaceTrackAdjacentDropLayerFactory_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS RaceTrackAdjacentDropLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTrackAdjacentDropLayerFactory()
   RETURN Self

    
METHOD clear_0() CLASS RaceTrackAdjacentDropLayerFactory
        Self:f_list:clear_0()
    RETURN NIL

    
METHOD getInstance_0() CLASS RaceTrackAdjacentDropLayerFactory_jstatics
        RETURN RaceTrackAdjacentDropLayerFactory_jcls():f_DROP_LAYER_FACTORY

    
METHOD getSize_0() CLASS RaceTrackAdjacentDropLayerFactory
        RETURN Self:f_list:size_0()

    
METHOD getRandomInstance_0() CLASS RaceTrackAdjacentDropLayerFactory
        RETURN Self:f_basicArrayListUtil:getRandom_1( Self:f_list )

    
METHOD add_1(l_layerInterfaceFactoryInterface) CLASS RaceTrackAdjacentDropLayerFactory
        Self:f_list:add_1( l_layerInterfaceFactoryInterface )
    RETURN NIL



