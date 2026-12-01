// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS DomNodeInterface INHERIT JObject
   METHOD jinit_DomNodeInterface_0()
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS DomNodeInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DomNodeInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomNodeInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomNodeInterface_jstatics
   RETURN Self

METHOD jinit_DomNodeInterface_0() CLASS DomNodeInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS DomNodeInterface
   Break( JR_AbstractMethod( "toXmlNode" ) )
   RETURN NIL



