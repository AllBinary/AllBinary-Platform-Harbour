// Generated Code Do Not Modify
// package org.allbinary.game.combat.destroy
#include "hbclass.ch"

CREATE CLASS DestroyedLayerProcessor INHERIT BasicLayerProcessor
   METHOD initFields_DestroyedLayerProcessor()
   METHOD jinit_DestroyedLayerProcessor_0()
   METHOD process_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS DestroyedLayerProcessor_jstatics
   VAR f_DESTROYED_LAYER_PROCESSOR
   METHOD jclinit()
   METHOD init_0()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DestroyedLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DestroyedLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DestroyedLayerProcessor_jstatics
    ::f_DESTROYED_LAYER_PROCESSOR := BasicLayerProcessor_jcls():f_NULL_LAYER_PROCESSOR
   RETURN Self

METHOD initFields_DestroyedLayerProcessor() CLASS DestroyedLayerProcessor
   DestroyedLayerProcessor_jcls()
   RETURN Self

    
METHOD jinit_DestroyedLayerProcessor_0() CLASS DestroyedLayerProcessor
   ::BasicLayerProcessor:jinit_BasicLayerProcessor_0()
   ::initFields_DestroyedLayerProcessor()
   RETURN Self

    
METHOD init_0() CLASS DestroyedLayerProcessor_jstatics
        DestroyedLayerProcessor_jcls():f_DESTROYED_LAYER_PROCESSOR := DestroyedLayerProcessor():jinit_DestroyedLayerProcessor_0()
    RETURN NIL

    
METHOD getInstance_0() CLASS DestroyedLayerProcessor_jstatics
        RETURN DestroyedLayerProcessor_jcls():f_DESTROYED_LAYER_PROCESSOR

    
METHOD process_1(l_allBinaryLayerManager) CLASS DestroyedLayerProcessor
   LOCAL l_list, l_size, l_destroyedEventHandler, l_destroyEventCircularStaticPool, l_destroyedEvent, l_layerInterface, l_index, jvforN74053, l_layerInterfaceCanBeNull, l_commonStrings
        l_list := ::getList_0()
        l_size := l_list:size_0()
        l_destroyedEventHandler := DestroyedEventHandler_jcls():getInstance_0()
        l_destroyEventCircularStaticPool := DestroyEventCircularStaticPool_jcls():getInstance_0()
        l_destroyedEvent := NIL
        l_layerInterface := NIL
        l_index := 0
        jvforN74053 := .T.
        DO WHILE IIF( jvforN74053, ( jvforN74053 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_layerInterfaceCanBeNull := l_list:f_objectArray[ l_index + 1 ]
            IF ( l_layerInterfaceCanBeNull != NIL )
                l_layerInterface := l_layerInterfaceCanBeNull
                l_allBinaryLayerManager:remove_1( l_layerInterface )
                l_destroyedEvent := l_destroyEventCircularStaticPool:getInstanceForLayer_1( l_layerInterface )
                l_destroyedEventHandler:fireEvent_1( l_destroyedEvent )
            ELSE
                l_commonStrings := CommonStrings_jcls():getInstance_0()
            ENDIF
        ENDDO
        l_list:clear_0()
    RETURN NIL



