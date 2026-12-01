// Generated Code Do Not Modify
// package org.allbinary.servlet.file
#include "hbclass.ch"

CREATE CLASS UploadFileServlet INHERIT HttpServlet
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_requestHashMap
   VAR f_fileName
   METHOD initFields_UploadFileServlet()
   METHOD jinit_UploadFileServlet_0()
   METHOD processRequest_2(l_request, l_response)
   METHOD saveFile_1(l_filePath)
   METHOD doGet_2(l_request, l_response)
   METHOD doPost_2(l_request, l_response)
   METHOD getServletInfo_0()
ENDCLASS

CREATE CLASS UploadFileServlet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UploadFileServlet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UploadFileServlet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UploadFileServlet_jstatics
   RETURN Self

METHOD initFields_UploadFileServlet() CLASS UploadFileServlet
   UploadFileServlet_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_UploadFileServlet_0() CLASS UploadFileServlet
   ::HttpServlet:jinit_HttpServlet_0()
   ::initFields_UploadFileServlet()
   RETURN Self

    
METHOD processRequest_2(l_request, l_response) CLASS UploadFileServlet
   LOCAL l_isError, l_inputStream, l_filePath, jvrv, jvx := "", l_hashMap, l_authenticationHelper, jvcN73401, l_e
        l_isError := .F.
        l_inputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            BlisketServletUtil_jcls():getInstance_0():init_1( l_request )
            Self:f_requestHashMap := MultipartRequestParams():jinit_MultipartRequestParams_1( l_request ):toHashMap_0()
            l_filePath := Self:f_requestHashMap:get_1( FileUploadData_jcls():getInstance_0():f_UPLOAD_TO_FILE_PATH )
            IF ( l_filePath == NIL )
                l_isError := .T.
                l_response:sendError_1( HttpServletResponse_jcls():f_SC_NOT_FOUND )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_authenticationHelper := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( l_hashMap, l_request )
            IF l_authenticationHelper:isAuthenticated_0()
                IF AuthenticationHelperUtil_jcls():getInstance_0():isAuthorized_2( l_authenticationHelper, l_filePath )
                    ::saveFile_1( l_filePath )
                    l_response:setContentType_1( e"text/plain" )
                    l_response:getOutputStream_0():write_1( e"OK!":getBytes_0() )
                ELSE
                    l_isError := .T.
                    l_response:sendError_2( HttpServletResponse_jcls():f_SC_UNAUTHORIZED, e"You are not Authorized" )
                ENDIF
            ELSE
                l_isError := .T.
                l_response:sendError_2( HttpServletResponse_jcls():f_SC_UNAUTHORIZED, e"Please Login" )
            ENDIF
        RECOVER USING jvcN73401
            IF ValType( jvcN73401 ) != "C"
                jvcN73401 := JR_Caught( jvcN73401 )
                IF JR_InstanceOf( jvcN73401, "Exception" )
                l_e := jvcN73401
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processRequest()", l_e )
            ENDIF
            l_isError := .T.
            l_response:sendError_1( HttpServletResponse_jcls():f_SC_NOT_FOUND )
                ELSE
                    Break( jvcN73401 )
                ENDIF
            ENDIF
        ALWAYS
            IF ( ! l_isError )
                StreamUtil_jcls():getInstance_0():close_1( l_response:getOutputStream_0() )
            ENDIF
            IF ( ! StreamUtil_jcls():getInstance_0():close_1( l_inputStream ) )
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD saveFile_1(l_filePath) CLASS UploadFileServlet
   LOCAL l_fileOutputStream, l_fileItem, l_file, l_stringBuffer, l_byteArray, jvcN74595
        l_fileOutputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_fileItem := Self:f_requestHashMap:get_1( FileUploadData_jcls():getInstance_0():f_FILE_DATA )
            IF ( ( l_fileItem != NIL ) .AND. ( l_fileItem:getSize_0() > 1 ) )
                Self:f_fileName := HttpRequestUtil_jcls():getInstance_0():generateFileName_1( l_fileItem:getName_0() )
                IF ( l_filePath:endsWith_1( e"/" ) .OR. l_filePath:endsWith_1( e"\\" ) )
                    l_filePath := ( l_filePath + Self:f_fileName )
                ENDIF
                l_file := AbFile_jcls():createAbFile_1( ( URLGLOBALS_jcls():getWebappPath_0() + l_filePath ) )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_HTTPREQUEST )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"Uploaded File: " )
                    l_stringBuffer:append_1( Self:f_fileName )
                    l_stringBuffer:append_1( e" New File: " )
                    l_stringBuffer:append_1( l_file:getPath_0() )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"saveFile()" )
                ENDIF
                HttpFileUploadUtil_jcls():log_1( l_fileItem )
                l_byteArray := l_fileItem:get_0()
                IF l_file:isFile_0()
                    l_file:delete_0()
                    l_file:createNewFile_0()
                ENDIF
                l_fileOutputStream := AbFileOutputStream_jcls():createFromAbFile_1( l_file )
                l_fileOutputStream:write_1( l_byteArray )
            ENDIF
        RECOVER USING jvcN74595
            IF ValType( jvcN74595 ) != "C"
                Break( jvcN74595 )
            ENDIF
        ALWAYS
            IF ( l_fileOutputStream != NIL )
                l_fileOutputStream:close_0()
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD doGet_2(l_request, l_response) CLASS UploadFileServlet
        ::processRequest_2( l_request, l_response )
    RETURN NIL

    
METHOD doPost_2(l_request, l_response) CLASS UploadFileServlet
        ::processRequest_2( l_request, l_response )
    RETURN NIL

    
METHOD getServletInfo_0() CLASS UploadFileServlet
        RETURN e"Upload Cloud Files"



