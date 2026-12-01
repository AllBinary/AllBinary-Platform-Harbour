// Generated Code Do Not Modify
// package org.allbinary.layer.event
#include "hbclass.ch"

CREATE CLASS ScrollMapEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ScrollMapEventListenerInterface_0 METHOD jm1()
   METHOD onMoveEvent_1(l_layerManagerEvent)
ENDCLASS

CREATE CLASS ScrollMapEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScrollMapEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScrollMapEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScrollMapEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ScrollMapEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ScrollMapEventListenerInterface
   RETURN Self

    
METHOD onMoveEvent_1(l_layerManagerEvent) CLASS ScrollMapEventListenerInterface
   Break( JR_AbstractMethod( "onMoveEvent" ) )
   RETURN NIL



