// Generated Code Do Not Modify
// package views.admin.workflow
#include "hbclass.ch"

CREATE CLASS EditValidationView INHERIT WorkFlowView
   VAR f_logUtil
   VAR f_workFlowName
   METHOD initFields_EditValidationView()
   METHOD jifaces()
   METHOD jinit_EditValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditValidationView_jstatics
   RETURN Self

METHOD initFields_EditValidationView() CLASS EditValidationView
   EditValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditValidationView
   RETURN " ValidationComponentInterface " + ::WorkFlowView:jifaces()

    
METHOD jinit_EditValidationView_1(l_transformInfoInterface) CLASS EditValidationView
   LOCAL l_httpTransformInfoInterface
        ::WorkFlowView:jinit_WorkFlowView_1( l_transformInfoInterface )
        ::initFields_EditValidationView()
        l_httpTransformInfoInterface := ::getTransformInfoInterface_0()
        Self:f_workFlowName := l_httpTransformInfoInterface:getPageContext_0():getRequest_0():getParameter_1( WorkFlowData_jcls():getInstance_0():f_NAME )
   RETURN Self

    
METHOD isValid_0() CLASS EditValidationView
   LOCAL jvrv, jvx := "", jvcN71962, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_workFlowName == NIL )
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            IF ( WorkFlowEntityFactory_jcls():getInstance_0():create2_0():get_2( Self:f_workFlowName, ::getTransformInfoInterface_0():getStoreName_0() ) == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"WorkFlow does not exist.", Self, Self:f_commonStrings:f_IS_VALID )
                ENDIF
                jvrv := .F.
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71962
            IF ValType( jvcN71962 ) != "C"
                jvcN71962 := JR_Caught( jvcN71962 )
                IF JR_InstanceOf( jvcN71962, "Exception" )
                l_e := jvcN71962
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate form", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71962 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN72465, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            IF ( Self:f_workFlowName == NIL )
                l_stringBuffer:append_1( e"WorkFlow name is invalid<br />" )
            ENDIF
            IF ( WorkFlowEntityFactory_jcls():getInstance_0():create2_0():get_2( Self:f_workFlowName, ::getTransformInfoInterface_0():getStoreName_0() ) == NIL )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                    Self:f_logUtil:putF_3( e"WorkFlow does not exist.", Self, e"validationInfo()" )
                ENDIF
                l_stringBuffer:append_1( e"WorkFlow does not exist<br />" )
            ENDIF
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72465
            IF ValType( jvcN72465 ) != "C"
                jvcN72465 := JR_Caught( jvcN72465 )
                IF JR_InstanceOf( jvcN72465, "Exception" )
                l_e := jvcN72465
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Validating Form"
                ELSE
                    Break( jvcN72465 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditValidationView
        RETURN ::WorkFlowView:getTransformInfoInterface_0()



