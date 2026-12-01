// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS BasicTextEmailTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_subject
   VAR f_body
   METHOD initFields_BasicTextEmailTag()
   METHOD jinit_BasicTextEmailTag_0()
   METHOD setSubject_1(l_value)
   METHOD setBody_1(l_value)
   METHOD send_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS BasicTextEmailTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicTextEmailTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicTextEmailTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicTextEmailTag_jstatics
   RETURN Self

METHOD initFields_BasicTextEmailTag() CLASS BasicTextEmailTag
   BasicTextEmailTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicTextEmailTag_0() CLASS BasicTextEmailTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_BasicTextEmailTag()
   RETURN Self

    
METHOD setSubject_1(l_value) CLASS BasicTextEmailTag
        Self:f_subject := l_value
    RETURN NIL

    
METHOD setBody_1(l_value) CLASS BasicTextEmailTag
        Self:f_body := l_value
    RETURN NIL

    
METHOD send_0() CLASS BasicTextEmailTag
   LOCAL l_propertiesHashMap, l_anyType, l_method, jvrv, jvx := "", jvcN70232, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_propertiesHashMap:put_2( e"Subject", Self:f_subject )
            l_propertiesHashMap:put_2( e"Body", Self:f_body )
            l_anyType := BasicTextEmailHelperFactory():jinit_BasicTextEmailHelperFactory_0():getInstance_2( l_propertiesHashMap, Self:f_pageContext )
            l_method := JR_GetClass( l_anyType ):getMethod_2( e"send", NIL )
            l_method:invoke_2( l_anyType, NIL )
            jvrv := e"Email Sent"
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70232
            IF ValType( jvcN70232 ) != "C"
                jvcN70232 := JR_Caught( jvcN70232 )
                IF JR_InstanceOf( jvcN70232, "Exception" )
                l_e := jvcN70232
            l_error := e"Failed to Send Email."
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"send()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70232 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS BasicTextEmailTag
   LOCAL jvrv, jvx := "", jvcN70769, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_pageContext:getOut_0():print_1( ::send_0() )
            jvrv := JR_GetStatic( "BasicTextEmailTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70769
            IF ValType( jvcN70769 ) != "C"
                jvcN70769 := JR_Caught( jvcN70769 )
                IF JR_InstanceOf( jvcN70769, "Exception" )
                l_e := jvcN70769
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "BasicTextEmailTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN70769 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



