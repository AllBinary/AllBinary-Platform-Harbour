// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS CategoryInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_CategoryInterface_0()
   METHOD getChildNodes_0()
   METHOD addChildProperty_1(l_categoryPropertiesInterface)
   METHOD addChild_1(l_categoryInterface)
   METHOD removeChild_1(l_categoryInterface)
   METHOD isLeaf_0()
   METHOD getProperties_0()
   METHOD setProperties_1(l_categoryPropertiesInterface)
   METHOD getHierarchy_0()
   METHOD setHierarchy_1(l_categoryHierarchyInterface)
   METHOD getPath_0()
   METHOD getFilePath_0()
   METHOD getWebAppPath_0()
   METHOD getRootFilePath_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS CategoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS CategoryInterface
   RETURN " TableMappingInterface ValidationInterface " + ::JObject:jifaces()

METHOD jinit_CategoryInterface_0() CLASS CategoryInterface
   RETURN Self

    
METHOD getChildNodes_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "getChildNodes" ) )
   RETURN NIL

    
METHOD addChildProperty_1(l_categoryPropertiesInterface) CLASS CategoryInterface
   Break( JR_AbstractMethod( "addChildProperty" ) )
   RETURN NIL

    
METHOD addChild_1(l_categoryInterface) CLASS CategoryInterface
   Break( JR_AbstractMethod( "addChild" ) )
   RETURN NIL

    
METHOD removeChild_1(l_categoryInterface) CLASS CategoryInterface
   Break( JR_AbstractMethod( "removeChild" ) )
   RETURN NIL

    
METHOD isLeaf_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "isLeaf" ) )
   RETURN NIL

    
METHOD getProperties_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "getProperties" ) )
   RETURN NIL

    
METHOD setProperties_1(l_categoryPropertiesInterface) CLASS CategoryInterface
   Break( JR_AbstractMethod( "setProperties" ) )
   RETURN NIL

    
METHOD getHierarchy_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "getHierarchy" ) )
   RETURN NIL

    
METHOD setHierarchy_1(l_categoryHierarchyInterface) CLASS CategoryInterface
   Break( JR_AbstractMethod( "setHierarchy" ) )
   RETURN NIL

    
METHOD getPath_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "getPath" ) )
   RETURN NIL

    
METHOD getFilePath_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "getFilePath" ) )
   RETURN NIL

    
METHOD getWebAppPath_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "getWebAppPath" ) )
   RETURN NIL

    
METHOD getRootFilePath_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "getRootFilePath" ) )
   RETURN NIL

    
METHOD log_0() CLASS CategoryInterface
   Break( JR_AbstractMethod( "log" ) )
   RETURN NIL



