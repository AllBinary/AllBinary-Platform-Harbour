// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS StoreThemeCategory INHERIT Category
   VAR f_transformInfoInterface
   VAR f_themeVector
   METHOD initFields_StoreThemeCategory()
   METHOD jifaces()
   METHOD jinit_StoreThemeCategory_3(l_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level)
   METHOD jinit_StoreThemeCategory_4_Trans_318ffe53ce(l_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
   METHOD jinit_StoreThemeCategory_4_Trans_1bc0923da7(l_transformInfoInterface, l_node, l_categoryPropertiesFactoryInterface, l_level)
   METHOD jinit_StoreThemeCategory_5(l_transformInfoInterface, l_node, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
   METHOD getTransformInfoInterface_0()
   METHOD addThemes_1(l_node)
   METHOD addTheme_1(l_themeValidation)
   METHOD getThemes_0()
   METHOD isValid_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD jinit_StoreThemeCategory_4(a1, a2, a3, a4)
ENDCLASS

CREATE CLASS StoreThemeCategory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreThemeCategory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreThemeCategory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreThemeCategory_jstatics
   RETURN Self

METHOD initFields_StoreThemeCategory() CLASS StoreThemeCategory
   StoreThemeCategory_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreThemeCategory
   RETURN " StoreThemeCategoryInterface " + ::Category:jifaces()

    
METHOD jinit_StoreThemeCategory_3(l_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level) CLASS StoreThemeCategory
        ::Category:jinit_Category_2( l_categoryPropertiesFactoryInterface, l_level )
        ::initFields_StoreThemeCategory()
        Self:f_transformInfoInterface := l_transformInfoInterface
        Self:f_themeVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_StoreThemeCategory_4_Trans_318ffe53ce(l_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface) CLASS StoreThemeCategory
        ::Category:jinit_Category_3( l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface )
        ::initFields_StoreThemeCategory()
        Self:f_transformInfoInterface := l_transformInfoInterface
        Self:f_themeVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_StoreThemeCategory_4_Trans_1bc0923da7(l_transformInfoInterface, l_node, l_categoryPropertiesFactoryInterface, l_level) CLASS StoreThemeCategory
        ::Category:jinit_Category_2( l_categoryPropertiesFactoryInterface, l_level )
        ::initFields_StoreThemeCategory()
        Self:f_transformInfoInterface := l_transformInfoInterface
        Self:f_themeVector := BasicArrayListD():jinit_BasicArrayListD_0()
        ::addThemes_1( l_node )
   RETURN Self

    
METHOD jinit_StoreThemeCategory_5(l_transformInfoInterface, l_node, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface) CLASS StoreThemeCategory
        ::Category:jinit_Category_3( l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface )
        ::initFields_StoreThemeCategory()
        Self:f_transformInfoInterface := l_transformInfoInterface
        Self:f_themeVector := BasicArrayListD():jinit_BasicArrayListD_0()
        ::addThemes_1( l_node )
   RETURN Self

    
METHOD getTransformInfoInterface_0() CLASS StoreThemeCategory
        RETURN Self:f_transformInfoInterface

    
METHOD addThemes_1(l_node) CLASS StoreThemeCategory
   LOCAL l_themesNode, l_nodeList, l_index, jvforN71287, l_themeNode
        l_themesNode := DomSearchHelper_jcls():getNode_2( ThemesData_jcls():getInstance_0():f_NAME, l_node:getChildNodes_0() )
        l_nodeList := l_themesNode:getChildNodes_0()
        l_index := 0
        jvforN71287 := .T.
        DO WHILE IIF( jvforN71287, ( jvforN71287 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_themeNode := l_nodeList:item_1( l_index )
            IF ( l_themeNode:getNodeName_0():compareTo_1( ThemeData_jcls():getInstance_0():f_NAME ) == 0 )
                Self:f_themeVector:add_1( ThemeValidation():jinit_ThemeValidation_2( Self, l_themeNode ) )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD addTheme_1(l_themeValidation) CLASS StoreThemeCategory
        Self:f_themeVector:add_1( l_themeValidation )
    RETURN NIL

    
METHOD getThemes_0() CLASS StoreThemeCategory
        RETURN Self:f_themeVector

    
METHOD isValid_0() CLASS StoreThemeCategory
        IF ( ! ::Category:isValid_0():booleanValue_0() )
            RETURN .F.
        ENDIF
        RETURN .T.

    
METHOD toHashMap_0() CLASS StoreThemeCategory
   LOCAL l_categoryHashMap
        l_categoryHashMap := ::Category:toHashMap_0()
        l_categoryHashMap:put_2( ThemesData_jcls():getInstance_0():f_NAME, Self:f_themeVector )
        RETURN l_categoryHashMap

    
METHOD toVector_0() CLASS StoreThemeCategory
   LOCAL l_categoryVector
        l_categoryVector := ::Category:toVector_0()
        RETURN l_categoryVector


METHOD jinit_StoreThemeCategory_4(a1, a2, a3, a4) CLASS StoreThemeCategory
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "Node") .AND. JR_IsA(a3, "CategoryPropertiesFactoryInterface") .AND. JR_IsInt(a4)
        RETURN ::jinit_StoreThemeCategory_4_Trans_1bc0923da7(a1, a2, a3, a4)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "CategoryInterface") .AND. JR_IsA(a3, "CategoryInterface") .AND. JR_IsA(a4, "CategoryPropertiesFactoryInterface")
        RETURN ::jinit_StoreThemeCategory_4_Trans_318ffe53ce(a1, a2, a3, a4)
    ENDIF
    RETURN ::jinit_StoreThemeCategory_4_Trans_1bc0923da7(a1, a2, a3, a4)


