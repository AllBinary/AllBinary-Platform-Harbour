// Generated Code Do Not Modify
// package org.allbinary.business.category.properties
#include "hbclass.ch"

CREATE CLASS CategoryProperties INHERIT JObject
   VAR f_logUtil
   VAR f_category
   METHOD initFields_CategoryProperties()
   METHOD jifaces()
   METHOD jinit_CategoryProperties_1_String(l_name)
   METHOD jinit_CategoryProperties_1_Node(l_node)
   METHOD jinit_CategoryProperties_1_HashMap(l_categoryPropertiesHashMap)
   METHOD isRealRoot_0()
   METHOD isRoot_0()
   METHOD getKey_0()
   METHOD getValue_0()
   METHOD getPath_1(l_categoryHierarchyInterface)
   METHOD getFileName_0()
   METHOD getWebAppPath_0()
   METHOD setValue_1(l_value)
   METHOD isValid_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD jinit_CategoryProperties_1(a1)
ENDCLASS

CREATE CLASS CategoryProperties_jstatics
   VAR f_MAXDEPTH INIT 100
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryProperties_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryProperties_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryProperties_jstatics
   RETURN Self

METHOD initFields_CategoryProperties() CLASS CategoryProperties
   CategoryProperties_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CategoryProperties
   RETURN " CategoryPropertiesInterface " + ::JObject:jifaces()

    
METHOD jinit_CategoryProperties_1_String(l_name) CLASS CategoryProperties
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryProperties()
        Self:f_category := l_name
   RETURN Self

    
METHOD jinit_CategoryProperties_1_Node(l_node) CLASS CategoryProperties
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryProperties()
        Self:f_category := CategoryUtil_jcls():getNameFromNode_1( l_node )
   RETURN Self

    
METHOD jinit_CategoryProperties_1_HashMap(l_categoryPropertiesHashMap) CLASS CategoryProperties
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryProperties()
        Self:f_category := String_jcls():newString_1( l_categoryPropertiesHashMap:get_1( CategoryData_jcls():getInstance_0():f_NAME ) )
   RETURN Self

    
METHOD isRealRoot_0() CLASS CategoryProperties
        RETURN .F.

    
METHOD isRoot_0() CLASS CategoryProperties
        RETURN .F.

    
METHOD getKey_0() CLASS CategoryProperties
        RETURN ::getValue_0()

    
METHOD getValue_0() CLASS CategoryProperties
        RETURN Self:f_category

    
METHOD getPath_1(l_categoryHierarchyInterface) CLASS CategoryProperties
   LOCAL l_abPathData, l_pathStringBuffer, l_list, l_nextParentCategoryInterface, l_depthIndex, l_size, l_index, jvforN72468
        l_abPathData := AbPathData_jcls():getInstance_0()
        l_pathStringBuffer := StringMaker():jinit_StringMaker_0()
        l_list := BasicArrayListD():jinit_BasicArrayListD_0()
        l_nextParentCategoryInterface := l_categoryHierarchyInterface:getParent_0()
        IF ( ! JR_Eq( Self, l_nextParentCategoryInterface:getProperties_0() ) )
            l_depthIndex := 0
            DO WHILE ( l_nextParentCategoryInterface != NIL )
                IF l_nextParentCategoryInterface:getProperties_0():isRealRoot_0()
                    EXIT
                ENDIF
                IF l_nextParentCategoryInterface:getProperties_0():isRoot_0()
                    l_list:addAt_2( 0, l_nextParentCategoryInterface:getPath_0():toString_0() )
                ELSE
                    l_pathStringBuffer:delete_2( 0, l_pathStringBuffer:length_0() )
                    l_list:addAt_2( 0, l_pathStringBuffer:append_1( l_abPathData:f_SEPARATOR ):append_1( l_nextParentCategoryInterface:getProperties_0():getValue_0() ):toString_0() )
                ENDIF
                IF ( JR_Eq( l_nextParentCategoryInterface, l_nextParentCategoryInterface:getHierarchy_0():getParent_0() ) )
                    EXIT
                ENDIF
                l_nextParentCategoryInterface := l_nextParentCategoryInterface:getHierarchy_0():getParent_0()
                l_depthIndex++
                IF ( l_depthIndex > CategoryProperties_jcls():f_MAXDEPTH )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"Probably Major Error" ) ) )
                ENDIF
            ENDDO
        ENDIF
        l_pathStringBuffer:delete_2( 0, l_pathStringBuffer:length_0() )
        l_pathStringBuffer:append_1( l_abPathData:f_SEPARATOR ):append_1( ::getValue_0() )
        l_size := l_list:size_0()
        l_index := 0
        jvforN72468 := .T.
        DO WHILE IIF( jvforN72468, ( jvforN72468 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_pathStringBuffer:append_1( l_list:get_1( l_index ) )
        ENDDO
        l_pathStringBuffer:append_1( l_abPathData:f_SEPARATOR )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( ( e"path = " + l_pathStringBuffer:toString_0() ), Self, e"getPath" )
        ENDIF
        RETURN AbPath():jinit_AbPath_2( l_pathStringBuffer:toString_0(), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )

    
METHOD getFileName_0() CLASS CategoryProperties
        RETURN ( ( JR_Str( ::getValue_0() ) + AbPathData_jcls():getInstance_0():f_EXTENSION_SEP ) + CategoryData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION )

    
METHOD getWebAppPath_0() CLASS CategoryProperties
        Break( JR_Throwable( Exception():jinit_Exception_1( e"Not Root" ) ) )

    
METHOD setValue_1(l_value) CLASS CategoryProperties
        Self:f_category := l_value
    RETURN NIL

    
METHOD isValid_0() CLASS CategoryProperties
   LOCAL l_returnBoolean
        l_returnBoolean := .F.
        IF StringValidationUtil_jcls():getInstance_0():isValidRequired_3( Self:f_category, 1, AbSqlData_jcls():f_MAXSTRING )
            l_returnBoolean := .T.
        ENDIF
        RETURN l_returnBoolean

    
METHOD toHashMap_0() CLASS CategoryProperties
   LOCAL l_categoryHashMap
        l_categoryHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_categoryHashMap:put_2( CategoryData_jcls():getInstance_0():f_NAME, Self:f_category )
        RETURN l_categoryHashMap

    
METHOD toVector_0() CLASS CategoryProperties
   LOCAL l_categoryVector
        l_categoryVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_categoryVector:add_1( Self:f_category )
        RETURN l_categoryVector

    
METHOD toValidationInfoDoc_0() CLASS CategoryProperties
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS CategoryProperties
        RETURN NIL

    
METHOD validationInfo_0() CLASS CategoryProperties
        RETURN NIL


METHOD jinit_CategoryProperties_1(a1) CLASS CategoryProperties
    IF JR_IsStr(a1)
        RETURN ::jinit_CategoryProperties_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_CategoryProperties_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_CategoryProperties_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_CategoryProperties_1_String(a1)


