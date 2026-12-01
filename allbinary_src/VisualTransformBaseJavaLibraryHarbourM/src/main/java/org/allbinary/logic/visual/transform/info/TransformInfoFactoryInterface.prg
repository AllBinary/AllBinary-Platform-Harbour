// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoFactoryInterface INHERIT JObject
   MESSAGE jinit_TransformInfoFactoryInterface_0 METHOD jm1()
   METHOD getInstance_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext)
ENDCLASS

CREATE CLASS TransformInfoFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoFactoryInterface
   RETURN Self

    
METHOD getInstance_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext) CLASS TransformInfoFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



