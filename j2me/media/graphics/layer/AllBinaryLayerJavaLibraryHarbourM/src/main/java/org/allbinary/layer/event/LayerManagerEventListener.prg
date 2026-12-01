// Generated Code Do Not Modify
// package org.allbinary.layer.event
#include "hbclass.ch"

CREATE CLASS LayerManagerEventListener INHERIT JObject
   METHOD initFields_LayerManagerEventListener()
   METHOD jifaces()
   METHOD jinit_LayerManagerEventListener_0()
   METHOD onEvent_1(l_eventObject)
   METHOD onCreateLayerManagerEvent_1(l_layerManagerEvent)
   METHOD onDeleteLayerManagerEvent_1(l_layerManagerEvent)
ENDCLASS

CREATE CLASS LayerManagerEventListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerManagerEventListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerManagerEventListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerManagerEventListener_jstatics
   RETURN Self

METHOD initFields_LayerManagerEventListener() CLASS LayerManagerEventListener
   LayerManagerEventListener_jcls()
   RETURN Self

METHOD jifaces() CLASS LayerManagerEventListener
   RETURN " LayerManagerEventListenerInterface " + ::JObject:jifaces()

METHOD jinit_LayerManagerEventListener_0() CLASS LayerManagerEventListener
   ::JObject:jinit_JObject_0()
   ::initFields_LayerManagerEventListener()
   RETURN Self

    
METHOD onEvent_1(l_eventObject) CLASS LayerManagerEventListener
    RETURN NIL

    
METHOD onCreateLayerManagerEvent_1(l_layerManagerEvent) CLASS LayerManagerEventListener
    RETURN NIL

    
METHOD onDeleteLayerManagerEvent_1(l_layerManagerEvent) CLASS LayerManagerEventListener
    RETURN NIL



