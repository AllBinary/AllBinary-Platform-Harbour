// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpContext INHERIT TransformInfoHttp
   VAR f_logUtil
   METHOD initFields_TransformInfoHttpContext()
   METHOD jinit_TransformInfoHttpContext_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext)
   METHOD jinit_TransformInfoHttpContext_2(l_propertiesHashMap, l_pageContext)
   METHOD getPath_0()
   METHOD getTemplateFilePath_0()
   METHOD getObjectConfigFilePath_0()
   METHOD getDataFilePath_0()
ENDCLASS

CREATE CLASS TransformInfoHttpContext_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHttpContext_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpContext_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpContext_jstatics
   RETURN Self

METHOD initFields_TransformInfoHttpContext() CLASS TransformInfoHttpContext
   TransformInfoHttpContext_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformInfoHttpContext_3(l_databaseHashMap, l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttpContext
   LOCAL l_stringBuffer
        ::TransformInfoHttp:jinit_TransformInfoHttp_3( l_databaseHashMap, l_propertiesHashMap, l_pageContext )
        ::initFields_TransformInfoHttpContext()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( e"Database HashMap: " )
            l_stringBuffer:append_1( l_databaseHashMap:toString_0() )
            l_stringBuffer:append_1( e"\nProperties HashMap: " )
            l_stringBuffer:append_1( l_propertiesHashMap:toString_0() )
            Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setStoreName_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
   RETURN Self

    
METHOD jinit_TransformInfoHttpContext_2(l_propertiesHashMap, l_pageContext) CLASS TransformInfoHttpContext
        ::TransformInfoHttp:jinit_TransformInfoHttp_2( l_propertiesHashMap, l_pageContext )
        ::initFields_TransformInfoHttpContext()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"Properties HashMap: " + l_propertiesHashMap:toString_0() ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
        ::setStoreName_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
   RETURN Self

    
METHOD getPath_0() CLASS TransformInfoHttpContext
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_INSTALLPATH )
        l_stringBuffer:append_1( ::getStoreName_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        RETURN l_stringBuffer:toString_0()

    
METHOD getTemplateFilePath_0() CLASS TransformInfoHttpContext
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getTemplateFile_0() )

    
METHOD getObjectConfigFilePath_0() CLASS TransformInfoHttpContext
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getObjectConfigFile_0() )

    
METHOD getDataFilePath_0() CLASS TransformInfoHttpContext
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getDataFile_0() )



