// Generated Code Do Not Modify
// package tags.admin
#include "hbclass.ch"

CREATE CLASS UserTag INHERIT StoreValidationTransformTag
   VAR f_role
   METHOD initFields_UserTag()
   METHOD jinit_UserTag_0()
   METHOD setRole_1(l_value)
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS UserTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserTag_jstatics
   RETURN Self

METHOD initFields_UserTag() CLASS UserTag
   UserTag_jcls()
   RETURN Self

    
METHOD jinit_UserTag_0() CLASS UserTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_UserTag()
   RETURN Self

    
METHOD setRole_1(l_value) CLASS UserTag
        Self:f_role := l_value
        ::getPropertiesHashMap_0():put_2( UserRoleData_jcls():f_NAME, Self:f_role )
    RETURN NIL

    
METHOD doStartTag_0() CLASS UserTag
   LOCAL jvrv, jvx := "", jvcN68108, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_NEW ) == 0 )
                    ::setName_1( e"New User View" )
                    ::setObjectFile_1( e"views.admin.user.NewUserView" )
                ELSEIF ( ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 ) .OR. ( ::getCommand_0():compareTo_1( SqlStrings_jcls():getInstance_0():f_INSERT_INTO ) == 0 ) )
                    ::setName_1( e"Add Validation User View" )
                    ::setObjectFile_1( e"views.admin.user.AddValidationUserView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Validation User View" )
                    ::setObjectFile_1( e"views.admin.user.ViewValidationUserView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_EDIT ) == 0 )
                    ::setName_1( e"Validation User View" )
                    ::setObjectFile_1( e"views.admin.user.EditValidationUserView" )
                ELSEIF ( ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_UPDATE ) == 0 ) .OR. ( ::getCommand_0():compareTo_1( SqlStrings_jcls():getInstance_0():f_UPDATE ) == 0 ) )
                    ::setName_1( e"Update Validation User View" )
                    ::setObjectFile_1( e"views.admin.user.UpdateValidationUserView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DELETE ) == 0 )
                    ::setName_1( e"Delete Validation User View" )
                    ::setObjectFile_1( e"views.admin.user.DeleteValidationUserView" )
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
        RECOVER USING jvcN68108
            IF ValType( jvcN68108 ) != "C"
                jvcN68108 := JR_Caught( jvcN68108 )
                IF JR_InstanceOf( jvcN68108, "Exception" )
                l_e := jvcN68108
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "UserTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN68108 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



