// Generated Code Do Not Modify
// package tags.generic.shipping
#include "hbclass.ch"

CREATE CLASS ShippingMethodsTag INHERIT StoreValidationTransformTag
   METHOD initFields_ShippingMethodsTag()
   METHOD jinit_ShippingMethodsTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS ShippingMethodsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ShippingMethodsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShippingMethodsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShippingMethodsTag_jstatics
   RETURN Self

METHOD initFields_ShippingMethodsTag() CLASS ShippingMethodsTag
   ShippingMethodsTag_jcls()
   RETURN Self

    
METHOD jinit_ShippingMethodsTag_0() CLASS ShippingMethodsTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_ShippingMethodsTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS ShippingMethodsTag
   LOCAL jvrv, jvx := "", jvcN67445, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                ::setName_1( e"Basic Shipping View" )
                ::setObjectFile_1( e"views.generic.shipping.ValidationView" )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67445
            IF ValType( jvcN67445 ) != "C"
                jvcN67445 := JR_Caught( jvcN67445 )
                IF JR_InstanceOf( jvcN67445, "LicensingException" )
                l_e := jvcN67445
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ShippingMethodsTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67445, "Exception" )
                l_e := jvcN67445
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ShippingMethodsTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67445 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



