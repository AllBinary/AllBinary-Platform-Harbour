// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.data
#include "hbclass.ch"

CREATE CLASS TransformDocumentFactory INHERIT JObject
   METHOD initFields_TransformDocumentFactory()
   METHOD jinit_TransformDocumentFactory_0()
ENDCLASS

CREATE CLASS TransformDocumentFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformDocumentFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformDocumentFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformDocumentFactory_jstatics
   RETURN Self

METHOD initFields_TransformDocumentFactory() CLASS TransformDocumentFactory
   TransformDocumentFactory_jcls()
   RETURN Self

    
METHOD jinit_TransformDocumentFactory_0() CLASS TransformDocumentFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformDocumentFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformDocumentFactory_jstatics
        RETURN TransformDocument():jinit_TransformDocument_0()



