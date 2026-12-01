// Generated Code Do Not Modify
// package org.allbinary.logic.control.search
#include "hbclass.ch"

CREATE CLASS SearchRequest INHERIT AbContext
   VAR f_xslFile
   VAR f_pageName
   VAR f_contentType
   VAR f_searchParams
   VAR f_storeFront
   METHOD initFields_SearchRequest()
   METHOD jinit_SearchRequest_6(l_storeFront, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext)
   METHOD setStoreFront_1(l_storeFront)
   METHOD setParams_1(l_searchParams)
   METHOD setXslFile_1(l_value)
   METHOD setFileBaseName_1(l_value)
   METHOD setContentType_1(l_value)
   METHOD getStoreFront_0()
   METHOD getParams_0()
   METHOD getXslFile_0()
   METHOD getFileBaseName_0()
   METHOD getContentType_0()
   METHOD getFileBaseNameNode_1(l_document)
ENDCLASS

CREATE CLASS SearchRequest_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SearchRequest_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SearchRequest_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SearchRequest_jstatics
   RETURN Self

METHOD initFields_SearchRequest() CLASS SearchRequest
   SearchRequest_jcls()
   RETURN Self

    
METHOD jinit_SearchRequest_6(l_storeFront, l_searchParams, l_xslFile, l_contentType, l_propertiesHashMap, l_pageContext) CLASS SearchRequest
        ::AbContext:jinit_AbContext_2( l_propertiesHashMap, l_pageContext )
        ::initFields_SearchRequest()
        Self:f_storeFront := l_storeFront
        Self:f_searchParams := l_searchParams
        Self:f_xslFile := l_xslFile
        Self:f_pageName := Self:f_pageName
        Self:f_contentType := l_contentType
   RETURN Self

    
METHOD setStoreFront_1(l_storeFront) CLASS SearchRequest
        Self:f_storeFront := l_storeFront
    RETURN NIL

    
METHOD setParams_1(l_searchParams) CLASS SearchRequest
        Self:f_searchParams := l_searchParams
    RETURN NIL

    
METHOD setXslFile_1(l_value) CLASS SearchRequest
        Self:f_xslFile := l_value
    RETURN NIL

    
METHOD setFileBaseName_1(l_value) CLASS SearchRequest
        Self:f_pageName := l_value
    RETURN NIL

    
METHOD setContentType_1(l_value) CLASS SearchRequest
        Self:f_contentType := l_value
    RETURN NIL

    
METHOD getStoreFront_0() CLASS SearchRequest
        RETURN Self:f_storeFront

    
METHOD getParams_0() CLASS SearchRequest
        RETURN Self:f_searchParams

    
METHOD getXslFile_0() CLASS SearchRequest
        RETURN Self:f_xslFile

    
METHOD getFileBaseName_0() CLASS SearchRequest
        RETURN Self:f_pageName

    
METHOD getContentType_0() CLASS SearchRequest
        RETURN Self:f_contentType

    
METHOD getFileBaseNameNode_1(l_document) CLASS SearchRequest
        RETURN ModDomHelper_jcls():createNameValueNodes_3( l_document, SearchData_jcls():f_FILENAME, ::getFileBaseName_0() )



