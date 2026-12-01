// Generated Code Do Not Modify
// package tags.admin.payment.gateways
#include "hbclass.ch"

CREATE CLASS ViewExistingTag INHERIT StoreValidationTransformTag
   METHOD initFields_ViewExistingTag()
   METHOD jinit_ViewExistingTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS ViewExistingTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ViewExistingTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ViewExistingTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ViewExistingTag_jstatics
   RETURN Self

METHOD initFields_ViewExistingTag() CLASS ViewExistingTag
   ViewExistingTag_jcls()
   RETURN Self

    
METHOD jinit_ViewExistingTag_0() CLASS ViewExistingTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_ViewExistingTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS ViewExistingTag
   LOCAL jvrv, jvx := "", jvcN67387, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Validation User View" )
                    ::setObjectFile_1( e"views.admin.payment.gateways.SelectExistingValidationView" )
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
            RETURN JR_GetStatic( "ViewExistingTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67387 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



