// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS Category INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_categoryHierarchyInterface
   VAR f_categoryPropertiesInterface
   VAR f_childCategoryVector
   VAR f_typeVector
   VAR f_PROPERTIES
   VAR f_CATEGORY
   METHOD initFields_Category()
   METHOD jifaces()
   METHOD jinit_Category_1(l_categoryPropertiesFactoryInterface)
   METHOD jinit_Category_2(l_categoryPropertiesFactoryInterface, l_level)
   METHOD jinit_Category_3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
   METHOD getKey_0()
   METHOD getRootFilePath_0()
   METHOD getFilePath_0()
   METHOD getWebAppPath_0()
   METHOD getPath_0()
   METHOD addChildProperty_1(l_categoryPropertiesInterface)
   METHOD addChild_1(l_categoryInterface)
   METHOD getChildNodes_0()
   METHOD removeChild_1(l_categoryInterface)
   METHOD removal_1(l_removalVector)
   METHOD removeDuplicateChild_1(l_categoryInterface)
   METHOD isLeaf_0()
   METHOD getProperties_0()
   METHOD setProperties_1(l_categoryPropertiesInterface)
   METHOD getHierarchy_0()
   METHOD setHierarchy_1(l_categoryHierarchyInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
   METHOD toHashMap_0()
   METHOD toVector_0()
   METHOD log_0()
ENDCLASS

CREATE CLASS Category_jstatics
   VAR f_NOT_ROOT INIT e"This is not the root so it has no file path."
   METHOD jclinit()
ENDCLASS

FUNCTION Category_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Category_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Category_jstatics
   RETURN Self

METHOD initFields_Category() CLASS Category
   Category_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_childCategoryVector := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_typeVector := BasicArrayListD():jinit_BasicArrayListD_0()
    ::f_PROPERTIES := 1
    ::f_CATEGORY := 0
   RETURN Self

METHOD jifaces() CLASS Category
   RETURN " CategoryInterface " + ::JObject:jifaces()

    
METHOD jinit_Category_1(l_categoryPropertiesFactoryInterface) CLASS Category
   ::JObject:jinit_JObject_0()
   ::initFields_Category()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_CONSTRUCTOR, Self, e"Category(CategoryPropertiesFactoryInterface)" )
        ENDIF
        Self:f_categoryPropertiesInterface := l_categoryPropertiesFactoryInterface:getInstance_0()
        Self:f_categoryHierarchyInterface := CategoryHierarchy():jinit_CategoryHierarchy_2( Self, Self )
        ::log_0()
   RETURN Self

    
METHOD jinit_Category_2(l_categoryPropertiesFactoryInterface, l_level) CLASS Category
   ::JObject:jinit_JObject_0()
   ::initFields_Category()
        Self:f_categoryPropertiesInterface := l_categoryPropertiesFactoryInterface:getInstance_0()
        Self:f_categoryHierarchyInterface := CategoryHierarchy():jinit_CategoryHierarchy_3( Self, Self, l_level )
        ::log_0()
   RETURN Self

    
METHOD jinit_Category_3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface) CLASS Category
   ::JObject:jinit_JObject_0()
   ::initFields_Category()
        Self:f_categoryPropertiesInterface := l_categoryPropertiesFactoryInterface:getInstance_0()
        Self:f_categoryHierarchyInterface := CategoryHierarchy():jinit_CategoryHierarchy_2( l_rootCategoryInterface, l_parentCategoryInterface )
        ::log_0()
   RETURN Self

    
METHOD getKey_0() CLASS Category
        RETURN Self:f_categoryPropertiesInterface:getKey_0()

    
