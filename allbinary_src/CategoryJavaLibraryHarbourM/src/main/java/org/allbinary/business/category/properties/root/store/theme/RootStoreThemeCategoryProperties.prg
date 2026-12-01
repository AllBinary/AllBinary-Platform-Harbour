// Generated Code Do Not Modify
// package org.allbinary.business.category.properties.root.store.theme
#include "hbclass.ch"

CREATE CLASS RootStoreThemeCategoryProperties INHERIT RootStoreCategoryProperties
   MESSAGE initFields_RootStoreThemeCategoryProperties METHOD jm1()
   MESSAGE jinit_RootStoreThemeCategoryProperties_1 METHOD jm2(l_transformInfoInterface)
   MESSAGE jinit_RootStoreThemeCategoryProp_2b988c9e3f METHOD jm3(l_transformInfoInterface, l_abPath)
   MESSAGE jinit_RootStoreThemeCategoryProp_5f257a229b METHOD jm4(l_transformInfoInterface, l_node)
   MESSAGE jinit_RootStoreThemeCategoryProp_48eb8dc235 METHOD jm5(l_transformInfoInterface, l_categoryPropertiesHashMap)
   METHOD initPath_0()
   MESSAGE jinit_RootStoreThemeCategoryProperties_2 METHOD jm6(a1, a2)
ENDCLASS

CREATE CLASS RootStoreThemeCategoryProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RootStoreThemeCategoryProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RootStoreThemeCategoryProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RootStoreThemeCategoryProperties_jstatics
   RETURN Self

METHOD jm1() CLASS RootStoreThemeCategoryProperties
   RootStoreThemeCategoryProperties_jcls()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface) CLASS RootStoreThemeCategoryProperties
        ::RootStoreCategoryProperties:jinit_RootStoreCategoryProperties_1( l_transformInfoInterface )
        ::initFields_RootStoreThemeCategoryProperties()
   RETURN Self

    
METHOD jm3(l_transformInfoInterface, l_abPath) CLASS RootStoreThemeCategoryProperties
        ::RootStoreCategoryProperties:jinit_RootStoreCategoryProperties_2( l_transformInfoInterface, l_abPath )
        ::initFields_RootStoreThemeCategoryProperties()
   RETURN Self

    
METHOD jm4(l_transformInfoInterface, l_node) CLASS RootStoreThemeCategoryProperties
        ::RootStoreCategoryProperties:jinit_RootStoreCategoryProperties_2( l_transformInfoInterface, l_node )
        ::initFields_RootStoreThemeCategoryProperties()
   RETURN Self

    
METHOD jm5(l_transformInfoInterface, l_categoryPropertiesHashMap) CLASS RootStoreThemeCategoryProperties
        ::RootStoreCategoryProperties:jinit_RootStoreCategoryProperties_2( l_transformInfoInterface, l_categoryPropertiesHashMap )
        ::initFields_RootStoreThemeCategoryProperties()
   RETURN Self

    
METHOD initPath_0() CLASS RootStoreThemeCategoryProperties
   LOCAL l_transformInfoHttpStoreInterface, l_storeFrontInterface, l_stringBuffer, l_abPath, l_httpServletRequest
        l_transformInfoHttpStoreInterface := Self:f_transformInfoInterface
        l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_transformInfoHttpStoreInterface:getStoreName_0() )
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        l_stringBuffer:append_1( l_storeFrontInterface:getName_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_THEMEPATH )
        l_abPath := AbPath():jinit_AbPath_2( l_stringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_httpServletRequest := l_transformInfoHttpStoreInterface:getPageContext_0():getRequest_0()
        Self:f_webAppAbPath := AbPath():jinit_AbPath_2( ( JR_Str( l_httpServletRequest:getContextPath_0() ) + l_abPath:toString_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::setRootFilePath_1( AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getMainPath_0() + l_abPath:toString_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
    RETURN NIL


METHOD jm6(a1, a2) CLASS RootStoreThemeCategoryProperties
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "AbPath")
        RETURN ::jinit_RootStoreThemeCategoryProp_2b988c9e3f(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "Node")
        RETURN ::jinit_RootStoreThemeCategoryProp_5f257a229b(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "HashMap")
        RETURN ::jinit_RootStoreThemeCategoryProp_48eb8dc235(a1, a2)
    ENDIF
    RETURN ::jinit_RootStoreThemeCategoryProp_2b988c9e3f(a1, a2)


