// Generated Code Do Not Modify
// package org.allbinary.logic.visual.theme
#include "hbclass.ch"

CREATE CLASS ThemeValidation INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_transformInfoInterface
   VAR f_styleValidationInterface
   VAR f_themeName
   VAR f_themePreviewImageName
   VAR f_webAppAbPath
   VAR f_categoryAbPath
   VAR f_fileAbPath
   METHOD initFields_ThemeValidation()
   METHOD jifaces()
   METHOD jinit_ThemeValidation_3(l_transformInfoInterface, l_cssStyleValidation, l_categoryThemePath)
   METHOD jinit_ThemeValidation_2_Transfor_aadfaee3e2(l_transformInfoInterface, l_hashMap)
   METHOD jinit_ThemeValidation_2_StoreThe_32826ecb42(l_storeThemeCategoryInterface, l_node)
   METHOD init_0()
   METHOD init_1(l_storeThemeCategoryInterface)
   METHOD getTransformInfoInterface_0()
   METHOD getName_0()
   METHOD getPreviewImageName_0()
   METHOD getPreviewImagePath_0()
   METHOD getPath_0()
   METHOD getCssStyleValidation_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getKey_0()
   METHOD toVector_0()
   METHOD toHashMap_0()
   METHOD toXmlNode_1(l_document)
   METHOD jinit_ThemeValidation_2(a1, a2)
ENDCLASS

CREATE CLASS ThemeValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThemeValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThemeValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThemeValidation_jstatics
   RETURN Self

METHOD initFields_ThemeValidation() CLASS ThemeValidation
   ThemeValidation_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ThemeValidation
   RETURN " ThemeInterface ValidationInterface DomNodeInterface CompositeTransformInfoInterface " + ::JObject:jifaces()

    
METHOD jinit_ThemeValidation_3(l_transformInfoInterface, l_cssStyleValidation, l_categoryThemePath) CLASS ThemeValidation
   LOCAL l_pathData, l_pathUtil
   ::JObject:jinit_JObject_0()
   ::initFields_ThemeValidation()
        Self:f_transformInfoInterface := l_transformInfoInterface
        l_pathData := AbPathData_jcls():getInstance_0()
        l_pathUtil := PathUtil_jcls():getInstance_0()
        Self:f_categoryAbPath := l_pathUtil:removeNameFromPath_1( l_categoryThemePath )
        Self:f_themeName := l_pathData:getNameFromPath_1( l_categoryThemePath )
        Self:f_styleValidationInterface := l_cssStyleValidation
        ::init_0()
   RETURN Self

    
