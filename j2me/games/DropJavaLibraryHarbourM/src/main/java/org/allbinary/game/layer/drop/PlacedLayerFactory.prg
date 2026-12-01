// Generated Code Do Not Modify
// package org.allbinary.game.layer.drop
#include "hbclass.ch"

CREATE CLASS PlacedLayerFactory INHERIT JObject
   VAR f_list
   VAR f_basicArrayListUtil
   METHOD initFields_PlacedLayerFactory()
   METHOD jinit_PlacedLayerFactory_0()
   METHOD clear_0()
   METHOD getSize_0()
   METHOD getRandomInstance_0()
   METHOD add_1(l_layerInterfaceFactoryInterface)
ENDCLASS

CREATE CLASS PlacedLayerFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION PlacedLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PlacedLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PlacedLayerFactory_jstatics
    ::f_instance := PlacedLayerFactory():jinit_PlacedLayerFactory_0()
   RETURN Self

METHOD initFields_PlacedLayerFactory() CLASS PlacedLayerFactory
   PlacedLayerFactory_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PlacedLayerFactory_0() CLASS PlacedLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_PlacedLayerFactory()
   RETURN Self

    
METHOD clear_0() CLASS PlacedLayerFactory
        Self:f_list:clear_0()
    RETURN NIL

    
METHOD getInstance_0() CLASS PlacedLayerFactory_jstatics
        RETURN PlacedLayerFactory_jcls():f_instance

    
METHOD getSize_0() CLASS PlacedLayerFactory
        RETURN Self:f_list:size_0()

    
METHOD getRandomInstance_0() CLASS PlacedLayerFactory
        RETURN Self:f_basicArrayListUtil:getRandom_1( Self:f_list )

    
METHOD add_1(l_layerInterfaceFactoryInterface) CLASS PlacedLayerFactory
        Self:f_list:add_1( l_layerInterfaceFactoryInterface )
    RETURN NIL



