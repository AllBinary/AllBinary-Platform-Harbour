// Generated Code Do Not Modify
// package org.allbinary.business.category.properties
#include "hbclass.ch"

CREATE CLASS CategoryPropertiesInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CategoryPropertiesInterface_0()
   METHOD setValue_1(l_value)
   METHOD getValue_0()
   METHOD getWebAppPath_0()
   METHOD getPath_1(l_categoryHierarchyInterface)
   METHOD getFileName_0()
   METHOD isRoot_0()
   METHOD isRealRoot_0()
ENDCLASS

CREATE CLASS CategoryPropertiesInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryPropertiesInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryPropertiesInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryPropertiesInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CategoryPropertiesInterface
   RETURN " TableMappingInterface ValidationInterface " + ::JObject:jifaces()

METHOD jinit_CategoryPropertiesInterface_0() CLASS CategoryPropertiesInterface
   RETURN Self

    
METHOD setValue_1(l_value) CLASS CategoryPropertiesInterface
   Break( JR_AbstractMethod( "setValue" ) )
   RETURN NIL

    
METHOD getValue_0() CLASS CategoryPropertiesInterface
   Break( JR_AbstractMethod( "getValue" ) )
   RETURN NIL

    
METHOD getWebAppPath_0() CLASS CategoryPropertiesInterface
   Break( JR_AbstractMethod( "getWebAppPath" ) )
   RETURN NIL

    
METHOD getPath_1(l_categoryHierarchyInterface) CLASS CategoryPropertiesInterface
   Break( JR_AbstractMethod( "getPath" ) )
   RETURN NIL

    
METHOD getFileName_0() CLASS CategoryPropertiesInterface
   Break( JR_AbstractMethod( "getFileName" ) )
   RETURN NIL

    
METHOD isRoot_0() CLASS CategoryPropertiesInterface
   Break( JR_AbstractMethod( "isRoot" ) )
   RETURN NIL

    
METHOD isRealRoot_0() CLASS CategoryPropertiesInterface
   Break( JR_AbstractMethod( "isRealRoot" ) )
   RETURN NIL



