// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.data
#include "hbclass.ch"

CREATE CLASS TransformStoreDocumentFactory INHERIT JObject
   MESSAGE initFields_TransformStoreDocumentFactory METHOD jm1()
   MESSAGE jinit_TransformStoreDocumentFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS TransformStoreDocumentFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_2(l_pageContext, l_weblisketSession)
   METHOD getInstance_1(l_searchRequest)
ENDCLASS

FUNCTION TransformStoreDocumentFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformStoreDocumentFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformStoreDocumentFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TransformStoreDocumentFactory
   TransformStoreDocumentFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS TransformStoreDocumentFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformStoreDocumentFactory()
   RETURN Self

    
METHOD getInstance_2(l_pageContext, l_weblisketSession) CLASS TransformStoreDocumentFactory_jstatics
        RETURN TransformStoreDocument():jinit_TransformStoreDocument_2( l_pageContext, l_weblisketSession )

    
METHOD getInstance_1(l_searchRequest) CLASS TransformStoreDocumentFactory_jstatics
        RETURN TransformStoreDocument():jinit_TransformStoreDocument_1( l_searchRequest )



