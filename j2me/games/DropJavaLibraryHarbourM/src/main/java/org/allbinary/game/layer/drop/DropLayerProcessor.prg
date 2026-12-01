// Generated Code Do Not Modify
// package org.allbinary.game.layer.drop
#include "hbclass.ch"

CREATE CLASS DropLayerProcessor INHERIT BasicLayerProcessor
   METHOD initFields_DropLayerProcessor()
   METHOD jinit_DropLayerProcessor_0()
   METHOD process_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS DropLayerProcessor_jstatics
   VAR f_LAYER_PROCESSOR
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DropLayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DropLayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DropLayerProcessor_jstatics
    ::f_LAYER_PROCESSOR := DropLayerProcessor():jinit_DropLayerProcessor_0()
   RETURN Self

METHOD initFields_DropLayerProcessor() CLASS DropLayerProcessor
   DropLayerProcessor_jcls()
   RETURN Self

    
METHOD jinit_DropLayerProcessor_0() CLASS DropLayerProcessor
   ::BasicLayerProcessor:jinit_BasicLayerProcessor_0()
   ::initFields_DropLayerProcessor()
   RETURN Self

    
METHOD getInstance_0() CLASS DropLayerProcessor_jstatics
        RETURN DropLayerProcessor_jcls():f_LAYER_PROCESSOR

    
METHOD process_1(l_allBinaryLayerManager) CLASS DropLayerProcessor
   LOCAL l_list, l_size, l_layerInterface, l_dropLayerInterface, l_index, jvforN70137
        l_list := ::getList_0()
        l_size := l_list:size_0()
        l_layerInterface := NIL
        l_dropLayerInterface := NIL
        l_index := 0
        jvforN70137 := .T.
        DO WHILE IIF( jvforN70137, ( jvforN70137 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_layerInterface := l_list:f_objectArray[ l_index + 1 ]
            l_dropLayerInterface := l_layerInterface
            l_layerInterface := l_dropLayerInterface:getDroppedLayer_0()
            l_allBinaryLayerManager:append_1( l_layerInterface )
        ENDDO
        l_list:clear_0()
    RETURN NIL



