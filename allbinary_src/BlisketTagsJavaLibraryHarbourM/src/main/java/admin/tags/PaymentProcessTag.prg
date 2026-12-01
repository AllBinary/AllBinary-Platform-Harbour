// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS PaymentProcessTag INHERIT StoreValidationTransformTag
   VAR f_logUtil
   METHOD initFields_PaymentProcessTag()
   METHOD jinit_PaymentProcessTag_0()
   METHOD process_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS PaymentProcessTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PaymentProcessTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PaymentProcessTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PaymentProcessTag_jstatics
   RETURN Self

METHOD initFields_PaymentProcessTag() CLASS PaymentProcessTag
   PaymentProcessTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_PaymentProcessTag_0() CLASS PaymentProcessTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_PaymentProcessTag()
   RETURN Self

    
METHOD process_0() CLASS PaymentProcessTag
   LOCAL l_anyType, l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70177, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_anyType := PaymentProcessHelperFactory():jinit_PaymentProcessHelperFactory_0():getInstance_2( ::getPropertiesHashMap_0(), Self:f_pageContext )
            l_helperClass := JR_GetClass( l_anyType )
            l_method := l_helperClass:getMethod_2( ::f_commonStrings:f_PROCESS, NIL )
            l_result := l_method:invoke_2( l_anyType, NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70177
            IF ValType( jvcN70177 ) != "C"
                jvcN70177 := JR_Caught( jvcN70177 )
                IF JR_InstanceOf( jvcN70177, "LicensingException" )
                l_e := jvcN70177
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_LICENSINGERROR )
                Self:f_logUtil:put_4( e"LicensingException", Self, Self:f_commonStrings:f_PROCESS, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70177, "Exception" )
                l_e := jvcN70177
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_PROCESS, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70177 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS PaymentProcessTag
   LOCAL jvrv, jvx := "", jvcN70841, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ( ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_AUTHORIZEORDEREVALBODYONERROR ) == 0 ) .OR. ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_AUTHORIZEORDERANDEVALBODY ) == 0 ) ) .OR. ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_AUTHORIZEFORMEVALBODYONERROR ) == 0 ) )
                Self:f_pageContext:getOut_0():print_1( ( JR_Str( ::process_0() ) + e"<br />" ) )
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
                Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such Payment Processing Command" ) ) )
            ENDIF
        RECOVER USING jvcN70841
            IF ValType( jvcN70841 ) != "C"
                jvcN70841 := JR_Caught( jvcN70841 )
                IF JR_InstanceOf( jvcN70841, "Exception" )
                l_e := jvcN70841
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "PaymentProcessTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN70841 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL



