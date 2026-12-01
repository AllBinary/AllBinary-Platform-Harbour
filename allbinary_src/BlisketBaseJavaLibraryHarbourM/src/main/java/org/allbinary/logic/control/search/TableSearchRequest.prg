// Generated Code Do Not Modify
// package org.allbinary.logic.control.search
#include "hbclass.ch"

CREATE CLASS TableSearchRequest INHERIT JObject
   VAR f_xslFile
   VAR f_pageName
   VAR f_contentType
   VAR f_keywords
   VAR f_searchParams
   METHOD initFields_TableSearchRequest()
   METHOD jinit_TableSearchRequest_4(l_keywords, l_searchParams, l_xslFile, l_contentType)
   METHOD setKeywords_1(l_value)
   METHOD setParams_1(l_searchParams)
   METHOD setXslFile_1(l_value)
   METHOD setFileBaseName_1(l_value)
   METHOD setContentType_1(l_value)
   METHOD getKeywords_0()
   METHOD getParams_0()
   METHOD getXslFile_0()
   METHOD getFileBaseName_0()
   METHOD getContentType_0()
   METHOD getFileBaseNameNode_1(l_document)
ENDCLASS

CREATE CLASS TableSearchRequest_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TableSearchRequest_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TableSearchRequest_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TableSearchRequest_jstatics
   RETURN Self

METHOD initFields_TableSearchRequest() CLASS TableSearchRequest
   TableSearchRequest_jcls()
   RETURN Self

    
METHOD jinit_TableSearchRequest_4(l_keywords, l_searchParams, l_xslFile, l_contentType) CLASS TableSearchRequest
   ::JObject:jinit_JObject_0()
   ::initFields_TableSearchRequest()
        Self:f_keywords := l_keywords
        Self:f_searchParams := l_searchParams
        Self:f_xslFile := l_xslFile
        Self:f_pageName := Self:f_pageName
        Self:f_contentType := l_contentType
   RETURN Self

    
METHOD setKeywords_1(l_value) CLASS TableSearchRequest
        Self:f_keywords := l_value
    RETURN NIL

    
METHOD setParams_1(l_searchParams) CLASS TableSearchRequest
        Self:f_searchParams := l_searchParams
    RETURN NIL

    
METHOD setXslFile_1(l_value) CLASS TableSearchRequest
        Self:f_xslFile := l_value
    RETURN NIL

    
METHOD setFileBaseName_1(l_value) CLASS TableSearchRequest
        Self:f_pageName := l_value
    RETURN NIL

    
METHOD setContentType_1(l_value) CLASS TableSearchRequest
        Self:f_contentType := l_value
    RETURN NIL

    
METHOD getKeywords_0() CLASS TableSearchRequest
        RETURN Self:f_keywords

    
METHOD getParams_0() CLASS TableSearchRequest
        RETURN Self:f_searchParams

    
METHOD getXslFile_0() CLASS TableSearchRequest
   LOCAL l_path
        l_path := ( ( URLGLOBALS_jcls():getMainPath_0() + FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_XSLPATH ) + Self:f_xslFile )
        RETURN l_path

    
METHOD getFileBaseName_0() CLASS TableSearchRequest
        RETURN Self:f_pageName

    
METHOD getContentType_0() CLASS TableSearchRequest
        RETURN Self:f_contentType

    
METHOD getFileBaseNameNode_1(l_document) CLASS TableSearchRequest
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, SearchData_jcls():f_FILENAME, ::getFileBaseName_0() )



