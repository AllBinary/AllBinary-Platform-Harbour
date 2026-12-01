// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS PaymentTag INHERIT TableTag
   VAR f_logUtil
   VAR f_storeName
   VAR f_propertiesHashMap
   METHOD initFields_PaymentTag()
   METHOD jinit_PaymentTag_0()
   METHOD setStoreName_1(l_value)
   METHOD select_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS PaymentTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentTag_jstatics
   RETURN Self

METHOD initFields_PaymentTag() CLASS PaymentTag
   PaymentTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentTag_0() CLASS PaymentTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_PaymentTag()
        ::setTagHelperFactory_1( PaymentHelperFactory():jinit_PaymentHelperFactory_0() )
        ::setTagRequestHelperFactory_1( PaymentHelperFactory():jinit_PaymentHelperFactory_0() )
   RETURN Self

    
METHOD setStoreName_1(l_value) CLASS PaymentTag
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD select_0() CLASS PaymentTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN71304, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := PaymentHelperFactory():jinit_PaymentHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"select", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71304
            IF ValType( jvcN71304 ) != "C"
                jvcN71304 := JR_Caught( jvcN71304 )
                IF JR_InstanceOf( jvcN71304, "LicensingException" )
                l_e := jvcN71304
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71304, "Exception" )
                l_e := jvcN71304
            l_error := e"Failed to select Payment"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"selectPayment()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71304 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS PaymentTag
   LOCAL l_output, jvrv, jvx := "", jvcN71839, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                Self:f_propertiesHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
                IF ( ::getCommand_0() != NIL )
                    IF ( ::getCommand_0():compareTo_1( PaymentData_jcls():f_SELECT ) == 0 )
                        l_output := ::select_0()
                        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGEXTRAOUTPUT )
                            Self:f_pageContext:getOut_0():print_1( ( l_output + e"<br />" ) )
                        ENDIF
                        jvrv := Self:f_EVAL_BODY_INCLUDE
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSE
                        jvrv := ::TableTag:doStartTag_0()
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "PaymentTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71839
            IF ValType( jvcN71839 ) != "C"
                jvcN71839 := JR_Caught( jvcN71839 )
                IF JR_InstanceOf( jvcN71839, "LicensingException" )
                l_e := jvcN71839
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "PaymentTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71839, "Exception" )
                l_e := jvcN71839
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "PaymentTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71839 )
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
    RETURN NIL



