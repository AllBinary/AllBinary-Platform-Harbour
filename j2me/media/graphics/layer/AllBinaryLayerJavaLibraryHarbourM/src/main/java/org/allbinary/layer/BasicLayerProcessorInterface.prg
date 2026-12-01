// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS BasicLayerProcessorInterface INHERIT JObject
   MESSAGE jinit_BasicLayerProcessorInterface_0 METHOD jm1()
   METHOD process_1(l_allBinaryLayerManager)
ENDCLASS

CREATE CLASS BasicLayerProcessorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicLayerProcessorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicLayerProcessorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicLayerProcessorInterface_jstatics
   RETURN Self

METHOD jm1() CLASS BasicLayerProcessorInterface
   RETURN Self

    
METHOD process_1(l_allBinaryLayerManager) CLASS BasicLayerProcessorInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL



