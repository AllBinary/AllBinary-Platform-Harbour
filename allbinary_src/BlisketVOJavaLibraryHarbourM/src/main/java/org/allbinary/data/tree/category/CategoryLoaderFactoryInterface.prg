// Generated Code Do Not Modify
// package org.allbinary.data.tree.category
#include "hbclass.ch"

CREATE CLASS CategoryLoaderFactoryInterface INHERIT JObject
   MESSAGE jinit_CategoryLoaderFactoryInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS CategoryLoaderFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryLoaderFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryLoaderFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryLoaderFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CategoryLoaderFactoryInterface
   RETURN Self



