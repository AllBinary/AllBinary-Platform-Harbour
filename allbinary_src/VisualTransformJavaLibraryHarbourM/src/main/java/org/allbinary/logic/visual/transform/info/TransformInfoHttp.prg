// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttp INHERIT TransformInfo
   VAR f_logUtil
   VAR f_abContext
   METHOD initFields_TransformInfoHttp()
   METHOD jifaces()
   METHOD jinit_TransformInfoHttp_3_HashMa_42a9987e25(l_propertiesHashMap, l_pageContext, l_crud)
   METHOD jinit_TransformInfoHttp_3_HttpSe_a2e4bdb855(l_request, l_propertiesHashMap, l_pageContext)
   METHOD jinit_TransformInfoHttp_3_HashMa_4b635c05cb(l_databaseHashMap, l_propertiesHashMap, l_pageContext)
   METHOD jinit_TransformInfoHttp_2(l_propertiesHashMap, l_pageContext)
   METHOD jinit_TransformInfoHttp_1(l_parentViewOfThisTransformInfoInterface)
   METHOD set_1(l_hashMap)
   METHOD getWeblisketSession_0()
   METHOD getPageContext_0()
   METHOD getPropertiesHashMap_0()
   METHOD getTemplateFilePath_0()
   METHOD getObjectConfigFilePath_0()
   METHOD getDataFilePath_0()
   METHOD jinit_TransformInfoHttp_3(a1, a2, a3)
ENDCLASS

CREATE CLASS TransformInfoHttp_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHttp_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttp_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttp_jstatics
   RETURN Self

METHOD initFields_TransformInfoHttp() CLASS TransformInfoHttp
   TransformInfoHttp_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformInfoHttp
   RETURN " TransformInfoHttpInterface " + ::TransformInfo:jifaces()

    
METHOD jinit_TransformInfoHttp_3_HashMa_42a9987e25(l_propertiesHashMap, l_pageContext, l_crud) CLASS TransformInfoHttp
        ::TransformInfo:jinit_TransformInfo_0(  )
        ::initFields_TransformInfoHttp()
        Self:f_abContext := AbContext():jinit_AbContext_2( l_propertiesHashMap, l_pageContext )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_propertiesHashMap:toString_0() ), Self, e"Constructor(HashMap, PageContext, boolean)" )
        ENDIF
        ::override_1( l_propertiesHashMap )
   RETURN Self

    
METHOD jinit_TransformInfoHttp_3_HttpSe_a2e4bdb855(l_request, l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttp
        ::TransformInfo:jinit_TransformInfo_0(  )
        ::initFields_TransformInfoHttp()
        Self:f_abContext := AbContext():jinit_AbContext_2( l_propertiesHashMap, l_pageContext )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_propertiesHashMap:toString_0() ), Self, e"Constructor(HttpServletRequest, HashMap, PageContext)" )
        ENDIF
        ::set_1( RequestParams():jinit_RequestParams_1( l_request ):toHashMap_0() )
        ::override_1( l_propertiesHashMap )
   RETURN Self

    
METHOD jinit_TransformInfoHttp_3_HashMa_4b635c05cb(l_databaseHashMap, l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttp
        ::TransformInfo:jinit_TransformInfo_0(  )
        ::initFields_TransformInfoHttp()
        Self:f_abContext := AbContext():jinit_AbContext_2( l_propertiesHashMap, l_pageContext )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_propertiesHashMap:toString_0() ), Self, e"Constructor(HashMap, HashMap, PageContext)" )
        ENDIF
        ::set_1( l_databaseHashMap )
   RETURN Self

    
METHOD jinit_TransformInfoHttp_2(l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttp
        ::TransformInfo:jinit_TransformInfo_0(  )
        ::initFields_TransformInfoHttp()
        Self:f_abContext := AbContext():jinit_AbContext_2( l_propertiesHashMap, l_pageContext )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_propertiesHashMap:toString_0() ), Self, e"Constructor(HashMap, PageContext)" )
        ENDIF
        ::set_1( l_propertiesHashMap )
   RETURN Self

    
