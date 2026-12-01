// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpStore INHERIT TransformInfoHttp
   VAR f_logUtil
   METHOD initFields_TransformInfoHttpStore()
   METHOD jifaces()
   METHOD jinit_TransformInfoHttpStore_2(l_propertiesHashMap, l_pageContext)
   MESSAGE jinit_TransformInfoHttpStore_3_H_1d073c665c METHOD jm1(l_databaseHashMap, l_propertiesHashMap, l_pageContext)
   MESSAGE jinit_TransformInfoHttpStore_3_S_f6ee1864bf METHOD jm2(l_storeFrontInterface, l_propertiesHashMap, l_pageContext)
   METHOD getPath_0()
   METHOD getTemplateFilePath_0()
   METHOD getObjectConfigFilePath_0()
   METHOD getDataFilePath_0()
   METHOD setStoreName_1(l_value)
   METHOD getStoreName_0()
   METHOD jinit_TransformInfoHttpStore_3(a1, a2, a3)
ENDCLASS

CREATE CLASS TransformInfoHttpStore_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHttpStore_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpStore_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpStore_jstatics
   RETURN Self

METHOD initFields_TransformInfoHttpStore() CLASS TransformInfoHttpStore
   TransformInfoHttpStore_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformInfoHttpStore
   RETURN " TransformInfoHttpStoreInterface " + ::TransformInfoHttp:jifaces()

    
METHOD jinit_TransformInfoHttpStore_2(l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttpStore
        ::TransformInfoHttp:jinit_TransformInfoHttp_3( l_propertiesHashMap, l_pageContext, .T. )
        ::initFields_TransformInfoHttpStore()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_propertiesHashMap:toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD jm1(l_databaseHashMap, l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttpStore
   LOCAL l_stringBuffer
        ::TransformInfoHttp:jinit_TransformInfoHttp_3( l_databaseHashMap, l_propertiesHashMap, l_pageContext )
        ::initFields_TransformInfoHttpStore()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Database HashMap: " )
            l_stringBuffer:append_1( l_databaseHashMap:toString_0() )
            l_stringBuffer:append_1( e"\nProperties HashMap: " )
            l_stringBuffer:append_1( l_propertiesHashMap:toString_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"Constructor(HashMap, HashMap , PageContext)" )
        ENDIF
        ::setStoreName_1( l_databaseHashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME ) )
   RETURN Self

    
METHOD jm2(l_storeFrontInterface, l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttpStore
        ::TransformInfoHttp:jinit_TransformInfoHttp_2( l_propertiesHashMap, l_pageContext )
        ::initFields_TransformInfoHttpStore()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_propertiesHashMap:toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setStoreName_1( l_storeFrontInterface:getName_0() )
   RETURN Self

    
METHOD getPath_0() CLASS TransformInfoHttpStore
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        l_stringBuffer:append_1( ::getStoreName_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        RETURN l_stringBuffer:toString_0()

    
METHOD getTemplateFilePath_0() CLASS TransformInfoHttpStore
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getTemplateFile_0() )

    
METHOD getObjectConfigFilePath_0() CLASS TransformInfoHttpStore
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getObjectConfigFile_0() )

    
METHOD getDataFilePath_0() CLASS TransformInfoHttpStore
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getDataFile_0() )

    
METHOD setStoreName_1(l_value) CLASS TransformInfoHttpStore
        ::TransformInfoHttp:setStoreName_1( l_value )
    RETURN NIL

    
METHOD getStoreName_0() CLASS TransformInfoHttpStore
        RETURN ::TransformInfoHttp:getStoreName_0()


METHOD jinit_TransformInfoHttpStore_3(a1, a2, a3) CLASS TransformInfoHttpStore
    IF JR_IsA(a1, "HashMap") .AND. JR_IsA(a2, "HashMap") .AND. JR_IsA(a3, "PageContext")
        RETURN ::jinit_TransformInfoHttpStore_3_H_1d073c665c(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "StoreFrontInterface") .AND. JR_IsA(a2, "HashMap") .AND. JR_IsA(a3, "PageContext")
        RETURN ::jinit_TransformInfoHttpStore_3_S_f6ee1864bf(a1, a2, a3)
    ENDIF
    RETURN ::jinit_TransformInfoHttpStore_3_H_1d073c665c(a1, a2, a3)


