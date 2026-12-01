// Generated Code Do Not Modify
// package tags.generic.address.billing
#include "hbclass.ch"

CREATE CLASS BillingAddressTag INHERIT StoreValidationTransformTag
   METHOD initFields_BillingAddressTag()
   METHOD jinit_BillingAddressTag_0()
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
   RETURN Self

    
METHOD jinit_BillingAddressTag_0() CLASS BillingAddressTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_BillingAddressTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS BillingAddressTag
   LOCAL jvrv, jvx := "", jvcN67864, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Basic Billing Address View" )
                    ::setObjectFile_1( e"views.generic.address.billing.ValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_EDIT ) == 0 )
                    ::setName_1( e"Basic Billing Address View" )
                    ::setObjectFile_1( e"views.generic.address.billing.EditValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_NEW ) == 0 )
                    ::setName_1( e"Basic Billing Address View" )
                    ::setObjectFile_1( e"views.generic.address.billing.NewValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 )
                    ::setName_1( e"Basic Billing Address View" )
                    ::setObjectFile_1( e"views.generic.address.billing.AddValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DELETE ) == 0 )
                    ::setName_1( e"Basic Billing Address View" )
                    ::setObjectFile_1( e"views.generic.address.billing.DeleteValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( BillingAddressData_jcls():f_SELECT ) == 0 )
                    ::setName_1( e"Basic Billing Address View" )
                    ::setObjectFile_1( e"views.generic.address.billing.SelectValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( BillingAddressData_jcls():f_SETTOSHIPPINGADDRESS ) == 0 )
                    ::setName_1( e"Basic Billing Address View" )
                    ::setObjectFile_1( e"views.generic.address.billing.SetValidationView" )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67864
            IF ValType( jvcN67864 ) != "C"
                jvcN67864 := JR_Caught( jvcN67864 )
                IF JR_InstanceOf( jvcN67864, "LicensingException" )
                l_e := jvcN67864
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "BillingAddressTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67864, "Exception" )
                l_e := jvcN67864
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "BillingAddressTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67864 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



