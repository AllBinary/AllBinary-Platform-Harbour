// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerInterfaceFactory INHERIT JObject
   VAR f_logUtil
   VAR f_list
   VAR f_HASHTABLE_LABEL
   METHOD initFields_LayerInterfaceFactory()
   METHOD jinit_LayerInterfaceFactory_0()
   METHOD init_0()
   METHOD getNexInstance_4(l_hashtable, l_x, l_y, l_z)
   METHOD add_1(l_layerInterfaceFactoryInterface)
ENDCLASS

CREATE CLASS LayerInterfaceFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION LayerInterfaceFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerInterfaceFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerInterfaceFactory_jstatics
    ::f_SINGLETON := LayerInterfaceFactory():jinit_LayerInterfaceFactory_0()
   RETURN Self

METHOD initFields_LayerInterfaceFactory() CLASS LayerInterfaceFactory
   LayerInterfaceFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_list := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
    ::f_HASHTABLE_LABEL := e"Hashtable: "
   RETURN Self

METHOD jinit_LayerInterfaceFactory_0() CLASS LayerInterfaceFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LayerInterfaceFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LayerInterfaceFactory_jstatics
        RETURN LayerInterfaceFactory_jcls():f_SINGLETON

    
METHOD init_0() CLASS LayerInterfaceFactory
        Self:f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    RETURN NIL

    
METHOD getNexInstance_4(l_hashtable, l_x, l_y, l_z) CLASS LayerInterfaceFactory
   LOCAL l_commonStrings, l_typeInteger, l_layerInterfaceFactoryInterface
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( Self:f_HASHTABLE_LABEL ):append_1( StringUtil_jcls():getInstance_0():toString_1( l_hashtable ) ):toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
        l_typeInteger := l_hashtable:get_1( Layer_jcls():f_ID )
        l_layerInterfaceFactoryInterface := Self:f_list:f_objectArray[ JR_I32( l_typeInteger:intValue_0() - 1 ) + 1 ]
        RETURN l_layerInterfaceFactoryInterface:getNextInstance_4( l_hashtable, l_x, l_y, l_z )

    
METHOD add_1(l_layerInterfaceFactoryInterface) CLASS LayerInterfaceFactory
        Self:f_list:add_1( l_layerInterfaceFactoryInterface )
    RETURN NIL



