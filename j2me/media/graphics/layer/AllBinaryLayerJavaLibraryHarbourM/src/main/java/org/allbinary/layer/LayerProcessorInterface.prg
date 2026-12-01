// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerProcessorInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_LayerProcessorInterface_0()
   METHOD getLayerManager_0()
   METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index)
   METHOD isProcessorLayer_1(l_layerInterface)
ENDCLASS

CREATE CLASS LayerProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerProcessorInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS LayerProcessorInterface
   RETURN " BasicLayerProcessorInterface " + ::JObject:jifaces()

METHOD jinit_LayerProcessorInterface_0() CLASS LayerProcessorInterface
   RETURN Self

    
METHOD getLayerManager_0() CLASS LayerProcessorInterface
   Break( JR_AbstractMethod( "getLayerManager" ) )
   RETURN NIL

    
METHOD processAt_3(l_allBinaryLayerManager, l_layerInterface, l_index) CLASS LayerProcessorInterface
   Break( JR_AbstractMethod( "processAt" ) )
   RETURN NIL

    
METHOD isProcessorLayer_1(l_layerInterface) CLASS LayerProcessorInterface
   Break( JR_AbstractMethod( "isProcessorLayer" ) )
   RETURN NIL



