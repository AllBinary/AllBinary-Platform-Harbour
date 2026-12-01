// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS LayerInterfaceVisitor INHERIT JObject
   METHOD jinit_LayerInterfaceVisitor_0()
   METHOD visit_1(l_layerInterface)
ENDCLASS

CREATE CLASS LayerInterfaceVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerInterfaceVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerInterfaceVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerInterfaceVisitor_jstatics
   RETURN Self

METHOD jinit_LayerInterfaceVisitor_0() CLASS LayerInterfaceVisitor
   RETURN Self

    
METHOD visit_1(l_layerInterface) CLASS LayerInterfaceVisitor
   Break( JR_AbstractMethod( "visit" ) )
   RETURN NIL



