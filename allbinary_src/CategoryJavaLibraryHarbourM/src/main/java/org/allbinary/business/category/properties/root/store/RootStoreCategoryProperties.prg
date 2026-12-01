// Generated Code Do Not Modify
// package org.allbinary.business.category.properties.root.store
#include "hbclass.ch"

CREATE CLASS RootStoreCategoryProperties INHERIT JObject
   VAR f_logUtil
   VAR f_pathData
   VAR f_fileAbPath
   VAR f_abPath
   VAR f_category
   VAR f_isRealRoot INIT .F.
   VAR f_webAppAbPath
   VAR f_transformInfoInterface
   MESSAGE initFields_RootStoreCategoryProperties METHOD jm1()
   METHOD jifaces()
   METHOD jinit_RootStoreCategoryProperties_1(l_transformInfoInterface)
   MESSAGE jinit_RootStoreCategoryPropertie_6acc836f20 METHOD jm2(l_transformInfoInterface, l_categoryAbPath)
   MESSAGE jinit_RootStoreCategoryPropertie_7e1d01b7bc METHOD jm3(l_transformInfoInterface, l_node)
   MESSAGE jinit_RootStoreCategoryPropertie_f036710d74 METHOD jm4(l_transformInfoInterface, l_categoryPropertiesHashMap)
   METHOD initPath_0()
   METHOD isRealRoot_0()
   METHOD isRoot_0()
   METHOD getKey_0()
   METHOD setPath_1(l_path)
   METHOD setRootFilePath_1(l_value)
   METHOD getRootFilePath_0()
   METHOD getValue_0()
   METHOD getWebAppPath_0()
   METHOD getPath_1(l_categoryHierarchyInterface)
   METHOD getFileName_0()
   METHOD setValue_1(l_value)
   METHOD isValid_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD log_0()
   METHOD jinit_RootStoreCategoryProperties_2(a1, a2)
ENDCLASS

CREATE CLASS RootStoreCategoryProperties_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RootStoreCategoryProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RootStoreCategoryProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RootStoreCategoryProperties_jstatics
   RETURN Self

METHOD jm1() CLASS RootStoreCategoryProperties
   RootStoreCategoryProperties_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_pathData := AbPathData_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS RootStoreCategoryProperties
   RETURN " RootCategoryPropertiesInterface CategoryPropertiesInterface " + ::JObject:jifaces()

    
METHOD jinit_RootStoreCategoryProperties_1(l_transformInfoInterface) CLASS RootStoreCategoryProperties
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreCategoryProperties()
        Self:f_transformInfoInterface := l_transformInfoInterface
        Self:f_abPath := AbPath_jcls():createAbPath_0()
        Self:f_category := CategoryData_jcls():getInstance_0():f_ROOTCATEGORY
        Self:f_isRealRoot := .T.
        ::initPath_0()
        ::log_0()
   RETURN Self

    
METHOD jm2(l_transformInfoInterface, l_categoryAbPath) CLASS RootStoreCategoryProperties
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreCategoryProperties()
        Self:f_transformInfoInterface := l_transformInfoInterface
        Self:f_abPath := l_categoryAbPath
        Self:f_category := Self:f_pathData:getNameFromPath_1( l_categoryAbPath:toString_0() )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_category )
            Self:f_isRealRoot := .T.
            Self:f_category := CategoryData_jcls():getInstance_0():f_ROOTCATEGORY
        ENDIF
        ::initPath_0()
        ::log_0()
   RETURN Self

    
METHOD jm3(l_transformInfoInterface, l_node) CLASS RootStoreCategoryProperties
   LOCAL l_categoryPath
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreCategoryProperties()
        Self:f_transformInfoInterface := l_transformInfoInterface
        l_categoryPath := CategoryUtil_jcls():getNameFromNode_1( l_node )
        Self:f_abPath := AbPath():jinit_AbPath_2( l_categoryPath, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        Self:f_category := Self:f_pathData:getNameFromPath_1( l_categoryPath )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_category )
            Self:f_isRealRoot := .T.
            Self:f_category := CategoryData_jcls():getInstance_0():f_ROOTCATEGORY
        ENDIF
        ::initPath_0()
        ::log_0()
   RETURN Self

    
METHOD jm4(l_transformInfoInterface, l_categoryPropertiesHashMap) CLASS RootStoreCategoryProperties
   LOCAL l_categoryPath
   ::JObject:jinit_JObject_0()
   ::initFields_RootStoreCategoryProperties()
        Self:f_transformInfoInterface := l_transformInfoInterface
        l_categoryPath := String_jcls():newString_1( l_categoryPropertiesHashMap:get_1( CategoryData_jcls():getInstance_0():f_NAME ) )
        Self:f_abPath := AbPath():jinit_AbPath_2( l_categoryPath, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        Self:f_category := Self:f_pathData:getNameFromPath_1( l_categoryPath )
        IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_category )
            Self:f_isRealRoot := .T.
            Self:f_category := CategoryData_jcls():getInstance_0():f_ROOTCATEGORY
        ENDIF
        ::initPath_0()
        ::log_0()
   RETURN Self

    
