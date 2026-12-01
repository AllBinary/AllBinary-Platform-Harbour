// Generated Code Do Not Modify
// package tags.admin.inventory
#include "hbclass.ch"

CREATE CLASS InventoryTag INHERIT StoreValidationTransformTag
   METHOD initFields_InventoryTag()
   METHOD jinit_InventoryTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS InventoryTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InventoryTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InventoryTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InventoryTag_jstatics
   RETURN Self

METHOD initFields_InventoryTag() CLASS InventoryTag
   InventoryTag_jcls()
   RETURN Self

    
METHOD jinit_InventoryTag_0() CLASS InventoryTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_InventoryTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS InventoryTag
   LOCAL jvrv, jvx := "", jvcN67724, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 )
                    ::setName_1( e"Add Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.AddFileValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DELETE ) == 0 )
                    ::setName_1( e"Delete Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.DeleteFileValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_EDIT ) == 0 )
                    ::setName_1( e"Edit Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.EditValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_NEW ) == 0 )
                    ::setName_1( e"New Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.NewValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_UPDATE ) == 0 )
                    ::setName_1( e"Update Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.UpdateFileValidationView" )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67724
            IF ValType( jvcN67724 ) != "C"
                jvcN67724 := JR_Caught( jvcN67724 )
                IF JR_InstanceOf( jvcN67724, "LicensingException" )
                l_e := jvcN67724
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "InventoryTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67724, "Exception" )
                l_e := jvcN67724
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "InventoryTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67724 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



