// Generated Code Do Not Modify
// package org.allbinary.game.part
#include "hbclass.ch"

CREATE CLASS MakeCountedPartsSingletonArrayFactory INHERIT JObject
   VAR f_logUtil
   VAR f_list
   MESSAGE initFields_MakeCountedPartsSingl_027e2e374b METHOD jm1()
   MESSAGE jinit_MakeCountedPartsSingletonA_8dcc218763 METHOD jm2()
   METHOD getUpdated_1(l_partInterfaceArray)
ENDCLASS

CREATE CLASS MakeCountedPartsSingletonArrayFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MakeCountedPartsSingletonArrayFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MakeCountedPartsSingletonArrayFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MakeCountedPartsSingletonArrayFactory_jstatics
    ::f_instance := MakeCountedPartsSingletonArrayFactory():jinit_MakeCountedPartsSingletonA_8dcc218763()
   RETURN Self

METHOD jm1() CLASS MakeCountedPartsSingletonArrayFactory
   MakeCountedPartsSingletonArrayFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_list := BasicArrayListUtil_jcls():getInstance_0():getImmutableInstance_0()
   RETURN Self

METHOD jm2() CLASS MakeCountedPartsSingletonArrayFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MakeCountedPartsSingl_027e2e374b()
   RETURN Self

    
METHOD getInstance_0() CLASS MakeCountedPartsSingletonArrayFactory_jstatics
        RETURN MakeCountedPartsSingletonArrayFactory_jcls():f_instance

    
METHOD getUpdated_1(l_partInterfaceArray) CLASS MakeCountedPartsSingletonArrayFactory
   LOCAL l_index, jvforN69599, l_countedBasicArrayList, l_layerInterfaceFactoryInterface, l_size, jvforN69851, l_stringBuffer, l_commonStrings, l_newPartInterfaceArray, l_newSize, jvforN70454
        Self:f_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_index := 0
        jvforN69599 := .T.
        DO WHILE IIF( jvforN69599, ( jvforN69599 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_partInterfaceArray ) ) )
            Self:f_list:add_1( l_partInterfaceArray[ l_index + 1 ] )
        ENDDO
        l_countedBasicArrayList := CountedPickedUpLayerInterfaceFactoryPool_jcls():getInstance_0():getList_0()
        l_layerInterfaceFactoryInterface := NIL
        l_size := l_countedBasicArrayList:size_0()
        l_index := 0
        jvforN69851 := .T.
        DO WHILE IIF( jvforN69851, ( jvforN69851 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_layerInterfaceFactoryInterface := l_countedBasicArrayList:f_objectArray[ l_index + 1 ]
            Self:f_list:add_1( CountedLayerInterfaceFactoryPart():jinit_CountedLayerInterfaceFactoryPart_2( 0, l_layerInterfaceFactoryInterface ) )
        ENDDO
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Total Parts: " )
        l_stringBuffer:appendint_1( Self:f_list:size_0() )
        l_stringBuffer:append_1( e" Counted: " )
        l_stringBuffer:appendint_1( l_countedBasicArrayList:size_0() )
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
        l_newPartInterfaceArray := JR_NewArray( Self:f_list:size_0(), NIL )
        l_newSize := Len( l_newPartInterfaceArray )
        l_index := 0
        jvforN70454 := .T.
        DO WHILE IIF( jvforN70454, ( jvforN70454 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_newSize ) )
            l_newPartInterfaceArray[ l_index + 1 ] := Self:f_list:get_1( l_index )
        ENDDO
        RETURN l_newPartInterfaceArray



