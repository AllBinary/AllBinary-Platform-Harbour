// Generated Code Do Not Modify
// package org.allbinary.view.event
#include "hbclass.ch"

CREATE CLASS ViewPositionEventListenerInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ViewPositionEventListenerInterface_0 METHOD jm1()
   METHOD onChangeEvent_1(l_layerManagerEvent)
ENDCLASS

CREATE CLASS ViewPositionEventListenerInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewPositionEventListenerInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewPositionEventListenerInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewPositionEventListenerInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ViewPositionEventListenerInterface
   RETURN " EventListenerInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ViewPositionEventListenerInterface
   RETURN Self

    
METHOD onChangeEvent_1(l_layerManagerEvent) CLASS ViewPositionEventListenerInterface
   Break( JR_AbstractMethod( "onChangeEvent" ) )
   RETURN NIL



