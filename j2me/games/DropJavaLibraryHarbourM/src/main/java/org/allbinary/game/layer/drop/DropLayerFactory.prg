// Generated Code Do Not Modify
// package org.allbinary.game.layer.drop
#include "hbclass.ch"

CREATE CLASS DropLayerFactory INHERIT JObject
   VAR f_list
   VAR f_basicArrayListUtil
   METHOD initFields_DropLayerFactory()
   METHOD jinit_DropLayerFactory_0()
   METHOD clear_0()
   METHOD getSize_0()
   METHOD getRandomInstance_0()
   METHOD add_1(l_layerInterfaceFactoryInterface)
   METHOD getList_0()
ENDCLASS

CREATE CLASS DropLayerFactory_jstatics
   VAR f_DROP_LAYER_FACTORY
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DropLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DropLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DropLayerFactory_jstatics
    ::f_DROP_LAYER_FACTORY := DropLayerFactory():jinit_DropLayerFactory_0()
   RETURN Self

METHOD initFields_DropLayerFactory() CLASS DropLayerFactory
   DropLayerFactory_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_basicArrayListUtil := BasicArrayListUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_DropLayerFactory_0() CLASS DropLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DropLayerFactory()
   RETURN Self

    
METHOD clear_0() CLASS DropLayerFactory
        Self:f_list:clear_0()
    RETURN NIL

    
METHOD getInstance_0() CLASS DropLayerFactory_jstatics
        RETURN DropLayerFactory_jcls():f_DROP_LAYER_FACTORY

    
METHOD getSize_0() CLASS DropLayerFactory
        RETURN Self:f_list:size_0()

    
METHOD getRandomInstance_0() CLASS DropLayerFactory
        RETURN Self:f_basicArrayListUtil:getRandom_1( Self:f_list )

    
METHOD add_1(l_layerInterfaceFactoryInterface) CLASS DropLayerFactory
        Self:f_list:add_1( l_layerInterfaceFactoryInterface )
    RETURN NIL

    
METHOD getList_0() CLASS DropLayerFactory
        RETURN Self:f_list



