// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS BillingAddressTag INHERIT TableTag
   VAR f_logUtil
   VAR f_value
   METHOD initFields_BillingAddressTag()
   METHOD jinit_BillingAddressTag_0()
   METHOD setValue_1(l_value)
   METHOD set_0()
   METHOD setToShippingAddress_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS BillingAddressTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BillingAddressTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BillingAddressTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BillingAddressTag_jstatics
   RETURN Self

METHOD initFields_BillingAddressTag() CLASS BillingAddressTag
   BillingAddressTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BillingAddressTag_0() CLASS BillingAddressTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_BillingAddressTag()
        ::setTagHelperFactory_1( BillingAddressHelperFactory():jinit_BillingAddressHelperFactory_0() )
        ::setTagRequestHelperFactory_1( BillingAddressHelperFactory():jinit_BillingAddressHelperFactory_0() )
   RETURN Self

    
METHOD setValue_1(l_value) CLASS BillingAddressTag
        Self:f_value := l_value
    RETURN NIL

    
METHOD set_0() CLASS BillingAddressTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN70035, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := BillingAddressHelperFactory():jinit_BillingAddressHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"set", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70035
            IF ValType( jvcN70035 ) != "C"
                jvcN70035 := JR_Caught( jvcN70035 )
                IF JR_InstanceOf( jvcN70035, "LicensingException" )
                l_e := jvcN70035
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70035, "Exception" )
                l_e := jvcN70035
            l_error := e"Failed to set billing Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"set()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70035 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setToShippingAddress_0() CLASS BillingAddressTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN70573, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := BillingAddressHelperFactory():jinit_BillingAddressHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"setToShippingAddress", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70573
            IF ValType( jvcN70573 ) != "C"
                jvcN70573 := JR_Caught( jvcN70573 )
                IF JR_InstanceOf( jvcN70573, "LicensingException" )
                l_e := jvcN70573
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70573, "Exception" )
                l_e := jvcN70573
            l_error := e"Failed to Set Billing address to Shipping Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setToShippingAddress()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70573 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS BillingAddressTag
   LOCAL jvrv, jvx := "", jvcN71111, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    IF ( ::getCommand_0():compareTo_1( BillingAddressData_jcls():f_SELECT ) == 0 )
                        ::set_0()
                        jvrv := Self:f_EVAL_BODY_INCLUDE
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSEIF ( ::getCommand_0():compareTo_1( BillingAddressData_jcls():f_SETTOSHIPPINGADDRESS ) == 0 )
                        ::setToShippingAddress_0()
                    ELSE
                        jvrv := ::TableTag:doStartTag_0()
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "BillingAddressTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71111
            IF ValType( jvcN71111 ) != "C"
                jvcN71111 := JR_Caught( jvcN71111 )
                IF JR_InstanceOf( jvcN71111, "LicensingException" )
                l_e := jvcN71111
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "BillingAddressTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71111, "Exception" )
                l_e := jvcN71111
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "BillingAddressTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71111 )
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



