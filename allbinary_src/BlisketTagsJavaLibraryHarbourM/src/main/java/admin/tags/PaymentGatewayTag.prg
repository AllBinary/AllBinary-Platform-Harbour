// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS PaymentGatewayTag INHERIT TableTag
   VAR f_logUtil
   METHOD initFields_PaymentGatewayTag()
   METHOD jinit_PaymentGatewayTag_0()
   METHOD process_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS PaymentGatewayTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentGatewayTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentGatewayTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentGatewayTag_jstatics
   RETURN Self

METHOD initFields_PaymentGatewayTag() CLASS PaymentGatewayTag
   PaymentGatewayTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentGatewayTag_0() CLASS PaymentGatewayTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_PaymentGatewayTag()
        ::setTagHelperFactory_1( PaymentGatewayHelperFactory():jinit_PaymentGatewayHelperFactory_0() )
        ::setTagRequestHelperFactory_1( PaymentGatewayHelperFactory():jinit_PaymentGatewayHelperFactory_0() )
   RETURN Self

    
METHOD process_0() CLASS PaymentGatewayTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70141, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := PaymentGatewayHelperFactory():jinit_PaymentGatewayHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( ::f_commonStrings:f_PROCESS, NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70141
            IF ValType( jvcN70141 ) != "C"
                jvcN70141 := JR_Caught( jvcN70141 )
                IF JR_InstanceOf( jvcN70141, "LicensingException" )
                l_e := jvcN70141
            Self:f_logUtil:put_4( e"LicensingException", Self, Self:f_commonStrings:f_PROCESS, l_e )
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70141, "Exception" )
                l_e := jvcN70141
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70141 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS PaymentGatewayTag
   LOCAL l_output, jvrv, jvx := "", jvcN70743, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ( ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_AUTHORIZEORDEREVALBODYONERROR ) == 0 ) .OR. ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_AUTHORIZEORDERANDEVALBODY ) == 0 ) ) .OR. ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_AUTHORIZEFORMEVALBODYONERROR ) == 0 ) )
                    l_output := ::process_0()
                    // {
                        Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                    // }
                    IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_AUTHORIZEORDEREVALBODYONERROR ) == 0 )
                        jvrv := Self:f_SKIP_BODY
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSE
                        jvrv := Self:f_EVAL_BODY_INCLUDE
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ELSE
                    jvrv := ::TableTag:doStartTag_0()
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "PaymentGatewayTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70743
            IF ValType( jvcN70743 ) != "C"
                jvcN70743 := JR_Caught( jvcN70743 )
                IF JR_InstanceOf( jvcN70743, "Exception" )
                l_e := jvcN70743
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "PaymentGatewayTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN70743 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



