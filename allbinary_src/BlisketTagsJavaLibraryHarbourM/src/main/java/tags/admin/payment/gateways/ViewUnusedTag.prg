// Generated Code Do Not Modify
// package tags.admin.payment.gateways
#include "hbclass.ch"

CREATE CLASS ViewUnusedTag INHERIT StoreValidationTransformTag
   METHOD initFields_ViewUnusedTag()
   METHOD jinit_ViewUnusedTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS ViewUnusedTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewUnusedTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewUnusedTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewUnusedTag_jstatics
   RETURN Self

METHOD initFields_ViewUnusedTag() CLASS ViewUnusedTag
   ViewUnusedTag_jcls()
   RETURN Self

    
METHOD jinit_ViewUnusedTag_0() CLASS ViewUnusedTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_ViewUnusedTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS ViewUnusedTag
   LOCAL jvrv, jvx := "", jvcN67387, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Validation User View" )
                    ::setObjectFile_1( e"views.admin.payment.gateways.SelectNewValidationView" )
                ELSE
                    Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View Command: " + JR_Str( ::getCommand_0() ) ) ) ) )
                ENDIF
                jvrv := ::StoreValidationTransformTag:doStartTag_0()
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Command Null" ) ) )
        RECOVER USING jvcN67387
            IF ValType( jvcN67387 ) != "C"
                jvcN67387 := JR_Caught( jvcN67387 )
                IF JR_InstanceOf( jvcN67387, "Exception" )
                l_e := jvcN67387
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ViewUnusedTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67387 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



