// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom.document
#include "hbclass.ch"

CREATE CLASS DomDocumentQueueInterface INHERIT JObject
   METHOD jinit_DomDocumentQueueInterface_0()
   METHOD offer_1(l_domDocumentMappingInterface)
   METHOD remove_0()
ENDCLASS

CREATE CLASS DomDocumentQueueInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DomDocumentQueueInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomDocumentQueueInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomDocumentQueueInterface_jstatics
   RETURN Self

METHOD jinit_DomDocumentQueueInterface_0() CLASS DomDocumentQueueInterface
   RETURN Self

    
METHOD offer_1(l_domDocumentMappingInterface) CLASS DomDocumentQueueInterface
   Break( JR_AbstractMethod( "offer" ) )
   RETURN NIL

    
METHOD remove_0() CLASS DomDocumentQueueInterface
   Break( JR_AbstractMethod( "remove" ) )
   RETURN NIL



