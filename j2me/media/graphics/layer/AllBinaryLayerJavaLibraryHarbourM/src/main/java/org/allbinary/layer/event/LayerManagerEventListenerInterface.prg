// Generated Code Do Not Modify
// package org.allbinary.layer.event
#include "hbclass.ch"

CREATE CLASS LayerManagerEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_LayerManagerEventListenerInterface_0 METHOD jm1()
   METHOD onCreateLayerManagerEvent_1(l_layerManagerEvent)
   METHOD onDeleteLayerManagerEvent_1(l_layerManagerEvent)
ENDCLASS

CREATE CLASS LayerManagerEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerManagerEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerManagerEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerManagerEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS LayerManagerEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS LayerManagerEventListenerInterface
   RETURN Self

    
METHOD onCreateLayerManagerEvent_1(l_layerManagerEvent) CLASS LayerManagerEventListenerInterface
   Break( JR_AbstractMethod( "onCreateLayerManagerEvent" ) )
   RETURN NIL

    
METHOD onDeleteLayerManagerEvent_1(l_layerManagerEvent) CLASS LayerManagerEventListenerInterface
   Break( JR_AbstractMethod( "onDeleteLayerManagerEvent" ) )
   RETURN NIL



