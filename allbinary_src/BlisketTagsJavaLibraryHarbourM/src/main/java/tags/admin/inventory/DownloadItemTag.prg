// Generated Code Do Not Modify
// package tags.admin.inventory
#include "hbclass.ch"

CREATE CLASS DownloadItemTag INHERIT StoreValidationTransformTag
   METHOD initFields_DownloadItemTag()
   METHOD jinit_DownloadItemTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS DownloadItemTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION DownloadItemTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DownloadItemTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DownloadItemTag_jstatics
   RETURN Self

METHOD initFields_DownloadItemTag() CLASS DownloadItemTag
   DownloadItemTag_jcls()
   RETURN Self

    
METHOD jinit_DownloadItemTag_0() CLASS DownloadItemTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_DownloadItemTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS DownloadItemTag
   LOCAL jvrv, jvx := "", jvcN67441, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 )
                    ::setName_1( e"Add Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.download.AddFileValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DELETE ) == 0 )
                    ::setName_1( e"Delete Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.download.DeleteFileValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_EDIT ) == 0 )
                    ::setName_1( e"Edit Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.download.EditValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_NEW ) == 0 )
                    ::setName_1( e"New Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.download.NewValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_UPDATE ) == 0 )
                    ::setName_1( e"Update Inventory Item Validation View" )
                    ::setObjectFile_1( e"views.admin.inventory.download.UpdateFileValidationView" )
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
            RETURN JR_GetStatic( "DownloadItemTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN67441, "Exception" )
                l_e := jvcN67441
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "DownloadItemTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67441 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



