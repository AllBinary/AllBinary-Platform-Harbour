// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS OrderHistoryTag INHERIT TableTag
   VAR f_logUtil
   VAR f_status
   METHOD initFields_OrderHistoryTag()
   METHOD jinit_OrderHistoryTag_0()
   METHOD setStatus_1(l_value)
   METHOD setOrderStatus_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS OrderHistoryTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION OrderHistoryTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OrderHistoryTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OrderHistoryTag_jstatics
   RETURN Self

METHOD initFields_OrderHistoryTag() CLASS OrderHistoryTag
   OrderHistoryTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_OrderHistoryTag_0() CLASS OrderHistoryTag
   ::TableTag:jinit_TableTag_0()
   ::initFields_OrderHistoryTag()
        ::setTagHelperFactory_1( OrderHistoryHelperFactory():jinit_OrderHistoryHelperFactory_0() )
        ::setTagRequestHelperFactory_1( OrderHistoryRequestHelperFactory():jinit_OrderHistoryRequestHelperFactory_0() )
   RETURN Self

    
METHOD setStatus_1(l_value) CLASS OrderHistoryTag
        Self:f_status := l_value
    RETURN NIL

    
METHOD setOrderStatus_0() CLASS OrderHistoryTag
   LOCAL l_request, l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", l_methodParams, l_methodArgs, jvcN70233, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_request := Self:f_pageContext:getRequest_0()
            l_anyType := OrderHistoryRequestHelperFactory():jinit_OrderHistoryRequestHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            IF ( Self:f_status == NIL )
                l_helperClass := JR_GetClass( l_anyType )
                l_method := l_helperClass:getMethod_2( e"setOrderStatus", NIL )
                l_result := l_method:invoke_2( l_anyType, NIL )
                jvrv := l_result
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                l_helperClass := JR_GetClass( l_anyType )
                l_methodParams := { JR_GetClass( Self:f_status ) }
                l_method := l_helperClass:getMethod_2( e"setOrderStatus", l_methodParams )
                l_methodArgs := { Self:f_status }
                l_result := l_method:invoke_2( l_anyType, l_methodArgs )
                jvrv := l_result
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN70233
            IF ValType( jvcN70233 ) != "C"
                jvcN70233 := JR_Caught( jvcN70233 )
                IF JR_InstanceOf( jvcN70233, "LicensingException" )
                l_e := jvcN70233
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70233, "Exception" )
                l_e := jvcN70233
            l_error := e"Failed to set Order Status"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setOrderStatus()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70233 )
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

    
METHOD doStartTag_0() CLASS OrderHistoryTag
   LOCAL jvrv, jvx := "", jvcN71158, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::isEnabled_0()
                IF ( ::getCommand_0() != NIL )
                    ::getPropertiesHashMap_0():put_2( OrderHistoryData_jcls():f_STATUS, Self:f_status )
                    IF ( ::getCommand_0():compareTo_1( OrderHistoryData_jcls():f_SETSTATUS ) == 0 )
                        ::setOrderStatus_0()
                    ELSE
                        jvrv := ::TableTag:doStartTag_0()
                        jvx := "r"
                        Break( JR_Esc() )
                    ENDIF
                ENDIF
            ENDIF
            jvrv := JR_GetStatic( "OrderHistoryTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71158
            IF ValType( jvcN71158 ) != "C"
                jvcN71158 := JR_Caught( jvcN71158 )
                IF JR_InstanceOf( jvcN71158, "LicensingException" )
                l_e := jvcN71158
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "OrderHistoryTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71158, "Exception" )
                l_e := jvcN71158
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "OrderHistoryTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71158 )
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



