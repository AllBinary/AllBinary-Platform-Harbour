// Generated Code Do Not Modify
// package org.allbinary.business.category.hierarchy
#include "hbclass.ch"

CREATE CLASS CategoryHierarchyInterface INHERIT JObject
   METHOD jinit_CategoryHierarchyInterface_0()
   METHOD getLevel_0()
   METHOD getLevelString_0()
   METHOD getRoot_0()
   METHOD getParent_0()
   METHOD setLevel_1(l_level)
   METHOD setRoot_1(l_categoryInterface)
   METHOD setParent_1(l_categoryInterface)
ENDCLASS

CREATE CLASS CategoryHierarchyInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryHierarchyInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryHierarchyInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryHierarchyInterface_jstatics
   RETURN Self

METHOD jinit_CategoryHierarchyInterface_0() CLASS CategoryHierarchyInterface
   RETURN Self

    
METHOD getLevel_0() CLASS CategoryHierarchyInterface
   Break( JR_AbstractMethod( "getLevel" ) )
   RETURN NIL

    
METHOD getLevelString_0() CLASS CategoryHierarchyInterface
   Break( JR_AbstractMethod( "getLevelString" ) )
   RETURN NIL

    
METHOD getRoot_0() CLASS CategoryHierarchyInterface
   Break( JR_AbstractMethod( "getRoot" ) )
   RETURN NIL

    
METHOD getParent_0() CLASS CategoryHierarchyInterface
   Break( JR_AbstractMethod( "getParent" ) )
   RETURN NIL

    
METHOD setLevel_1(l_level) CLASS CategoryHierarchyInterface
   Break( JR_AbstractMethod( "setLevel" ) )
   RETURN NIL

    
METHOD setRoot_1(l_categoryInterface) CLASS CategoryHierarchyInterface
   Break( JR_AbstractMethod( "setRoot" ) )
   RETURN NIL

    
METHOD setParent_1(l_categoryInterface) CLASS CategoryHierarchyInterface
   Break( JR_AbstractMethod( "setParent" ) )
   RETURN NIL



