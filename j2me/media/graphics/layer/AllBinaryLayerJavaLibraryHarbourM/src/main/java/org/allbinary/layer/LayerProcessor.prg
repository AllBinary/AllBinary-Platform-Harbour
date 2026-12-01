// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerProcessor INHERIT JObject
   VAR f_commonStrings
   VAR f_layerManager
   METHOD initFields_LayerProcessor()
   METHOD jifaces()
   METHOD jinit_LayerProcessor_1(l_layerManager)
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
   METHOD getLayerManager_0()
   METHOD process_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS LayerProcessor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerProcessor_jstatics
   RETURN Self

METHOD initFields_LayerProcessor() CLASS LayerProcessor
   LayerProcessor_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS LayerProcessor
   RETURN " LayerProcessorInterface " + ::JObject:jifaces()

    
METHOD jinit_LayerProcessor_1(l_layerManager) CLASS LayerProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_LayerProcessor()
        Self:f_layerManager := l_layerManager
   RETURN Self

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS LayerProcessor
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS LayerProcessor
        Break( JR_Throwable( Exception():jinit_Exception_1( Self:f_commonStrings:f_NOT_IMPLEMENTED ) ) )

    
METHOD getLayerManager_0() CLASS LayerProcessor
        RETURN Self:f_layerManager

    
METHOD process_1(l_allBinaryLayerManager) CLASS LayerProcessor
   LOCAL l_layerManager, l_size, l_index, jvforN69933
        l_layerManager := ::getLayerManager_0()
        l_size := l_layerManager:getSize_0()
        l_index := 0
        jvforN69933 := .T.
        DO WHILE IIF( jvforN69933, ( jvforN69933 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            ::processAt_3( l_allBinaryLayerManager, l_layerManager:getLayerAt_1( l_index ), l_index )
        ENDDO
    RETURN NIL



