// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.data
#include "hbclass.ch"

CREATE CLASS TransformDocumentInterface INHERIT JObject
   METHOD jinit_TransformDocumentInterface_0()
   METHOD getBaseNode_0()
   METHOD getDoc_0()
ENDCLASS

CREATE CLASS TransformDocumentInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformDocumentInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformDocumentInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformDocumentInterface_jstatics
   RETURN Self

METHOD jinit_TransformDocumentInterface_0() CLASS TransformDocumentInterface
   RETURN Self

    
METHOD getBaseNode_0() CLASS TransformDocumentInterface
   Break( JR_AbstractMethod( "getBaseNode" ) )
   RETURN NIL

    
METHOD getDoc_0() CLASS TransformDocumentInterface
   Break( JR_AbstractMethod( "getDoc" ) )
   RETURN NIL