METHOD initPath_0() CLASS RootStoreCategoryProperties
   LOCAL l_transformInfoHttpStoreInterface, l_storeFrontInterface, l_postPath, l_httpServletRequest
        l_transformInfoHttpStoreInterface := Self:f_transformInfoInterface
        l_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_transformInfoHttpStoreInterface:getStoreName_0() )
        l_postPath := ( l_storeFrontInterface:getCurrentHostNamePath_0() + l_storeFrontInterface:getCategoryPath_0() )
        l_httpServletRequest := l_transformInfoHttpStoreInterface:getPageContext_0():getRequest_0()
        Self:f_webAppAbPath := AbPath():jinit_AbPath_2( ( JR_Str( l_httpServletRequest:getContextPath_0() ) + l_postPath ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::setRootFilePath_1( AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getMainPath_0() + l_postPath ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING ) )
    RETURN NIL

    
METHOD isRealRoot_0() CLASS RootStoreCategoryProperties
        RETURN Self:f_isRealRoot

    
METHOD isRoot_0() CLASS RootStoreCategoryProperties
        RETURN .T.

    
METHOD getKey_0() CLASS RootStoreCategoryProperties
        RETURN ::getValue_0()

    
METHOD setPath_1(l_path) CLASS RootStoreCategoryProperties
        Self:f_abPath := l_path
    RETURN NIL

    
METHOD setRootFilePath_1(l_value) CLASS RootStoreCategoryProperties
        Self:f_fileAbPath := l_value
    RETURN NIL

    
METHOD getRootFilePath_0() CLASS RootStoreCategoryProperties
        RETURN Self:f_fileAbPath

    
METHOD getValue_0() CLASS RootStoreCategoryProperties
        RETURN Self:f_category

    
METHOD getWebAppPath_0() CLASS RootStoreCategoryProperties
        RETURN Self:f_webAppAbPath

    
METHOD getPath_1(l_categoryHierarchyInterface) CLASS RootStoreCategoryProperties
        RETURN Self:f_abPath

    
METHOD getFileName_0() CLASS RootStoreCategoryProperties
        RETURN ( ( JR_Str( ::getValue_0() ) + AbPathData_jcls():getInstance_0():f_EXTENSION_SEP ) + CategoryData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION )

    
METHOD setValue_1(l_value) CLASS RootStoreCategoryProperties
        Self:f_category := l_value
    RETURN NIL

    
METHOD isValid_0() CLASS RootStoreCategoryProperties
        RETURN .T.

    
METHOD toHashMap_0() CLASS RootStoreCategoryProperties
   LOCAL l_categoryHashMap
        l_categoryHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_categoryHashMap:put_2( CategoryData_jcls():getInstance_0():f_NAME, ::getValue_0() )
        RETURN l_categoryHashMap

    
METHOD toVector_0() CLASS RootStoreCategoryProperties
   LOCAL l_categoryVector
        l_categoryVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_categoryVector:add_1( ::getValue_0() )
        RETURN l_categoryVector

    
METHOD toValidationInfoDoc_0() CLASS RootStoreCategoryProperties
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS RootStoreCategoryProperties
        RETURN NIL

    
METHOD validationInfo_0() CLASS RootStoreCategoryProperties
        RETURN NIL

    
METHOD log_0() CLASS RootStoreCategoryProperties
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( StringMaker():jinit_StringMaker_0():append_1( e"filePath = " ):append_1( Self:f_fileAbPath:toString_0() ):append_1( e"\npath = " ):append_1( Self:f_abPath:toString_0() ):append_1( e"\ncategory = " ):append_1( Self:f_category ):toString_0(), Self, e"log()" )
        ENDIF
    RETURN NIL


METHOD jinit_RootStoreCategoryProperties_2(a1, a2) CLASS RootStoreCategoryProperties
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "AbPath")
        RETURN ::jinit_RootStoreCategoryPropertie_6acc836f20(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "Node")
        RETURN ::jinit_RootStoreCategoryPropertie_7e1d01b7bc(a1, a2)
    ENDIF
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "HashMap")
        RETURN ::jinit_RootStoreCategoryPropertie_f036710d74(a1, a2)
    ENDIF
    RETURN ::jinit_RootStoreCategoryPropertie_6acc836f20(a1, a2)


