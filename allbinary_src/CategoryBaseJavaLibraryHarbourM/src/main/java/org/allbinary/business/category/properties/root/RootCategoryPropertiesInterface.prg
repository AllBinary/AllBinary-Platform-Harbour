// Generated Code Do Not Modify
// package org.allbinary.business.category.properties.root
#include "hbclass.ch"

CREATE CLASS RootCategoryPropertiesInterface INHERIT JObject
   MESSAGE jinit_RootCategoryPropertiesInterface_0 METHOD jm1()
   METHOD setRootFilePath_1(l_value)
   METHOD getRootFilePath_0()
ENDCLASS

CREATE CLASS RootCategoryPropertiesInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RootCategoryPropertiesInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RootCategoryPropertiesInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RootCategoryPropertiesInterface_jstatics
   RETURN Self

METHOD jm1() CLASS RootCategoryPropertiesInterface
   RETURN Self

    
METHOD setRootFilePath_1(l_value) CLASS RootCategoryPropertiesInterface
   Break( JR_AbstractMethod( "setRootFilePath" ) )
   RETURN NIL

    
METHOD getRootFilePath_0() CLASS RootCategoryPropertiesInterface
   Break( JR_AbstractMethod( "getRootFilePath" ) )
   RETURN NIL