METHOD jinit_ThemeValidation_2_Transfor_aadfaee3e2(l_transformInfoInterface, l_hashMap) CLASS ThemeValidation
   LOCAL l_categoryThemeAbPath, l_pathData, l_pathUtil, l_stringBuffer
   ::JObject:jinit_JObject_0()
   ::initFields_ThemeValidation()
        Self:f_transformInfoInterface := l_transformInfoInterface
        l_categoryThemeAbPath := AbPath():jinit_AbPath_2( l_hashMap:get_1( ThemeData_jcls():getInstance_0():f_PATH ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        l_pathData := AbPathData_jcls():getInstance_0()
        l_pathUtil := PathUtil_jcls():getInstance_0()
        Self:f_categoryAbPath := l_pathUtil:removeNameFromPath_1( l_categoryThemeAbPath:toString_0() )
        Self:f_themeName := l_pathData:getNameFromPath_1( l_categoryThemeAbPath:toString_0() )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"CategoryThemePath: " )
            l_stringBuffer:append_1( l_categoryThemeAbPath:toString_0() )
            l_stringBuffer:append_1( ( e" " + Chr( 38 ) + e" CategoryPath: " ) )
            l_stringBuffer:append_1( Self:f_categoryAbPath:toString_0() )
            l_stringBuffer:append_1( ( e" " + Chr( 38 ) + e" ThemeName: " ) )
            l_stringBuffer:append_1( Self:f_themeName )
            Self:f_logUtil:putF_3( e"Http Request Constructor", Self, l_stringBuffer:toString_0() )
        ENDIF
        ::init_0()
   RETURN Self

    
METHOD jinit_ThemeValidation_2_StoreThe_32826ecb42(l_storeThemeCategoryInterface, l_node) CLASS ThemeValidation
   LOCAL l_themeNameNode, l_valueNode, l_previewImageNameNode, l_previewImageNameValueNode
   ::JObject:jinit_JObject_0()
   ::initFields_ThemeValidation()
        Self:f_transformInfoInterface := l_storeThemeCategoryInterface:getTransformInfoInterface_0()
        Self:f_categoryAbPath := l_storeThemeCategoryInterface:getPath_0()
        l_themeNameNode := DomSearchHelper_jcls():getNode_2( ThemeData_jcls():getInstance_0():f_NAME, l_node:getChildNodes_0() )
        l_valueNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_VALUE, l_themeNameNode:getChildNodes_0() )
        Self:f_themeName := DomNodeHelper_jcls():getTextNodeValue_1( l_valueNode )
        l_previewImageNameNode := DomSearchHelper_jcls():getNode_2( ThemeData_jcls():getInstance_0():f_PREVIEW_IMAGE_NAME, l_node:getChildNodes_0() )
        l_previewImageNameValueNode := DomSearchHelper_jcls():getNode_2( DomData_jcls():f_VALUE, l_previewImageNameNode:getChildNodes_0() )
        Self:f_themePreviewImageName := DomNodeHelper_jcls():getTextNodeValue_1( l_previewImageNameValueNode )
        Self:f_webAppAbPath := l_storeThemeCategoryInterface:getWebAppPath_0()
        ::init_1( l_storeThemeCategoryInterface )
   RETURN Self

    
METHOD init_0() CLASS ThemeValidation
   LOCAL l_categoryFactoryInterface, l_categoryLoaderInterface, l_rootStoreThemeCategoryInterface
        l_categoryFactoryInterface := StoreThemeCategoryFactory():jinit_StoreThemeCategoryFactory_1( ::getTransformInfoInterface_0() )
        l_categoryLoaderInterface := CategoryLoaderFactory_jcls():getInstance_1( l_categoryFactoryInterface )
        l_rootStoreThemeCategoryInterface := l_categoryFactoryInterface:getRootInstance_0()
        ::init_1( l_rootStoreThemeCategoryInterface )
    RETURN NIL

    
