// Generated Code Do Not Modify
// package tags.admin.storefront
#include "hbclass.ch"

CREATE CLASS StoreFrontTag INHERIT StoreValidationTransformTag
   METHOD initFields_StoreFrontTag()
   METHOD jinit_StoreFrontTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS StoreFrontTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreFrontTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreFrontTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreFrontTag_jstatics
   RETURN Self

METHOD initFields_StoreFrontTag() CLASS StoreFrontTag
   StoreFrontTag_jcls()
   RETURN Self

    
METHOD jinit_StoreFrontTag_0() CLASS StoreFrontTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_StoreFrontTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS StoreFrontTag
   LOCAL jvrv, jvx := "", jvcN67441, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 )
                    ::setName_1( e"Add Validation StoreFront View" )
                    ::setObjectFile_1( e"views.admin.storefront.AddValidationStoreFrontView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"View not implemented" ) ) )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_EDIT ) == 0 )
                    ::setName_1( e"Edit Validation StoreFront View" )
                    ::setObjectFile_1( e"views.admin.storefront.EditValidationStoreFrontView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_UPDATE ) == 0 )
                    ::setName_1( e"Update Validation StoreFront View" )
                    ::setObjectFile_1( e"views.admin.storefront.UpdateValidationStoreFrontView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DELETE ) == 0 )
                    ::setName_1( e"Delete Validation StoreFront View" )
                    ::setObjectFile_1( e"views.admin.storefront.DeleteValidationStoreFrontView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_BACKUP ) == 0 )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"View not implemented" ) ) )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_RESTORE ) == 0 )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"View not implemented" ) ) )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DROP ) == 0 )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"View not implemented" ) ) )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_CREATE ) == 0 )
                    Break( JR_Throwable( Exception():jinit_Exception_1( e"View not implemented" ) ) )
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
            RETURN JR_GetStatic( "StoreFrontTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67441, "Exception" )
                l_e := jvcN67441
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StoreFrontTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67441 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



