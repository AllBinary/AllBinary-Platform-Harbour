// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerManager INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_systemWrapper
   VAR f_tsUtil
   VAR f_layerManagerLogging
   VAR f_list
   VAR f_anyType
   METHOD initFields_LayerManager()
   METHOD jinit_LayerManager_1(l_layerManagerLogging)
   METHOD contains_1(l_layerInterface)
   METHOD update_1(l_layerInterface)
   METHOD insert_1(l_layerInterface)
   METHOD append_1(l_layerInterface)
   METHOD appendAt_2(l_layerInterface, l_index)
   METHOD remove_1(l_layerInterface)
   METHOD getLayerAt_1(l_index)
   METHOD getSize_0()
   METHOD cleanup_0()
   METHOD paint_3(l_g, l_x, l_y)
ENDCLASS

CREATE CLASS LayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerManager_jstatics
   RETURN Self

METHOD initFields_LayerManager() CLASS LayerManager
   LayerManager_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_systemWrapper := ABSystemWrapper_jcls():getInstance_0()
    ::f_tsUtil := TsUtil_jcls():getInstance_0()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_anyType := SynchObject():jinit_SynchObject_0()
   RETURN Self

    
METHOD jinit_LayerManager_1(l_layerManagerLogging) CLASS LayerManager
   ::JObject:jinit_JObject_0()
   ::initFields_LayerManager()
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        Self:f_layerManagerLogging := l_layerManagerLogging
   RETURN Self

    
METHOD contains_1(l_layerInterface) CLASS LayerManager
        RETURN Self:f_list:contains_1( l_layerInterface )

    
METHOD update_1(l_layerInterface) CLASS LayerManager
   LOCAL l_had, l_nextLayerInterface, l_size, l_index, jvforN71519
        l_had := Self:f_list:remove_1( l_layerInterface )
        IF l_had
            l_nextLayerInterface := NIL
            l_size := Self:f_list:size_0()
            l_index := 0
            jvforN71519 := .T.
            DO WHILE IIF( jvforN71519, ( jvforN71519 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_nextLayerInterface := Self:f_list:get_1( l_index )
                IF ( l_layerInterface:getZP_0() > l_nextLayerInterface:getZP_0() )
                    Self:f_list:addAt_2( l_index, l_layerInterface )
                    RETURN NIL
                ENDIF
            ENDDO
            Self:f_list:add_1( l_layerInterface )
        ENDIF
    RETURN NIL

    
METHOD insert_1(l_layerInterface) CLASS LayerManager
   LOCAL l_nextLayerInterface, l_size, l_index, jvforN71922
        l_nextLayerInterface := NIL
        l_size := Self:f_list:size_0()
        l_index := 0
        jvforN71922 := .T.
        DO WHILE IIF( jvforN71922, ( jvforN71922 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_nextLayerInterface := Self:f_list:get_1( l_index )
            IF ( l_layerInterface:getZP_0() > l_nextLayerInterface:getZP_0() )
                ::appendAt_2( l_layerInterface, l_index )
                RETURN NIL
            ENDIF
        ENDDO
        ::append_1( l_layerInterface )
    RETURN NIL

    
METHOD append_1(l_layerInterface) CLASS LayerManager
        Self:f_layerManagerLogging:append_1( l_layerInterface )
        Self:f_list:add_1( l_layerInterface )
    RETURN NIL

    
METHOD appendAt_2(l_layerInterface, l_index) CLASS LayerManager
        Self:f_layerManagerLogging:appendAt_2( l_layerInterface, l_index )
        Self:f_list:addAt_2( l_index, l_layerInterface )
    RETURN NIL

    
METHOD remove_1(l_layerInterface) CLASS LayerManager
   LOCAL l_result
        // synchronized
            Self:f_layerManagerLogging:remove_1( l_layerInterface )
            l_result := Self:f_list:remove_1( l_layerInterface )
            Self:f_layerManagerLogging:removeResult_3( Self, l_layerInterface, l_result )
    RETURN NIL

    
METHOD getLayerAt_1(l_index) CLASS LayerManager
        RETURN Self:f_list:f_objectArray[ l_index + 1 ]

    
METHOD getSize_0() CLASS LayerManager
        RETURN Self:f_list:size_0()

    
METHOD cleanup_0() CLASS LayerManager
        // synchronized
            Self:f_list:clear_0()
            Self:f_layerManagerLogging:clear_0()
            Self:f_tsUtil:gc_0()
            Self:f_tsUtil:gc_0()
    RETURN NIL

    
METHOD paint_3(l_g, l_x, l_y) CLASS LayerManager
   LOCAL l_comp, l_index
        // synchronized
            l_comp := NIL
            l_index := Self:f_list:size_0()
            DO WHILE ( ( ( --l_index ) >= 0 ) )
                l_comp := Self:f_list:f_objectArray[ l_index + 1 ]
                IF ( ( l_comp != NIL ) .AND. l_comp:isVisible_0() )
                    l_comp:paint_1( l_g )
                ENDIF
            ENDDO
    RETURN NIL



