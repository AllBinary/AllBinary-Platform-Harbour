// Generated Code Do Not Modify
// package org.allbinary.business.category.hierarchy
#include "hbclass.ch"

CREATE CLASS CategoryHierarchy INHERIT JObject
   VAR f_rootCategoryInterface
   VAR f_parentCategoryInterface
   VAR f_level INIT 0
   METHOD initFields_CategoryHierarchy()
   METHOD jifaces()
   METHOD jinit_CategoryHierarchy_2(l_rootCategoryInterface, l_parentCategoryInterface)
   METHOD jinit_CategoryHierarchy_3_Catego_91aae082c9(l_rootCategoryInterface, l_parentCategoryInterface, l_level)
   METHOD jinit_CategoryHierarchy_3_Catego_018625af28(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap)
   METHOD getLevel_0()
   METHOD getLevelString_0()
   METHOD setLevel_1(l_level)
   METHOD setParent_1(l_categoryInterface)
   METHOD setRoot_1(l_categoryInterface)
   METHOD getRoot_0()
   METHOD getParent_0()
   METHOD jinit_CategoryHierarchy_3(a1, a2, a3)
ENDCLASS

CREATE CLASS CategoryHierarchy_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryHierarchy_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryHierarchy_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryHierarchy_jstatics
   RETURN Self

METHOD initFields_CategoryHierarchy() CLASS CategoryHierarchy
   CategoryHierarchy_jcls()
   RETURN Self

METHOD jifaces() CLASS CategoryHierarchy
   RETURN " CategoryHierarchyInterface " + ::JObject:jifaces()

    
METHOD jinit_CategoryHierarchy_2(l_rootCategoryInterface, l_parentCategoryInterface) CLASS CategoryHierarchy
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryHierarchy()
        Self:f_level := 0
        ::setRoot_1( l_rootCategoryInterface )
        ::setParent_1( l_parentCategoryInterface )
   RETURN Self

    
METHOD jinit_CategoryHierarchy_3_Catego_91aae082c9(l_rootCategoryInterface, l_parentCategoryInterface, l_level) CLASS CategoryHierarchy
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryHierarchy()
        Self:f_level := l_level
        ::setRoot_1( l_rootCategoryInterface )
        ::setParent_1( l_parentCategoryInterface )
   RETURN Self

    
METHOD jinit_CategoryHierarchy_3_Catego_018625af28(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap) CLASS CategoryHierarchy
   LOCAL l_levelString
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryHierarchy()
        l_levelString := StringUtil_jcls():getInstance_0():getNonNull_1( l_categoryPropertiesHashMap:get_1( CategoryData_jcls():getInstance_0():f_LEVEL ) )
        Self:f_level := Integer_jcls():valueOf_1( l_levelString ):intValue_0()
        ::setRoot_1( l_rootCategoryInterface )
        ::setParent_1( l_parentCategoryInterface )
   RETURN Self

    
METHOD getLevel_0() CLASS CategoryHierarchy
        RETURN Self:f_level

    
METHOD getLevelString_0() CLASS CategoryHierarchy
        RETURN Integer_jcls():toString_1( Self:f_level )

    
METHOD setLevel_1(l_level) CLASS CategoryHierarchy
        Self:f_level := l_level
    RETURN NIL

    
METHOD setParent_1(l_categoryInterface) CLASS CategoryHierarchy
        Self:f_parentCategoryInterface := l_categoryInterface
    RETURN NIL

    
METHOD setRoot_1(l_categoryInterface) CLASS CategoryHierarchy
        Self:f_rootCategoryInterface := l_categoryInterface
    RETURN NIL

    
METHOD getRoot_0() CLASS CategoryHierarchy
        RETURN Self:f_rootCategoryInterface

    
METHOD getParent_0() CLASS CategoryHierarchy
        RETURN Self:f_parentCategoryInterface


METHOD jinit_CategoryHierarchy_3(a1, a2, a3) CLASS CategoryHierarchy
    IF JR_IsA(a1, "CategoryInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsInt(a3)
        RETURN ::jinit_CategoryHierarchy_3_Catego_91aae082c9(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "CategoryInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsA(a3, "HashMap")
        RETURN ::jinit_CategoryHierarchy_3_Catego_018625af28(a1, a2, a3)
    ENDIF
    RETURN ::jinit_CategoryHierarchy_3_Catego_91aae082c9(a1, a2, a3)


