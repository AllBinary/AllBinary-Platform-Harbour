// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS ShippingAddressTag INHERIT TableTag
   VAR f_logUtil
   VAR f_value
   METHOD initFields_ShippingAddressTag()
   METHOD jinit_ShippingAddressTag_0()
   METHOD setValue_1(l_value)
   METHOD set_0()
   METHOD setToBillingAddress_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS ShippingAddressTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingAddressTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingAddressTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingAddressTag_jstatics
   RETURN Self

METHOD initFields_ShippingAddressTag() CLASS ShippingAddressTag
   ShippingAddressTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ShippingAddressTag_0() CLASS ShippingAddressTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_ShippingAddressTag()
        ::setTagHelperFactory_1( ShippingAddressHelperFactory():jinit_ShippingAddressHelperFactory_0() )
        ::setTagRequestHelperFactory_1( ShippingAddressHelperFactory():jinit_ShippingAddressHelperFactory_0() )
   RETURN Self

    
METHOD setValue_1(l_value) CLASS ShippingAddressTag
        Self:f_value := l_value
    RETURN NIL

    
METHOD set_0() CLASS ShippingAddressTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN70025, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ShippingAddressHelperFactory():jinit_ShippingAddressHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"set", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70025
            IF ValType( jvcN70025 ) != "C"
                jvcN70025 := JR_Caught( jvcN70025 )
                IF JR_InstanceOf( jvcN70025, "LicensingException" )
                l_e := jvcN70025
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70025, "Exception" )
                l_e := jvcN70025
            l_error := e"Failed to set Shipping Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"set()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70025 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setToBillingAddress_0() CLASS ShippingAddressTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN70563, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ShippingAddressHelperFactory():jinit_ShippingAddressHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"setToBillingAddress", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70563
            IF ValType( jvcN70563 ) != "C"
                jvcN70563 := JR_Caught( jvcN70563 )
                IF JR_InstanceOf( jvcN70563, "LicensingException" )
                l_e := jvcN70563
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70563, "Exception" )
                l_e := jvcN70563
            l_error := e"Failed Setting Shipping address to Billing Address"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setShippingAddressToBillingAddress()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70563 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS ShippingAddressTag
   LOCAL jvrv, jvx := "", jvcN71101, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    IF ( ::getCommand_0():compareTo_1( ShippingAddressData_jcls():f_SELECT ) == 0 )
                        ::set_0()
                        jvrv := Self:f_EVAL_BODY_INCLUDE
                        jvx := "r"
                        Break( JR_Esc() )
                    ELSEIF ( ::getCommand_0():compareTo_1( ShippingAddressData_jcls():f_SETTOBILLINGADDRESS ) == 0 )
                        ::setToBillingAddress_0()
                    ELSE
                        jvrv := ::TableTag:doStartTag_0()
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "ShippingAddressTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71101
            IF ValType( jvcN71101 ) != "C"
                jvcN71101 := JR_Caught( jvcN71101 )
                IF JR_InstanceOf( jvcN71101, "LicensingException" )
                l_e := jvcN71101
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ShippingAddressTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71101, "Exception" )
                l_e := jvcN71101
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ShippingAddressTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71101 )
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



