// Generated Code Do Not Modify
// package tags.admin
#include "hbclass.ch"

CREATE CLASS WorkFlowsTag INHERIT StoreValidationTransformTag
   METHOD initFields_WorkFlowsTag()
   METHOD jinit_WorkFlowsTag_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS WorkFlowsTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION WorkFlowsTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := WorkFlowsTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS WorkFlowsTag_jstatics
   RETURN Self

METHOD initFields_WorkFlowsTag() CLASS WorkFlowsTag
   WorkFlowsTag_jcls()
   RETURN Self

    
METHOD jinit_WorkFlowsTag_0() CLASS WorkFlowsTag
   ::StoreValidationTransformTag:jinit_StoreValidationTransformTag_0()
   ::initFields_WorkFlowsTag()
   RETURN Self

    
METHOD doStartTag_0() CLASS WorkFlowsTag
   LOCAL jvrv, jvx := "", jvcN67377, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( ::getCommand_0() != NIL )
                IF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_NEW ) == 0 )
                    ::setName_1( e"New WorkFlow View" )
                    ::setObjectFile_1( e"views.admin.workflow.NewView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_INSERT ) == 0 )
                    ::setName_1( e"Add Validation WorkFlow View" )
                    ::setObjectFile_1( e"views.admin.workflow.AddValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_VIEW ) == 0 )
                    ::setName_1( e"Validation WorkFlow View" )
                    ::setObjectFile_1( e"views.admin.workflow.WorkflowsValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( GLOBALS2_jcls():f_EDIT ) == 0 )
                    ::setName_1( e"Validation WorkFlow View" )
                    ::setObjectFile_1( e"views.admin.workflow.EditValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_UPDATE ) == 0 )
                    ::setName_1( e"Update Validation WorkFlow View" )
                    ::setObjectFile_1( e"views.admin.workflow.UpdateValidationView" )
                ELSEIF ( ::getCommand_0():compareTo_1( Self:f_commonStrings:f_DELETE ) == 0 )
                    ::setName_1( e"Delete Validation WorkFlow View" )
                    ::setObjectFile_1( e"views.admin.workflow.DeleteValidationView" )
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
        RECOVER USING jvcN67377
            IF ValType( jvcN67377 ) != "C"
                jvcN67377 := JR_Caught( jvcN67377 )
                IF JR_InstanceOf( jvcN67377, "Exception" )
                l_e := jvcN67377
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "WorkFlowsTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN67377 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



