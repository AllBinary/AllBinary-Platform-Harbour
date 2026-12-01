// Generated Code Do Not Modify
// package tags.admin.payment.gateway
#include "hbclass.ch"

CREATE CLASS ViewTag INHERIT StoreValidationTransformTag
   METHOD initFields_ViewTag()
   METHOD jinit_ViewTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS ViewTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewTag_jstatics
   RETURN Self

METHOD initFields_ViewTag() CLASS ViewTag
   ViewTag_jcls()
   RETURN Self

    
METHOD jinit_ViewTag_0() CLASS ViewTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_ViewTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS ViewTag
   LOCAL jvrv, jvx := "", jvcN67387, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Validation Gateway View" )
                    ::setObjectFile_1( e"views.admin.payment.gateway.GatewayValidationView" )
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
            RETURN JR_GetStatic( "ViewTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67387 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