METHOD init_1(l_storeThemeCategoryInterface) CLASS ThemeValidation
        Self:f_fileAbPath := AbPath():jinit_AbPath_2( ( l_storeThemeCategoryInterface:getRootFilePath_0():toString_0() + Self:f_categoryAbPath:toString_0() ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        Self:f_webAppAbPath := l_storeThemeCategoryInterface:getWebAppPath_0()
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS ThemeValidation
        RETURN Self:f_transformInfoInterface

    
METHOD getName_0() CLASS ThemeValidation
        RETURN Self:f_themeName

    
METHOD getPreviewImageName_0() CLASS ThemeValidation
        RETURN Self:f_themePreviewImageName

    
METHOD getPreviewImagePath_0() CLASS ThemeValidation
        RETURN ( Self:f_webAppAbPath:toString_0() + Self:f_categoryAbPath:toString_0() )

    
METHOD getPath_0() CLASS ThemeValidation
        RETURN Self:f_categoryAbPath:toString_0()

    
METHOD getCssStyleValidation_0() CLASS ThemeValidation
   LOCAL l_cssStyleFileAbPath, l_cryptFileReader, l_document
        IF ( Self:f_styleValidationInterface == NIL )
            l_cssStyleFileAbPath := AbPath():jinit_AbPath_2( Self:f_fileAbPath:toString_0(), ( ( Self:f_themeName + AbPathData_jcls():getInstance_0():f_EXTENSION_SEP ) + CategoryData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION ) )
            l_cryptFileReader := CryptFileReader():jinit_CryptFileReader_2( CategoryData_jcls():getInstance_0():f_UNCRYPTED_EXTENSION, CategoryData_jcls():getInstance_0():f_ENCRYPTED_EXTENSION )
            l_document := DomDocumentHelper_jcls():create_1( l_cryptFileReader:get_1( l_cssStyleFileAbPath ) )
            Self:f_styleValidationInterface := CssStyleValidation():jinit_CssStyleValidation_1( l_document )
        ENDIF
        RETURN Self:f_styleValidationInterface

    
METHOD isValid_0() CLASS ThemeValidation
   LOCAL l_isValid, jvrv, jvx := "", jvcN76458, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( Self:f_categoryAbPath:toString_0(), AbSqlData_jcls():f_MINSTRING, AbSqlData_jcls():f_MAXSTRING ) )
                l_isValid := .F.
            ENDIF
            IF ( ! StringValidationUtil_jcls():getInstance_0():isValidRequired_3( Self:f_themeName, AbSqlData_jcls():f_MINSTRING, AbSqlData_jcls():f_MAXSTRING ) )
                l_isValid := .F.
            ENDIF
            IF ( ! ::getCssStyleValidation_0():isValid_0():booleanValue_0() )
                l_isValid := .F.
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"End: " + JR_Str( l_isValid ) ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN76458
            IF ValType( jvcN76458 ) != "C"
                jvcN76458 := JR_Caught( jvcN76458 )
                IF JR_InstanceOf( jvcN76458, "Exception" )
                l_e := jvcN76458
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN76458 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS ThemeValidation
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN77306, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Theme Validation Error" )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN77306
            IF ValType( jvcN77306 ) != "C"
                jvcN77306 := JR_Caught( jvcN77306 )
                IF JR_InstanceOf( jvcN77306, "Exception" )
                l_e := jvcN77306
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN77306 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS ThemeValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ThemeValidation
        RETURN NIL

    
METHOD getKey_0() CLASS ThemeValidation
        RETURN ::getName_0()

    
METHOD toVector_0() CLASS ThemeValidation
   LOCAL l_vector
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_vector:add_1( ::getName_0() )
        l_vector:add_1( ::getPath_0() )
        l_vector:add_1( ::getPreviewImageName_0() )
        l_vector:add_1( ::getPreviewImagePath_0() )
        RETURN l_vector

    
METHOD toHashMap_0() CLASS ThemeValidation
   LOCAL l_themeData, l_hashMap
        l_themeData := ThemeData_jcls():getInstance_0()
        l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        l_hashMap:put_2( l_themeData:f_NAME, ::getName_0() )
        l_hashMap:put_2( l_themeData:f_PATH, ::getPath_0() )
        l_hashMap:put_2( l_themeData:f_PREVIEW_IMAGE_NAME, ::getPreviewImageName_0() )
        l_hashMap:put_2( l_themeData:f_PREVIEW_IMAGE_PATH, ::getPreviewImagePath_0() )
        RETURN l_hashMap

    
METHOD toXmlNode_1(l_document) CLASS ThemeValidation
   LOCAL l_node, l_domNodeInterface
        l_node := ModDomHelper_jcls():createNameValueNodes_3( l_document, ThemeData_jcls():getInstance_0():f_NAME, ::toHashMap_0() )
        l_domNodeInterface := ::getCssStyleValidation_0()
        l_node:appendChild_1( l_domNodeInterface:toXmlNode_1( l_document ) )
        RETURN l_node


METHOD jinit_ThemeValidation_2(a1, a2) CLASS ThemeValidation
    IF JR_IsA(a1, "TransformInfoInterface") .AND. JR_IsA(a2, "HashMap")
        RETURN ::jinit_ThemeValidation_2_Transfor_aadfaee3e2(a1, a2)
    ENDIF
    IF JR_IsA(a1, "StoreThemeCategoryInterface") .AND. JR_IsA(a2, "Node")
        RETURN ::jinit_ThemeValidation_2_StoreThe_32826ecb42(a1, a2)
    ENDIF
    RETURN ::jinit_ThemeValidation_2_Transfor_aadfaee3e2(a1, a2)


