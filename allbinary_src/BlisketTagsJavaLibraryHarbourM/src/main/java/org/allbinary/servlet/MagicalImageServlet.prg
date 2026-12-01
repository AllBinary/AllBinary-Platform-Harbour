// Generated Code Do Not Modify
// package org.allbinary.servlet
#include "hbclass.ch"

CREATE CLASS MagicalImageServlet INHERIT HttpServlet
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_MagicalImageServlet()
   METHOD jinit_MagicalImageServlet_0()
   METHOD processRequest_2(l_request, l_response)
   METHOD doGet_2(l_request, l_response)
   METHOD doPost_2(l_request, l_response)
   METHOD getServletInfo_0()
ENDCLASS

CREATE CLASS MagicalImageServlet_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MagicalImageServlet_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MagicalImageServlet_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MagicalImageServlet_jstatics
   RETURN Self

METHOD initFields_MagicalImageServlet() CLASS MagicalImageServlet
   MagicalImageServlet_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_MagicalImageServlet_0() CLASS MagicalImageServlet
   ::HttpServlet:jinit_HttpServlet_0()
   ::initFields_MagicalImageServlet()
   RETURN Self

    
METHOD processRequest_2(l_request, l_response) CLASS MagicalImageServlet
   LOCAL l_inputStream, l_requestURI, l_file, l_outputStream, l_byteArray, jvcN71283, l_e
        l_inputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            BlisketServletUtil_jcls():getInstance_0():init_1( l_request )
            l_requestURI := l_request:getRequestURI_0()
            l_file := AbFile_jcls():createAbFile_1( ( URLGLOBALS_jcls():getWebappPath_0() + l_requestURI ) )
            l_inputStream := CloudStreamUtil_jcls():getInstance_0():getFileAnyWhere_1( l_file )
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_1( 8000 )
            l_byteArray := StreamUtil_jcls():getInstance_0():getByteArray_3( l_inputStream, l_outputStream, JR_NewArray( 16384, 0 ) )
            l_response:setContentType_1( e"image/jpeg;charset=utf-8" )
            l_response:getOutputStream_0():write_1( l_byteArray )
        RECOVER USING jvcN71283
            IF ValType( jvcN71283 ) != "C"
                jvcN71283 := JR_Caught( jvcN71283 )
                IF JR_InstanceOf( jvcN71283, "Exception" )
                l_e := jvcN71283
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"processRequest()", l_e )
            ENDIF
                ELSE
                    Break( jvcN71283 )
                ENDIF
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_response:getOutputStream_0() )
            IF ( ! StreamUtil_jcls():getInstance_0():close_1( l_inputStream ) )
                l_response:sendError_1( HttpServletResponse_jcls():f_SC_NOT_FOUND )
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD doGet_2(l_request, l_response) CLASS MagicalImageServlet
        ::processRequest_2( l_request, l_response )
    RETURN NIL

    
METHOD doPost_2(l_request, l_response) CLASS MagicalImageServlet
        ::processRequest_2( l_request, l_response )
    RETURN NIL

    
METHOD getServletInfo_0() CLASS MagicalImageServlet
        RETURN e"Serves Up Image From Local or Cloud"