METHOD getRootFilePath_0() CLASS Category
   LOCAL l_rootAbPath, l_categoryInterface, l_rootCategoryPropertiesInterface
        l_rootAbPath := AbPath():jinit_AbPath_2( Category_jcls():f_NOT_ROOT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_categoryInterface := Self:f_categoryHierarchyInterface:getRoot_0()
        IF l_categoryInterface:getProperties_0():isRoot_0()
            l_rootCategoryPropertiesInterface := l_categoryInterface:getProperties_0()
            l_rootAbPath := l_rootCategoryPropertiesInterface:getRootFilePath_0()
        ENDIF
        RETURN l_rootAbPath

    
METHOD getFilePath_0() CLASS Category
        RETURN AbPath():jinit_AbPath_2( ( ::getRootFilePath_0():toString_0() + ::getProperties_0():getPath_1( ::getHierarchy_0() ):toString_0() ), ::getProperties_0():getFileName_0() )

    
METHOD getWebAppPath_0() CLASS Category
   LOCAL l_categoryInterface
        l_categoryInterface := Self:f_categoryHierarchyInterface:getRoot_0()
        RETURN l_categoryInterface:getProperties_0():getWebAppPath_0()

    
METHOD getPath_0() CLASS Category
        RETURN Self:f_categoryPropertiesInterface:getPath_1( Self:f_categoryHierarchyInterface )

    
METHOD addChildProperty_1(l_categoryPropertiesInterface) CLASS Category
        Self:f_typeVector:add_1( Self:f_PROPERTIES )
        RETURN Self:f_childCategoryVector:add_1( l_categoryPropertiesInterface )

    
METHOD addChild_1(l_categoryInterface) CLASS Category
   LOCAL l_childCategoryHierarchyInterface
        ::removeDuplicateChild_1( l_categoryInterface )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            Self:f_logUtil:putF_3( e"adding", Self, e"addChild" )
        ENDIF
        l_childCategoryHierarchyInterface := l_categoryInterface:getHierarchy_0()
        l_childCategoryHierarchyInterface:setParent_1( Self )
        l_childCategoryHierarchyInterface:setRoot_1( ::getHierarchy_0():getRoot_0() )
        l_categoryInterface:setHierarchy_1( l_childCategoryHierarchyInterface )
        Self:f_typeVector:add_1( Self:f_CATEGORY )
        RETURN Self:f_childCategoryVector:add_1( l_categoryInterface )

    
METHOD getChildNodes_0() CLASS Category
        RETURN Self:f_childCategoryVector

    
METHOD removeChild_1(l_categoryInterface) CLASS Category
   LOCAL l_removalVector, l_bool_return, l_size, l_index, jvforN73840, l_anyType, l_currentCategoryInterface
        l_removalVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_bool_return := .F.
        l_size := Self:f_childCategoryVector:size_0()
        l_index := 0
        jvforN73840 := .T.
        DO WHILE IIF( jvforN73840, ( jvforN73840 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            IF ( JR_Eq( Self:f_CATEGORY, Self:f_typeVector:get_1( l_index ) ) )
                l_anyType := Self:f_childCategoryVector:get_1( l_index )
                l_currentCategoryInterface := l_anyType
                IF ( l_currentCategoryInterface:getProperties_0():getValue_0():compareTo_1( l_categoryInterface:getProperties_0():getValue_0() ) == 0 )
                    l_removalVector:add_1( l_currentCategoryInterface )
                    l_bool_return := .T.
                ENDIF
            ENDIF
        ENDDO
        ::removal_1( l_removalVector )
        RETURN l_bool_return

    
METHOD removal_1(l_removalVector) CLASS Category
   LOCAL l_removalSize, l_index, jvforN74345, l_anyType, l_objectIndex
        l_removalSize := l_removalVector:size_0()
        l_index := 0
        jvforN74345 := .T.
        DO WHILE IIF( jvforN74345, ( jvforN74345 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_removalSize ) )
            l_anyType := l_removalVector:get_1( l_index )
            l_objectIndex := Self:f_childCategoryVector:indexOf_1( l_anyType )
            Self:f_typeVector:remove_1( l_objectIndex )
            Self:f_childCategoryVector:remove_1( l_objectIndex )
        ENDDO
    RETURN NIL

    
METHOD removeDuplicateChild_1(l_categoryInterface) CLASS Category
   LOCAL l_removalVector, l_bool_return, l_size, l_index, jvforN74766, l_anyType, l_categoryPropertiesInterface, l_existingCategoryInterface
        l_removalVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_bool_return := .F.
        l_size := Self:f_childCategoryVector:size_0()
        l_index := 0
        jvforN74766 := .T.
        DO WHILE IIF( jvforN74766, ( jvforN74766 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := Self:f_childCategoryVector:get_1( l_index )
            IF ( JR_Eq( Self:f_PROPERTIES, Self:f_typeVector:get_1( l_index ) ) )
                l_categoryPropertiesInterface := l_anyType
                IF ( l_categoryInterface:getProperties_0():getValue_0():compareTo_1( l_categoryPropertiesInterface:getValue_0() ) == 0 )
                    l_removalVector:add_1( l_categoryPropertiesInterface )
                    l_bool_return := .T.
                    EXIT
                ENDIF
            ELSEIF ( JR_Eq( Self:f_CATEGORY, Self:f_typeVector:get_1( l_index ) ) )
                l_existingCategoryInterface := l_anyType
                l_categoryPropertiesInterface := l_existingCategoryInterface:getProperties_0()
                IF ( l_categoryInterface:getProperties_0():getValue_0():compareTo_1( l_categoryPropertiesInterface:getValue_0() ) == 0 )
                    l_removalVector:add_1( l_existingCategoryInterface )
                    l_bool_return := .T.
                    EXIT
                ENDIF
            ENDIF
        ENDDO
        ::removal_1( l_removalVector )
        RETURN l_bool_return

    
METHOD isLeaf_0() CLASS Category
        IF ( Self:f_childCategoryVector == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Category Error" ) ) )
        ENDIF
        IF ( Self:f_childCategoryVector:size_0() == 0 )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getProperties_0() CLASS Category
        RETURN Self:f_categoryPropertiesInterface

    
METHOD setProperties_1(l_categoryPropertiesInterface) CLASS Category
        Self:f_categoryPropertiesInterface := l_categoryPropertiesInterface
    RETURN NIL

    
METHOD getHierarchy_0() CLASS Category
        RETURN Self:f_categoryHierarchyInterface

    
METHOD setHierarchy_1(l_categoryHierarchyInterface) CLASS Category
        Self:f_categoryHierarchyInterface := l_categoryHierarchyInterface
    RETURN NIL

    
METHOD isValid_0() CLASS Category
   LOCAL l_size, l_index, jvforN75994, l_anyType, l_categoryPropertiesInterface, l_categoryInterface
        IF ( ! Self:f_categoryPropertiesInterface:isValid_0():booleanValue_0() )
            RETURN .F.
        ENDIF
        l_size := Self:f_childCategoryVector:size_0()
        l_index := 0
        jvforN75994 := .T.
        DO WHILE IIF( jvforN75994, ( jvforN75994 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := Self:f_childCategoryVector:get_1( l_index )
            IF ( JR_Eq( Self:f_PROPERTIES, Self:f_typeVector:get_1( l_index ) ) )
                l_categoryPropertiesInterface := l_anyType
                IF ( ! l_categoryPropertiesInterface:isValid_0():booleanValue_0() )
                    RETURN .F.
                ENDIF
            ELSEIF ( JR_Eq( Self:f_CATEGORY, Self:f_typeVector:get_1( l_index ) ) )
                l_categoryInterface := l_anyType
                IF ( ! l_categoryInterface:isValid_0():booleanValue_0() )
                    RETURN .F.
                ENDIF
            ENDIF
        ENDDO
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS Category
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS Category
        RETURN NIL

    
METHOD validationInfo_0() CLASS Category
        RETURN NIL

    
METHOD toHashMap_0() CLASS Category
   LOCAL l_categoryHashMap
        l_categoryHashMap := Self:f_categoryPropertiesInterface:toHashMap_0()
        RETURN l_categoryHashMap

    
METHOD toVector_0() CLASS Category
   LOCAL l_categoryVector
        l_categoryVector := Self:f_categoryPropertiesInterface:toVector_0()
        l_categoryVector:add_1( Self:f_childCategoryVector )
        RETURN l_categoryVector

    
METHOD log_0() CLASS Category
   LOCAL l_stringBuffer
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_CATEGORY )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Category Name: " )
            l_stringBuffer:append_1( Self:f_categoryPropertiesInterface:getValue_0() )
            l_stringBuffer:append_1( e"\nPath = " )
            l_stringBuffer:append_1( ::getPath_0():toString_0() )
            l_stringBuffer:append_1( e"\nFile Path: " )
            l_stringBuffer:append_1( ::getFilePath_0():toString_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"log()" )
        ENDIF
    RETURN NIL



