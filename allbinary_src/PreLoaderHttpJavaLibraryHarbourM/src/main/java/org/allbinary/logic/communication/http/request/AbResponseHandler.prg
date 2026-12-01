// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.request
#include "hbclass.ch"

CREATE CLASS AbResponseHandler INHERIT JObject
   VAR f_logUtil
   METHOD initFields_AbResponseHandler()
   METHOD jinit_AbResponseHandler_0()
ENDCLASS

CREATE CLASS AbResponseHandler_jstatics
   METHOD jclinit()
   METHOD sendJspTagRedirect_2(l_pageContext, l_e)
   METHOD sendServletRedirect_2(l_pageContext, l_e)
   METHOD sendJspTagLicensingRedirect_2(l_pageContext, l_e)
   METHOD sendServletLicensingRedirect_2(l_pageContext, l_e)
   METHOD sendRedirect_2(l_pageContext, l_page)
ENDCLASS

FUNCTION AbResponseHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbResponseHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbResponseHandler_jstatics
   RETURN Self

METHOD initFields_AbResponseHandler() CLASS AbResponseHandler
   AbResponseHandler_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_AbResponseHandler_0() CLASS AbResponseHandler
   ::JObject:jinit_JObject_0()
   ::initFields_AbResponseHandler()
   RETURN Self

    
METHOD sendJspTagRedirect_2(l_pageContext, l_e) CLASS AbResponseHandler_jstatics
   LOCAL l_logUtil, jvcN68176, l_e2
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                l_logUtil:put_4( e"Jsp Tag Exception", e"AbResponseHandler", e"sendJspRedirect()", l_e )
            ENDIF
            AbResponseHandler_jcls():sendRedirect_2( l_pageContext, FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_ERRORPAGE )
        RECOVER USING jvcN68176
            IF ValType( jvcN68176 ) != "C"
                jvcN68176 := JR_Caught( jvcN68176 )
                IF JR_InstanceOf( jvcN68176, "Exception" )
                l_e2 := jvcN68176
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LICENSINGERROR )
                l_logUtil:put_4( e"Exception in Redirect Handling", e"AbResponseHandler", e"sendJspRedirect", l_e )
            ENDIF
            Break( JR_Throwable( JspTagException():jinit_JspTagException_0() ) )
                ELSE
                    Break( jvcN68176 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD sendServletRedirect_2(l_pageContext, l_e) CLASS AbResponseHandler_jstatics
   LOCAL l_logUtil, jvcN68641, l_e2
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                l_logUtil:put_4( e"Jsp Tag Exception", e"AbResponseHandler", e"sendJspRedirect()", l_e )
            ENDIF
            AbResponseHandler_jcls():sendRedirect_2( l_pageContext, FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_ERRORPAGE )
        RECOVER USING jvcN68641
            IF ValType( jvcN68641 ) != "C"
                jvcN68641 := JR_Caught( jvcN68641 )
                IF JR_InstanceOf( jvcN68641, "Exception" )
                l_e2 := jvcN68641
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LICENSINGERROR )
                l_logUtil:put_4( e"Exception in Redirect Handling", e"AbResponseHandler", e"sendJspRedirect", l_e )
            ENDIF
            Break( JR_Throwable( ServletException():jinit_ServletException_0() ) )
                ELSE
                    Break( jvcN68641 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD sendJspTagLicensingRedirect_2(l_pageContext, l_e) CLASS AbResponseHandler_jstatics
   LOCAL l_logUtil, jvcN69106, l_e2
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                l_logUtil:put_4( e"Licensing Exception", e"AbResponseHandler", e"sendJspTagLicensingRedirect()", l_e )
            ENDIF
            AbResponseHandler_jcls():sendRedirect_2( l_pageContext, FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_LICENSEERRORPAGE )
        RECOVER USING jvcN69106
            IF ValType( jvcN69106 ) != "C"
                jvcN69106 := JR_Caught( jvcN69106 )
                IF JR_InstanceOf( jvcN69106, "Exception" )
                l_e2 := jvcN69106
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LICENSINGERROR )
                l_logUtil:put_4( e"Exception in Redirect Handling", e"AbResponseHandler", e"sendJspTagLicensingRedirect", l_e )
            ENDIF
            Break( JR_Throwable( JspTagException():jinit_JspTagException_0() ) )
                ELSE
                    Break( jvcN69106 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD sendServletLicensingRedirect_2(l_pageContext, l_e) CLASS AbResponseHandler_jstatics
   LOCAL l_logUtil, jvcN69571, l_e2
        l_logUtil := LogUtil_jcls():getInstance_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                l_logUtil:put_4( e"Licensing Exception", e"AbResponseHandler", e"sendServletLicensingRedirect()", l_e )
            ENDIF
            AbResponseHandler_jcls():sendRedirect_2( l_pageContext, FREEBLISKET_PATH_GLOBALS_jcls():getInstance_0():f_LICENSEERRORPAGE )
        RECOVER USING jvcN69571
            IF ValType( jvcN69571 ) != "C"
                jvcN69571 := JR_Caught( jvcN69571 )
                IF JR_InstanceOf( jvcN69571, "Exception" )
                l_e2 := jvcN69571
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LICENSINGERROR )
                l_logUtil:put_4( e"Exception in Redirect Handling", e"AbResponseHandler", e"sendServletLicensingRedirect", l_e )
            ENDIF
            Break( JR_Throwable( ServletException():jinit_ServletException_0() ) )
                ELSE
                    Break( jvcN69571 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD sendRedirect_2(l_pageContext, l_page) CLASS AbResponseHandler_jstatics
   LOCAL l_request, l_response, l_requestDispatcher, jvcN70195, l_e
        l_request := l_pageContext:getRequest_0()
        l_response := l_pageContext:getResponse_0()
        l_requestDispatcher := l_request:getRequestDispatcher_1( l_page )
        IF l_response:isCommitted_0()
            l_response:sendRedirect_1( l_page )
        ELSE
            BEGIN SEQUENCE WITH {| e | Break( e ) }
                l_requestDispatcher:forward_2( l_request, l_response )
            RECOVER USING jvcN70195
                IF ValType( jvcN70195 ) != "C"
                    jvcN70195 := JR_Caught( jvcN70195 )
                    IF JR_InstanceOf( jvcN70195, "Exception" )
                    l_e := jvcN70195
                l_pageContext:getOut_0():print_1( ( e"Error: " + l_page ) )
                    ELSE
                        Break( jvcN70195 )
                    ENDIF
                ENDIF
            END SEQUENCE
        ENDIF
    RETURN NIL



