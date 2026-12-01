// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom.document.mapping
#include "hbclass.ch"

CREATE CLASS DomDocumentMappingInterface INHERIT JObject
   METHOD jinit_DomDocumentMappingInterface_0()
   METHOD toXmlDoc_0()
ENDCLASS

CREATE CLASS DomDocumentMappingInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DomDocumentMappingInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomDocumentMappingInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomDocumentMappingInterface_jstatics
   RETURN Self

METHOD jinit_DomDocumentMappingInterface_0() CLASS DomDocumentMappingInterface
   RETURN Self

    
METHOD toXmlDoc_0() CLASS DomDocumentMappingInterface
   Break( JR_AbstractMethod( "toXmlDoc" ) )
   RETURN NIL



