// Generated Code Do Not Modify
// package tags.generic.user
#include "hbclass.ch"

CREATE CLASS UsersTag INHERIT StoreValidationTransformTag
   VAR f_role
   METHOD initFields_UsersTag()
   METHOD jinit_UsersTag_0()
   METHOD setRole_1(l_value)
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS UsersTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UsersTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UsersTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UsersTag_jstatics
   RETURN Self

METHOD initFields_UsersTag() CLASS UsersTag
   UsersTag_jcls()
   RETURN Self

    
METHOD jinit_UsersTag_0() CLASS UsersTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_UsersTag()
   RETURN Self

    
METHOD setRole_1(l_value) CLASS UsersTag
        Self:f_role := l_value
    RETURN NIL

    
METHOD doStartTag_0() CLASS UsersTag
   LOCAL jvrv, jvx := "", jvcN67548, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setName_1( e"Generic Users View" )
            ::setObjectFile_1( e"views.generic.user.UsersValidationView" )
            IF ( ::getCommand_0() != NIL )
                ::getPropertiesHashMap_0():put_2( UserRoleData_jcls():f_NAME, Self:f_role )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67548
            IF ValType( jvcN67548 ) != "C"
                jvcN67548 := JR_Caught( jvcN67548 )
                IF JR_InstanceOf( jvcN67548, "Exception" )
                l_e := jvcN67548
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "UsersTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67548 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



