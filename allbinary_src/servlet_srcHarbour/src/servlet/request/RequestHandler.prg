// Generated Code Do Not Modify
// package servlet.request
#include "hbclass.ch"

CREATE CLASS RequestHandler INHERIT HttpServlet
   VAR f_logUtil
   METHOD initFields_RequestHandler()
   METHOD jinit_RequestHandler_0()
   METHOD init_1(l_config)
   METHOD destroy_0()
   METHOD processRequest_2(l_request, l_response)
   METHOD doGet_2(l_request, l_response)
   METHOD doPost_2(l_request, l_response)
   METHOD getServletInfo_0()
ENDCLASS

CREATE CLASS RequestHandler_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RequestHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RequestHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RequestHandler_jstatics
   RETURN Self

METHOD initFields_RequestHandler() CLASS RequestHandler
   RequestHandler_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jinit_RequestHandler_0() CLASS RequestHandler
   ::HttpServlet:jinit_HttpServlet_0()
   ::initFields_RequestHandler()
   RETURN Self

    
METHOD init_1(l_config) CLASS RequestHandler
        ::HttpServlet:init_1( l_config )
    RETURN NIL

    
METHOD destroy_0() CLASS RequestHandler
    RETURN NIL

    
METHOD processRequest_2(l_request, l_response) CLASS RequestHandler
   LOCAL l_out, l_workflowInterface, jvcN68425, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_response:setContentType_1( e"text/html" )
            l_out := l_response:getWriter_0()
            l_workflowInterface := RequestWorkFlowFactory_jcls():getInstance_4( l_request, l_response, ::getServletConfig_0(), ::getServletContext_0() )
            IF ( l_workflowInterface != NIL )
                l_out:print_1( l_workflowInterface:process_0() )
            ENDIF
            l_out:flush_0()
            l_out:close_0()
        RECOVER USING jvcN68425
            IF ValType( jvcN68425 ) != "C"
                jvcN68425 := JR_Caught( jvcN68425 )
                IF JR_InstanceOf( jvcN68425, "LicensingException" )
                l_e := jvcN68425
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SERVLETERROR )
                Self:f_logUtil:put_4( e"Servlet LicensingException", Self, e"processRequest()", l_e )
            ENDIF
            l_response:sendRedirect_1( ::f_abcs:f_globals:f_URLGLOBALS:f_LICENSEERRORPAGE )
                ELSEIF JR_InstanceOf( jvcN68425, "Exception" )
                l_e := jvcN68425
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SERVLETERROR )
                Self:f_logUtil:put_4( e"Servlet Exception", Self, e"processRequest()", l_e )
            ENDIF
            l_response:sendRedirect_1( ::f_abcs:f_globals:f_URLGLOBALS:f_ERRORPAGE )
                ELSE
                    Break( jvcN68425 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD doGet_2(l_request, l_response) CLASS RequestHandler
        ::processRequest_2( l_request, l_response )
    RETURN NIL

    
METHOD doPost_2(l_request, l_response) CLASS RequestHandler
        ::processRequest_2( l_request, l_response )
    RETURN NIL

    
METHOD getServletInfo_0() CLASS RequestHandler
        RETURN e"WorkFlow Request Handler"



