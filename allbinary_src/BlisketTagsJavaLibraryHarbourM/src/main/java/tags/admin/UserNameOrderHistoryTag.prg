// Generated Code Do Not Modify
// package tags.admin
#include "hbclass.ch"

CREATE CLASS UserNameOrderHistoryTag INHERIT StoreValidationTransformTag
   VAR f_status
   METHOD initFields_UserNameOrderHistoryTag()
   METHOD jinit_UserNameOrderHistoryTag_0()
   METHOD setStatus_1(l_value)
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS UserNameOrderHistoryTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserNameOrderHistoryTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserNameOrderHistoryTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserNameOrderHistoryTag_jstatics
   RETURN Self

METHOD initFields_UserNameOrderHistoryTag() CLASS UserNameOrderHistoryTag
   UserNameOrderHistoryTag_jcls()
   RETURN Self

    
METHOD jinit_UserNameOrderHistoryTag_0() CLASS UserNameOrderHistoryTag
        ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0(  )
        ::initFields_UserNameOrderHistoryTag()
   RETURN Self

    
METHOD setStatus_1(l_value) CLASS UserNameOrderHistoryTag
        Self:f_status := l_value
    RETURN NIL

    
METHOD doStartTag_0() CLASS UserNameOrderHistoryTag
   LOCAL jvrv, jvx := "", jvcN67512, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setName_1( e"Range Order History View" )
            ::setObjectFile_1( e"views.admin.orderhistory.UserNameOrderHistoryView" )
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
        RECOVER USING jvcN67512
            IF ValType( jvcN67512 ) != "C"
                jvcN67512 := JR_Caught( jvcN67512 )
                IF JR_InstanceOf( jvcN67512, "Exception" )
                l_e := jvcN67512
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "UserNameOrderHistoryTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67512 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



