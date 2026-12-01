// Generated Code Do Not Modify
// package views.admin.workflow
#include "hbclass.ch"

CREATE CLASS UpdateView INHERIT WorkFlowView
   VAR f_logUtil
   METHOD initFields_UpdateView()
   METHOD jifaces()
   METHOD jinit_UpdateView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS UpdateView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UpdateView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UpdateView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UpdateView_jstatics
   RETURN Self

METHOD initFields_UpdateView() CLASS UpdateView
   UpdateView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS UpdateView
   RETURN " ValidationComponentInterface " + ::WorkFlowView:jifaces()

    
METHOD jinit_UpdateView_1(l_transformInfoInterface) CLASS UpdateView
        ::WorkFlowView:jinit_WorkFlowView_1( l_transformInfoInterface )
        ::initFields_UpdateView()
   RETURN Self

    
METHOD isValid_0() CLASS UpdateView
   LOCAL jvrv, jvx := "", jvcN70162, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70162
            IF ValType( jvcN70162 ) != "C"
                jvcN70162 := JR_Caught( jvcN70162 )
                IF JR_InstanceOf( jvcN70162, "Exception" )
                l_e := jvcN70162
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70162 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS UpdateView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70401, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70401
            IF ValType( jvcN70401 ) != "C"
                jvcN70401 := JR_Caught( jvcN70401 )
                IF JR_InstanceOf( jvcN70401, "Exception" )
                l_e := jvcN70401
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70401 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS UpdateView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS UpdateView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS UpdateView
        RETURN ::WorkFlowView:getTransformInfoInterface_0()



