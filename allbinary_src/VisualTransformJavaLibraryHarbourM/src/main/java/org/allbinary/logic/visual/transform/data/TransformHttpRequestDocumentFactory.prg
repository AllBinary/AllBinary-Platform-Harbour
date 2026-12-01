// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.data
#include "hbclass.ch"

CREATE CLASS TransformHttpRequestDocumentFactory INHERIT JObject
   MESSAGE initFields_TransformHttpRequestD_b8cd002dc3 METHOD jm1()
   MESSAGE jinit_TransformHttpRequestDocumentFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS TransformHttpRequestDocumentFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_2(l_pageContext, l_weblisketSession)
ENDCLASS

FUNCTION TransformHttpRequestDocumentFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformHttpRequestDocumentFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformHttpRequestDocumentFactory_jstatics
   RETURN Self

METHOD jm1() CLASS TransformHttpRequestDocumentFactory
   TransformHttpRequestDocumentFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS TransformHttpRequestDocumentFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformHttpRequestD_b8cd002dc3()
   RETURN Self

    
METHOD getInstance_2(l_pageContext, l_weblisketSession) CLASS TransformHttpRequestDocumentFactory_jstatics
        RETURN TransformHttpRequestDocument():jinit_TransformHttpRequestDocument_2( l_pageContext, l_weblisketSession )



