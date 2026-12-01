// Generated Code Do Not Modify
// package tags.generic.payment
#include "hbclass.ch"

CREATE CLASS PaymentTag INHERIT StoreValidationTransformTag
   METHOD initFields_PaymentTag()
   METHOD jinit_PaymentTag_0()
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
   RETURN Self

    
METHOD jinit_PaymentTag_0() CLASS PaymentTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_PaymentTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS PaymentTag
   LOCAL jvrv, jvx := "", jvcN67534, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setName_1( e"Basic Payment View" )
            ::setObjectFile_1( e"views.generic.payment.ValidationView" )
            IF ( ::getCommand_0() != NIL )
                IF ( ( ( ::getCommand_0():compareTo_1( PaymentData_jcls():f_VIEW ) == 0 ) .OR. ( ::getCommand_0():compareTo_1( PaymentData_jcls():f_CHANGE ) == 0 ) ) .OR. ( ::getCommand_0():compareTo_1( PaymentData_jcls():f_ADDNEW ) == 0 ) )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DELETE ) == 0 )
                    jvrv := Self:f_EVAL_BODY_INCLUDE
                    jvx := "r"
                    Break( JR_Esc() )
                ELSEIF ( ::getCommand_0():compareTo_1( PaymentData_jcls():f_SELECT ) == 0 )
                    jvrv := Self:f_EVAL_BODY_INCLUDE
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67534
            IF ValType( jvcN67534 ) != "C"
                jvcN67534 := JR_Caught( jvcN67534 )
                IF JR_InstanceOf( jvcN67534, "LicensingException" )
                l_e := jvcN67534
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "PaymentTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67534, "Exception" )
                l_e := jvcN67534
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "PaymentTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67534 )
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