METHOD jinit_TransformInfoHttp_1(l_parentViewOfThisTransformInfoInterface) CLASS TransformInfoHttp
        ::TransformInfo:jinit_TransformInfo_0(  )
        ::initFields_TransformInfoHttp()
        Self:f_abContext := AbContext():jinit_AbContext_2( l_parentViewOfThisTransformInfoInterface:getPropertiesHashMap_0(), l_parentViewOfThisTransformInfoInterface:getPageContext_0() )
   RETURN Self

    
METHOD set_1(l_hashMap) CLASS TransformInfoHttp
   LOCAL l_transformInfoData, l_stringValidationUtil, l_objectConfigString
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_hashMap:toString_0() ), Self, e"set()" )
        ENDIF
        l_transformInfoData := TransformInfoData_jcls():getInstance_0()
        ::setName_1( l_hashMap:get_1( l_transformInfoData:f_NAME ) )
        ::setStoreName_1( l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME ) )
        ::setObjectFile_1( l_hashMap:get_1( l_transformInfoData:f_OBJECTFILENAME ) )
        ::setObject_1( l_hashMap:get_1( l_transformInfoData:f_OBJECT ) )
        l_stringValidationUtil := StringValidationUtil_jcls():getInstance_0()
        l_objectConfigString := l_hashMap:get_1( l_transformInfoData:f_OBJECTCONFIG )
        IF l_stringValidationUtil:isValidRequired_3( l_objectConfigString, 10, AbSqlData_jcls():f_MAXBLOB )
            ::setObjectConfig_1( l_objectConfigString )
        ELSE
            ::setObjectConfig_1( TransformInfoObjectConfig():jinit_TransformInfoObjectConfig_1( Self ):toString_0() )
        ENDIF
        IF ( ! l_stringValidationUtil:isEmpty_1( l_hashMap:get_1( l_transformInfoData:f_OBJECTCONFIGFILENAME ) ) )
            ::setObjectConfigFile_1( l_hashMap:get_1( l_transformInfoData:f_OBJECTCONFIGFILENAME ) )
        ENDIF
        ::setTemplateFile_1( l_hashMap:get_1( l_transformInfoData:f_TEMPLATEFILENAME ) )
        ::setTemplate_1( l_hashMap:get_1( l_transformInfoData:f_TEMPLATE ) )
        ::setDataFile_1( l_hashMap:get_1( l_transformInfoData:f_DATAFILENAME ) )
        ::setData_1( l_hashMap:get_1( l_transformInfoData:f_DATA ) )
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
            Self:f_logUtil:putF_3( ::log_0(), Self, e"set()" )
        ENDIF
    RETURN NIL

    
METHOD getWeblisketSession_0() CLASS TransformInfoHttp
        RETURN Self:f_abContext:getWeblisketSession_0()

    
METHOD getPageContext_0() CLASS TransformInfoHttp
        RETURN Self:f_abContext:getPageContext_0()

    
METHOD getPropertiesHashMap_0() CLASS TransformInfoHttp
        RETURN Self:f_abContext:getPropertiesHashMap_0()

    
METHOD getTemplateFilePath_0() CLASS TransformInfoHttp
        RETURN AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH ), ::getTemplateFile_0() )

    
METHOD getObjectConfigFilePath_0() CLASS TransformInfoHttp
        RETURN AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH ), ::getObjectConfigFile_0() )

    
METHOD getDataFilePath_0() CLASS TransformInfoHttp
        RETURN AbPath():jinit_AbPath_2( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH ), ::getDataFile_0() )


METHOD jinit_TransformInfoHttp_3(a1, a2, a3) CLASS TransformInfoHttp
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "PageContext") .AND. JR_IsBool(a3)
        RETURN ::jinit_TransformInfoHttp_3_HashMa_42a9987e25(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "HttpServletRequest") .AND. JR_IsA(a2, "HashMap") .AND. JR_IsA(a3, "PageContext")
        RETURN ::jinit_TransformInfoHttp_3_HttpSe_a2e4bdb855(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HashMap") .AND. JR_IsA(a3, "PageContext")
        RETURN ::jinit_TransformInfoHttp_3_HashMa_4b635c05cb(a1, a2, a3)
    ENDIF
    RETURN ::jinit_TransformInfoHttp_3_HashMa_42a9987e25(a1, a2, a3)


