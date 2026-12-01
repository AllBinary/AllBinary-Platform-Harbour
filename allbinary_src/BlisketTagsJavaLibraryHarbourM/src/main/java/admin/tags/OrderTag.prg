// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS OrderTag INHERIT CustomTagSupport
   VAR f_logUtil
   VAR f_command
   VAR f_storeName
   VAR f_propertiesHashMap
   METHOD initFields_OrderTag()
   METHOD jinit_OrderTag_0()
   METHOD setCommand_1(l_command)
   METHOD setStoreName_1(l_value)
   METHOD process_0()
   METHOD setPaymentGateway_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS OrderTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderTag_jstatics
   RETURN Self

METHOD initFields_OrderTag() CLASS OrderTag
   OrderTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderTag_0() CLASS OrderTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_OrderTag()
   RETURN Self

    
METHOD setCommand_1(l_command) CLASS OrderTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD setStoreName_1(l_value) CLASS OrderTag
        Self:f_storeName := l_value
    RETURN NIL

    
METHOD process_0() CLASS OrderTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN71524, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := OrderHelperFactory():jinit_OrderHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( ::f_commonStrings:f_PROCESS, NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71524
            IF ValType( jvcN71524 ) != "C"
                jvcN71524 := JR_Caught( jvcN71524 )
                IF JR_InstanceOf( jvcN71524, "LicensingException" )
                l_e := jvcN71524
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN71524, "Exception" )
                l_e := jvcN71524
            l_error := e"Failed to Process Order: "
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71524 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD setPaymentGateway_0() CLASS OrderTag
   LOCAL l_anyType, l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN72089, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := OrderHelperFactory():jinit_OrderHelperFactory_0():getInstance_2( Self:f_propertiesHashMap, Self:f_pageContext )
            l_addressHelperClass := JR_GetClass( l_anyType )
            l_method := l_addressHelperClass:getMethod_2( e"setPaymentGateway", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72089
            IF ValType( jvcN72089 ) != "C"
                jvcN72089 := JR_Caught( jvcN72089 )
                IF JR_InstanceOf( jvcN72089, "LicensingException" )
                l_e := jvcN72089
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN72089, "Exception" )
                l_e := jvcN72089
            l_error := e"Failed to setPaymentGateway for Order"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setPaymentGateway()", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN72089 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS OrderTag
   LOCAL jvrv, jvx := "", jvcN72635, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_command != NIL )
                Self:f_propertiesHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
                Self:f_propertiesHashMap:put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
                IF ( Self:f_command:compareTo_1( GLOBALS2_jcls():f_PROCESS ) == 0 )
                    ::process_0()
                ELSEIF ( Self:f_command:compareTo_1( PaymentGatewayData_jcls():f_NAME:toString_0() ) == 0 )
                    IF ( JR_Eq( ::setPaymentGateway_0(), .T. ) )
                        jvrv := TagSupport_jcls():f_EVAL_BODY_INCLUDE
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := TagSupport_jcls():f_SKIP_BODY
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72635
            IF ValType( jvcN72635 ) != "C"
                jvcN72635 := JR_Caught( jvcN72635 )
                IF JR_InstanceOf( jvcN72635, "LicensingException" )
                l_e := jvcN72635
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "OrderTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN72635, "Exception" )
                l_e := jvcN72635
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "OrderTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN72635 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



