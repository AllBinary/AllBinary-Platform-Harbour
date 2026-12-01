// Generated Code Do Not Modify
// package tags.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS TaxAddressTag INHERIT StoreValidationTransformTag
   METHOD initFields_TaxAddressTag()
   METHOD jinit_TaxAddressTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS TaxAddressTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TaxAddressTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TaxAddressTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TaxAddressTag_jstatics
   RETURN Self

METHOD initFields_TaxAddressTag() CLASS TaxAddressTag
   TaxAddressTag_jcls()
   RETURN Self

    
METHOD jinit_TaxAddressTag_0() CLASS TaxAddressTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_TaxAddressTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS TaxAddressTag
   LOCAL jvrv, jvx := "", jvcN67450, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.TaxValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_NEW ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.NewValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.AddTaxValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_UPDATE ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.UpdateTaxValidationView" )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67450
            IF ValType( jvcN67450 ) != "C"
                jvcN67450 := JR_Caught( jvcN67450 )
                IF JR_InstanceOf( jvcN67450, "LicensingException" )
                l_e := jvcN67450
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "TaxAddressTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67450, "Exception" )
                l_e := jvcN67450
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "TaxAddressTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67450 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



