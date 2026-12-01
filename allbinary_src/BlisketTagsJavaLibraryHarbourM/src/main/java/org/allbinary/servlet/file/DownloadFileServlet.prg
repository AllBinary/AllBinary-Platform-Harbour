// Generated Code Do Not Modify
// package org.allbinary.servlet.file
#include "hbclass.ch"

CREATE CLASS DownloadFileServlet INHERIT HttpServlet
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_DOWNLOAD
   VAR f_DEFAULT_BUFFER_SIZE INIT 0
   METHOD initFields_DownloadFileServlet()
   METHOD jinit_DownloadFileServlet_0()
   METHOD processRequest_2(l_request, l_response)
   METHOD doGet_2(l_request, l_response)
   METHOD doPost_2(l_request, l_response)
   METHOD getServletInfo_0()
ENDCLASS

CREATE CLASS DownloadFileServlet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadFileServlet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadFileServlet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadFileServlet_jstatics
   RETURN Self

METHOD initFields_DownloadFileServlet() CLASS DownloadFileServlet
   DownloadFileServlet_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_DOWNLOAD := e"download"
    ::f_DEFAULT_BUFFER_SIZE := 16384
   RETURN Self

METHOD jinit_DownloadFileServlet_0() CLASS DownloadFileServlet
   ::HttpServlet:jinit_HttpServlet_0()
   ::initFields_DownloadFileServlet()
   RETURN Self

    
METHOD processRequest_2(l_request, l_response) CLASS DownloadFileServlet
   LOCAL l_inputStream, l_requestPath, jvrv, jvx := "", l_beginIndex, l_filePath, l_file, l_hashMap, l_authenticationHelper, l_contentType, l_stringBuffer, jvcN72805, l_e
        l_inputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            BlisketServletUtil_jcls():getInstance_0():init_1( l_request )
            l_requestPath := l_request:getRequestURI_0()
            IF ( l_requestPath == NIL )
                l_response:sendError_1( HttpServletResponse_jcls():f_SC_NOT_FOUND )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_beginIndex := l_requestPath:indexOf_1( Self:f_DOWNLOAD )
            l_filePath := StringUtil_jcls():getInstance_0():f_EMPTY_STRING
            IF ( l_beginIndex >= 0 )
                l_filePath := l_requestPath:substring_1( JR_I32( l_beginIndex + Self:f_DOWNLOAD:length_0() ) )
            ELSE
                l_response:sendError_1( HttpServletResponse_jcls():f_SC_NOT_FOUND )
            ENDIF
            l_file := AbFile_jcls():createAbFile_1( ( URLGLOBALS_jcls():getWebappPath_0() + l_filePath ) )
            IF ( ! l_file:exists_0() )
                l_response:sendError_1( HttpServletResponse_jcls():f_SC_NOT_FOUND )
                jvrv := NIL
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_authenticationHelper := AuthenticationHelperFactory():jinit_AuthenticationHelperFactory_0():getInstance_2( l_hashMap, l_request )
            IF l_authenticationHelper:isAuthenticated_0()
                IF AuthenticationHelperUtil_jcls():getInstance_0():isAuthorized_2( l_authenticationHelper, l_filePath )
                    l_inputStream := CloudStreamUtil_jcls():getInstance_0():getFile_1( l_file )
                    l_contentType := ::getServletContext_0():getMimeType_1( l_file:getName_0() )
                    IF ( l_contentType == NIL )
                        l_contentType := e"application/octet-stream"
                    ENDIF
                    l_response:reset_0()
                    l_response:setBufferSize_1( Self:f_DEFAULT_BUFFER_SIZE )
                    l_response:setContentType_1( l_contentType )
                    l_response:setHeader_2( e"Content-Length", String_jcls():valueOf_1( l_file:length_0() ) )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"attachment; filename=\"" )
                    l_stringBuffer:append_1( l_file:getName_0() )
                    l_stringBuffer:append_1( CommonSeps_jcls():getInstance_0():f_QUOTE )
                    l_response:setHeader_2( e"Content-Disposition", l_stringBuffer:toString_0() )
                    StreamUtil_jcls():getInstance_0():get_3( l_inputStream, l_response:getOutputStream_0(), JR_NewArray( 16348, 0 ) )
                ELSE
                    l_response:sendError_2( HttpServletResponse_jcls():f_SC_UNAUTHORIZED, e"You are not Authorized" )
                ENDIF
            ELSE
                l_response:sendError_2( HttpServletResponse_jcls():f_SC_UNAUTHORIZED, e"Please Login" )
            ENDIF
        RECOVER USING jvcN72805
            IF ValType( jvcN72805 ) != "C"
                jvcN72805 := JR_Caught( jvcN72805 )
                IF JR_InstanceOf( jvcN72805, "Exception" )
                l_e := jvcN72805
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processRequest()", l_e )
            ENDIF
            l_response:sendError_1( HttpServletResponse_jcls():f_SC_NOT_FOUND )
                ELSE
                    Break( jvcN72805 )
                ENDIF
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_response:getOutputStream_0() )
            IF ( ! StreamUtil_jcls():getInstance_0():close_1( l_inputStream ) )
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doGet_2(l_request, l_response) CLASS DownloadFileServlet
        ::processRequest_2( l_request, l_response )
    RETURN NIL

    
METHOD doPost_2(l_request, l_response) CLASS DownloadFileServlet
        ::processRequest_2( l_request, l_response )
    RETURN NIL

    
METHOD getServletInfo_0() CLASS DownloadFileServlet
        RETURN e"Serves Up Cloud Files"



