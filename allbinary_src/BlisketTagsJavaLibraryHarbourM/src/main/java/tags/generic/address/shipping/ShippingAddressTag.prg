// Generated Code Do Not Modify
// package tags.generic.address.shipping
#include "hbclass.ch"

CREATE CLASS ShippingAddressTag INHERIT StoreValidationTransformTag
   VAR f_value
   METHOD initFields_ShippingAddressTag()
   METHOD jinit_ShippingAddressTag_0()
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
   RETURN Self

    
METHOD jinit_ShippingAddressTag_0() CLASS ShippingAddressTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_ShippingAddressTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS ShippingAddressTag
   LOCAL jvrv, jvx := "", jvcN67885, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.ViewShippingAddressesView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_EDIT ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.EditShippingAddressesView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_NEW ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.NewShippingAddressesView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.AddShippingAddressesView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DELETE ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.DeleteShippingAddressesView" )
                ELSEIF ( ::getCommand_0():compareTo_1( ShippingAddressData_jcls():f_SELECT ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.SelectShippingAddressesView" )
                ELSEIF ( ::getCommand_0():compareTo_1( ShippingAddressData_jcls():f_SETTOBILLINGADDRESS ) == 0 )
                    ::setName_1( e"Basic Shipping Address View" )
                    ::setObjectFile_1( e"views.generic.address.shipping.SetShippingAddressesView" )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67885
            IF ValType( jvcN67885 ) != "C"
                jvcN67885 := JR_Caught( jvcN67885 )
                IF JR_InstanceOf( jvcN67885, "LicensingException" )
                l_e := jvcN67885
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ShippingAddressTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67885, "Exception" )
                l_e := jvcN67885
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ShippingAddressTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67885 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



