// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoHttpSearch INHERIT TransformInfoHttp
   METHOD initFields_TransformInfoHttpSearch()
   METHOD jinit_TransformInfoHttpSearch_1(l_searchRequest)
   METHOD getPath_0()
   METHOD getTemplateFilePath_0()
   METHOD getObjectConfigFilePath_0()
   METHOD getDataFilePath_0()
ENDCLASS

CREATE CLASS TransformInfoHttpSearch_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoHttpSearch_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoHttpSearch_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoHttpSearch_jstatics
   RETURN Self

METHOD initFields_TransformInfoHttpSearch() CLASS TransformInfoHttpSearch
   TransformInfoHttpSearch_jcls()
   RETURN Self

    
METHOD jinit_TransformInfoHttpSearch_1(l_searchRequest) CLASS TransformInfoHttpSearch
   LOCAL l_dataFileName
        ::TransformInfoHttp:jinit_TransformInfoHttp_2( l_searchRequest:getPropertiesHashMap_0(), l_searchRequest:getPageContext_0() )
        ::initFields_TransformInfoHttpSearch()
        IF ( l_searchRequest:getStoreFront_0():getName_0() != NIL )
            ::setStoreName_1( l_searchRequest:getStoreFront_0():getName_0() )
        ELSE
            ::setStoreName_1( StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ENDIF
        l_dataFileName := l_searchRequest:getXslFile_0()
        ::setTemplateFile_1( l_dataFileName )
   RETURN Self

    
METHOD getPath_0() CLASS TransformInfoHttpSearch
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( URLGLOBALS_jcls():getMainPath_0() )
        l_stringBuffer:append_1( FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH )
        l_stringBuffer:append_1( ::getStoreName_0() )
        l_stringBuffer:append_1( AbPathData_jcls():getInstance_0():f_SEPARATOR )
        RETURN l_stringBuffer:toString_0()

    
METHOD getTemplateFilePath_0() CLASS TransformInfoHttpSearch
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getTemplateFile_0() )

    
METHOD getObjectConfigFilePath_0() CLASS TransformInfoHttpSearch
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getObjectConfigFile_0() )

    
METHOD getDataFilePath_0() CLASS TransformInfoHttpSearch
        RETURN AbPath():jinit_AbPath_2( ::getPath_0(), ::getDataFile_0() )



