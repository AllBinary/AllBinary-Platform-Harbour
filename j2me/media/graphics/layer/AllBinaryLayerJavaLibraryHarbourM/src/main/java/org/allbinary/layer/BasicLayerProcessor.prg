// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS BasicLayerProcessor INHERIT JObject
   VAR f_logUtil
   VAR f_list
   METHOD initFields_BasicLayerProcessor()
   METHOD jinit_BasicLayerProcessor_0()
   METHOD add_1(l_layerInterface)
   METHOD process_1(l_allBinaryLayerManager)
   METHOD getList_0()
ENDCLASS

CREATE CLASS BasicLayerProcessor_jstatics
   VAR f_NULL_LAYER_PROCESSOR
   METHOD jclinit()
ENDCLASS

FUNCTION BasicLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicLayerProcessor_jstatics
    ::f_NULL_LAYER_PROCESSOR := BasicLayerProcessor():jinit_BasicLayerProcessor_0()
   RETURN Self

METHOD initFields_BasicLayerProcessor() CLASS BasicLayerProcessor
   BasicLayerProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_BasicLayerProcessor_0() CLASS BasicLayerProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_BasicLayerProcessor()
   RETURN Self

    
METHOD add_1(l_layerInterface) CLASS BasicLayerProcessor
        IF ( ! Self:f_list:contains_1( l_layerInterface ) )
            Self:f_list:add_1( l_layerInterface )
        ENDIF
    RETURN NIL

    
METHOD process_1(l_allBinaryLayerManager) CLASS BasicLayerProcessor
        Break( JR_Throwable( Exception():jinit_Exception_1( CommonStrings_jcls():getInstance_0():f_NOT_IMPLEMENTED ) ) )

    
METHOD getList_0() CLASS BasicLayerProcessor
        RETURN Self:f_list



