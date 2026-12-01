// Generated Code Do Not Modify
// package tags.generic.order.history
#include "hbclass.ch"

CREATE CLASS OrderHistoryTag INHERIT StoreValidationTransformTag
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
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_OrderHistoryTag()
   RETURN Self

    
METHOD setStatus_1(l_value) CLASS OrderHistoryTag
        Self:f_status := l_value
    RETURN NIL

    
METHOD setOrderStatus_0() CLASS OrderHistoryTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70850, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := OrderHistoryHelperFactory():jinit_OrderHistoryHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), ::f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( e"setOrderStatus", NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70850
            IF ValType( jvcN70850 ) != "C"
                jvcN70850 := JR_Caught( jvcN70850 )
                IF JR_InstanceOf( jvcN70850, "LicensingException" )
                l_e := jvcN70850
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70850, "Exception" )
                l_e := jvcN70850
            l_error := e"Failed to view order table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"setOrderStatus()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70850 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS OrderHistoryTag
   LOCAL jvrv, jvx := "", jvcN71389, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setName_1( e"Basic Order History View" )
            ::setObjectFile_1( e"views.generic.order.history.ValidationView" )
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( OrderHistoryData_jcls():f_SETSTATUS ) == 0 )
                    ::getPropertiesHashMap_0():put_2( OrderHistoryData_jcls():f_STATUS, Self:f_status )
                    ::f_pageContext:getOut_0():print_1( ::setOrderStatus_0() )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN71389
            IF ValType( jvcN71389 ) != "C"
                jvcN71389 := JR_Caught( jvcN71389 )
                IF JR_InstanceOf( jvcN71389, "LicensingException" )
                l_e := jvcN71389
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "OrderHistoryTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN71389, "Exception" )
                l_e := jvcN71389
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "OrderHistoryTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN71389 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



