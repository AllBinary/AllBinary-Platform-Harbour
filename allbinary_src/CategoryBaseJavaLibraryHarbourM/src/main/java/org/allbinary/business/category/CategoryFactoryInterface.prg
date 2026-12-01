// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS CategoryFactoryInterface INHERIT JObject
   METHOD jinit_CategoryFactoryInterface_0()
   METHOD getRootInstance_0()
   METHOD getRootInstance_1(l_categoryPath)
   METHOD getRootInstanceFromNode_1(l_node)
   MESSAGE getInstance_3_CategoryInterface__94bf68975e METHOD jm1(l_rootCategoryInterface, l_parentCategoryInterface, l_name)
   MESSAGE getInstance_3_CategoryInterface__ce12d6548f METHOD jm2(l_rootCategoryInterface, l_parentCategoryInterface, l_node)
   MESSAGE getInstance_3_CategoryInterface__00c766dbc1 METHOD jm3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap)
   METHOD getInstance_3(a1, a2, a3)
ENDCLASS

CREATE CLASS CategoryFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryFactoryInterface_jstatics
   RETURN Self

METHOD jinit_CategoryFactoryInterface_0() CLASS CategoryFactoryInterface
   RETURN Self

    
METHOD getRootInstance_0() CLASS CategoryFactoryInterface
   Break( JR_AbstractMethod( "getRootInstance" ) )
   RETURN NIL

    
METHOD getRootInstance_1(l_categoryPath) CLASS CategoryFactoryInterface
   Break( JR_AbstractMethod( "getRootInstance" ) )
   RETURN NIL

    
METHOD getRootInstanceFromNode_1(l_node) CLASS CategoryFactoryInterface
   Break( JR_AbstractMethod( "getRootInstanceFromNode" ) )
   RETURN NIL

    
METHOD jm1(l_rootCategoryInterface, l_parentCategoryInterface, l_name) CLASS CategoryFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD jm2(l_rootCategoryInterface, l_parentCategoryInterface, l_node) CLASS CategoryFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL

    
METHOD jm3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap) CLASS CategoryFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL


METHOD getInstance_3(a1, a2, a3) CLASS CategoryFactoryInterface
    IF JR_IsA(a1, "CategoryInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsStr(a3)
        RETURN ::getInstance_3_CategoryInterface__94bf68975e(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "CategoryInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsA(a3, "Node")
        RETURN ::getInstance_3_CategoryInterface__ce12d6548f(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "CategoryInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsA(a3, "HashMap")
        RETURN ::getInstance_3_CategoryInterface__00c766dbc1(a1, a2, a3)
    ENDIF
    RETURN ::getInstance_3_CategoryInterface__94bf68975e(a1, a2, a3)


