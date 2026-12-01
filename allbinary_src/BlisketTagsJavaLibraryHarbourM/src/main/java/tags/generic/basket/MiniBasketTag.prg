// Generated Code Do Not Modify
// package tags.generic.basket
#include "hbclass.ch"

CREATE CLASS MiniBasketTag INHERIT StoreValidationTransformTag
   METHOD initFields_MiniBasketTag()
   METHOD jinit_MiniBasketTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS MiniBasketTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MiniBasketTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MiniBasketTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MiniBasketTag_jstatics
   RETURN Self

METHOD initFields_MiniBasketTag() CLASS MiniBasketTag
   MiniBasketTag_jcls()
   RETURN Self

    
METHOD jinit_MiniBasketTag_0() CLASS MiniBasketTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_MiniBasketTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS MiniBasketTag
   LOCAL jvrv, jvx := "", jvcN67441, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setName_1( e"Mini Basket View" )
            ::setObjectFile_1( e"views.generic.basket.mini.ValidationView" )
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67441
            IF ValType( jvcN67441 ) != "C"
                jvcN67441 := JR_Caught( jvcN67441 )
                IF JR_InstanceOf( jvcN67441, "LicensingException" )
                l_e := jvcN67441
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "MiniBasketTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67441, "Exception" )
                l_e := jvcN67441
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "MiniBasketTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67441 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



