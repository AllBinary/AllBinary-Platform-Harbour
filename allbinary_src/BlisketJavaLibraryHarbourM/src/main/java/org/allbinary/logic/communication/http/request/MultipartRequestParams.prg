// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS MultipartRequestParams INHERIT RequestParams
   VAR f_logUtil
   VAR f_special INIT .F.
   METHOD initFields_MultipartRequestParams()
   MESSAGE jinit_MultipartRequestParams_1_H_ef1f42fb4c METHOD jm1(l_request)
   MESSAGE jinit_MultipartRequestParams_1_PageContext METHOD jm2(l_pageContext)
   METHOD setSpecial_0()
   METHOD processMultipartRequest_1(l_request)
   METHOD toHashMap_0()
   METHOD jinit_MultipartRequestParams_1(a1)
ENDCLASS

CREATE CLASS MultipartRequestParams_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipartRequestParams_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipartRequestParams_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipartRequestParams_jstatics
   RETURN Self

METHOD initFields_MultipartRequestParams() CLASS MultipartRequestParams
   MultipartRequestParams_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_special := .F.
   RETURN Self

    
METHOD jm1(l_request) CLASS MultipartRequestParams
        ::RequestParams:jinit_RequestParams_0(  )
        ::initFields_MultipartRequestParams()
        ::processMultipartRequest_1( l_request )
   RETURN Self

    
METHOD jm2(l_pageContext) CLASS MultipartRequestParams
        ::RequestParams:jinit_RequestParams_0(  )
        ::initFields_MultipartRequestParams()
        ::processMultipartRequest_1( l_pageContext:getRequest_0() )
   RETURN Self

    
METHOD setSpecial_0() CLASS MultipartRequestParams
        Self:f_special := .T.
    RETURN NIL

    
METHOD processMultipartRequest_1(l_request) CLASS MultipartRequestParams
   LOCAL l_specialRequest, l_multipartRequestList, l_fileItemArray, l_size, l_index, jvforN79142, l_fileItem, l_name, jvcN78776, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_specialRequest := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_multipartRequestList := AbFileUploadFactory_jcls():getInstance_0():getFileItemStreamList_1( l_request )
            IF ( l_multipartRequestList != NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( ( e"FileItem List Size: " + JR_Str( l_multipartRequestList:size_0() ) ), Self, e"processMultipartRequest()" )
                ENDIF
                l_fileItemArray := l_multipartRequestList:toArray_0()
                l_size := Len( l_fileItemArray )
                l_index := 0
                jvforN79142 := .T.
                DO WHILE IIF( jvforN79142, ( jvforN79142 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                    l_fileItem := l_fileItemArray[ l_index + 1 ]
                    l_name := l_fileItem:getName_0()
                    IF StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_name )
                        l_specialRequest:put_2( l_fileItem:getFieldName_0(), l_fileItem:getString_0() )
                    ELSE
                        l_specialRequest:put_2( l_fileItem:getFieldName_0(), l_fileItem )
                    ENDIF
                ENDDO
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    Self:f_logUtil:putF_3( ( e"Special Request Data: " + l_specialRequest:toString_0() ), Self, e"processMultipartRequest()" )
                ENDIF
                ::setSpecial_0()
                ::setMap_1( l_specialRequest )
            ENDIF
        RECOVER USING jvcN78776
            IF ValType( jvcN78776 ) != "C"
                jvcN78776 := JR_Caught( jvcN78776 )
                IF JR_InstanceOf( jvcN78776, "InvalidContentTypeException" )
                l_e := jvcN78776
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                Self:f_logUtil:putF_3( e"Using Normal RequestParams", Self, e"processMultipartRequest()" )
            ENDIF
            ::RequestParams:setMap_1( l_request:getParameterMap_0() )
                ELSEIF JR_InstanceOf( jvcN78776, "Exception" )
                l_e := jvcN78776
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUESTERROR )
                Self:f_logUtil:putF_3( e"Should Not Occur", Self, e"processMultipartRequest()" )
            ENDIF
            ::RequestParams:setMap_1( l_request:getParameterMap_0() )
                ELSE
                    Break( jvcN78776 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD toHashMap_0() CLASS MultipartRequestParams
        IF Self:f_special
            RETURN ::getMap_0()
        ELSE
            RETURN ::RequestParams:toHashMap_0()
        ENDIF
    RETURN NIL


METHOD jinit_MultipartRequestParams_1(a1) CLASS MultipartRequestParams
    IF JR_IsA(a1, "HttpServletRequest")
        RETURN ::jinit_MultipartRequestParams_1_H_ef1f42fb4c(a1)
    ENDIF
    IF JR_IsA(a1, "PageContext")
        RETURN ::jinit_MultipartRequestParams_1_PageContext(a1)
    ENDIF
    RETURN ::jinit_MultipartRequestParams_1_H_ef1f42fb4c(a1)


