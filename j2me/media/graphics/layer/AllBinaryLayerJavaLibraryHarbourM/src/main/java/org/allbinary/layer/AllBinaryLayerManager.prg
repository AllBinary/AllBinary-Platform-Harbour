// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryLayerManager INHERIT LayerManager
   VAR f_layerManagerEventHandler
   VAR f_createLayerManagerEvent
   VAR f_deleteLayerManagerEvent
   VAR f_basicLayerProcessorArray
   METHOD initFields_AllBinaryLayerManager()
   METHOD jinit_AllBinaryLayerManager_0()
   METHOD getLayerProcessorArray_0()
   METHOD setLayerProcessorArray_1(l_layerProcessorArray)
   METHOD log_0()
   METHOD append_1(l_layerInterface)
   METHOD appendAt_2(l_layerInterface, l_index)
   METHOD appendProcessors_1(l_layerInterface)
   METHOD remove_1(l_layerInterface)
   METHOD process_0()
   METHOD cleanup_0()
ENDCLASS

CREATE CLASS AllBinaryLayerManager_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryLayerManager_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryLayerManager_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryLayerManager_jstatics
   RETURN Self

METHOD initFields_AllBinaryLayerManager() CLASS AllBinaryLayerManager
   AllBinaryLayerManager_jcls()
    ::f_layerManagerEventHandler := LayerManagerEventHandler_jcls():getInstance_0()
    ::f_createLayerManagerEvent := LayerManagerEvent():jinit_LayerManagerEvent_2( Self, Self:f_layerManagerEventHandler:f_CREATE )
    ::f_deleteLayerManagerEvent := LayerManagerEvent():jinit_LayerManagerEvent_2( Self, Self:f_layerManagerEventHandler:f_DELETE )
    ::f_basicLayerProcessorArray := JR_NewArray( 0, NIL )
   RETURN Self

    
METHOD jinit_AllBinaryLayerManager_0() CLASS AllBinaryLayerManager
        ::LayerManager:jinit_LayerManager_1( LayerManagerNoDebug_jcls():getInstance_0() )
        ::initFields_AllBinaryLayerManager()
   RETURN Self

    
METHOD getLayerProcessorArray_0() CLASS AllBinaryLayerManager
        RETURN Self:f_basicLayerProcessorArray

    
METHOD setLayerProcessorArray_1(l_layerProcessorArray) CLASS AllBinaryLayerManager
        Self:f_basicLayerProcessorArray := l_layerProcessorArray
    RETURN NIL

    
METHOD log_0() CLASS AllBinaryLayerManager
   LOCAL l_size, l_index, jvforN70015, l_layerProcessorInterface
        l_size := Len( Self:f_basicLayerProcessorArray )
        l_index := 0
        jvforN70015 := .T.
        DO WHILE IIF( jvforN70015, ( jvforN70015 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_layerProcessorInterface := Self:f_basicLayerProcessorArray[ l_index + 1 ]
        ENDDO
    RETURN NIL

    
METHOD append_1(l_layerInterface) CLASS AllBinaryLayerManager
        IF ( ! ::contains_1( l_layerInterface ) )
            ::appendProcessors_1( l_layerInterface )
            ::LayerManager:append_1( l_layerInterface )
        ENDIF
    RETURN NIL

    
METHOD appendAt_2(l_layerInterface, l_index) CLASS AllBinaryLayerManager
        IF ( ! ::contains_1( l_layerInterface ) )
            ::appendProcessors_1( l_layerInterface )
            ::LayerManager:appendAt_2( l_layerInterface, l_index )
        ENDIF
    RETURN NIL

    
METHOD appendProcessors_1(l_layerInterface) CLASS AllBinaryLayerManager
   LOCAL l_layerProcessorInterface, l_index
        Self:f_createLayerManagerEvent:setLayerInterface_1( l_layerInterface )
        Self:f_layerManagerEventHandler:fireEvent_1( Self:f_createLayerManagerEvent )
        l_layerProcessorInterface := NIL
        l_index := Len( Self:f_basicLayerProcessorArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_layerProcessorInterface := Self:f_basicLayerProcessorArray[ l_index + 1 ]
            IF l_layerProcessorInterface:isProcessorLayer_1( l_layerInterface )
                l_layerProcessorInterface:getLayerManager_0():append_1( l_layerInterface )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD remove_1(l_layerInterface) CLASS AllBinaryLayerManager
   LOCAL l_layerProcessorInterface, l_index
        Self:f_deleteLayerManagerEvent:setLayerInterface_1( l_layerInterface )
        Self:f_layerManagerEventHandler:fireDeleteEvent_1( Self:f_deleteLayerManagerEvent )
        l_layerProcessorInterface := NIL
        l_index := Len( Self:f_basicLayerProcessorArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            l_layerProcessorInterface := Self:f_basicLayerProcessorArray[ l_index + 1 ]
            l_layerProcessorInterface:getLayerManager_0():remove_1( l_layerInterface )
        ENDDO
        ::LayerManager:remove_1( l_layerInterface )
    RETURN NIL

    
METHOD process_0() CLASS AllBinaryLayerManager
   LOCAL l_layerProcessorInterface, l_size, l_index, jvforN71329
        l_layerProcessorInterface := NIL
        l_size := Len( Self:f_basicLayerProcessorArray )
        l_index := 0
        jvforN71329 := .T.
        DO WHILE IIF( jvforN71329, ( jvforN71329 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_layerProcessorInterface := Self:f_basicLayerProcessorArray[ l_index + 1 ]
            l_layerProcessorInterface:process_1( Self )
        ENDDO
    RETURN NIL

    
METHOD cleanup_0() CLASS AllBinaryLayerManager
   LOCAL l_layerProcessorInterface, l_size, l_index, jvforN71587
        l_layerProcessorInterface := NIL
        l_size := Len( Self:f_basicLayerProcessorArray )
        l_index := 0
        jvforN71587 := .T.
        DO WHILE IIF( jvforN71587, ( jvforN71587 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_layerProcessorInterface := Self:f_basicLayerProcessorArray[ l_index + 1 ]
            l_layerProcessorInterface:getLayerManager_0():cleanup_0()
        ENDDO
        ::LayerManager:cleanup_0()
    RETURN NIL



