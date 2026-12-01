// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS ShippingTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_command
   VAR f_storeName
   VAR f_propertiesHashMap
   METHOD initFields_ShippingTag()
   METHOD jinit_ShippingTag_0()
   METHOD setCommand_1(l_command)
   METHOD setStoreName_1(l_value)
   METHOD setShippingType_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS ShippingTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingTag_jstatics
   RETURN Self

METHOD initFields_ShippingTag() CLASS ShippingTag
   ShippingTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ShippingTag_0() CLASS ShippingTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_ShippingTag()
   RETURN Self

    
METHOD setCommand_1(l_command) CLASS ShippingTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS ShippingTag
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD setShippingType_0() CLASS ShippingTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN71211, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := ShippingHelperFactory():jinit_ShippingHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"setShippingType", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71211
            IF ValType( jvcN71211 ) != "C"
                jvcN71211 := JR_Caught( jvcN71211 )
                IF JR_InstanceOf( jvcN71211, "LicensingException" )
                l_e := jvcN71211
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71211, "Exception" )
                l_e := jvcN71211
            l_error := e"Failed to view Shipping Type"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setShippingType()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71211 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS ShippingTag
   LOCAL jvrv, jvx := "", jvcN71749, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_command != NIL )
                Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                Self:f_propertiesHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
                IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_SETSHIPPINGTYPE ) == 0 )
                    ::setShippingType_0()
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "ShippingTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71749
            IF ValType( jvcN71749 ) != "C"
                jvcN71749 := JR_Caught( jvcN71749 )
                IF JR_InstanceOf( jvcN71749, "LicensingException" )
                l_e := jvcN71749
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ShippingTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71749, "Exception" )
                l_e := jvcN71749
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ShippingTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71749 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



