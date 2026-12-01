// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.bodies.generic.title
#include "hbclass.ch"

CREATE CLASS EditTitleBodyValidationView INHERIT TitleBodyCustomizerView
   VAR f_logUtil
   MESSAGE initFields_EditTitleBodyValidationView METHOD jm1()
   METHOD jifaces()
   METHOD jinit_EditTitleBodyValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditTitleBodyValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditTitleBodyValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditTitleBodyValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditTitleBodyValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS EditTitleBodyValidationView
   EditTitleBodyValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditTitleBodyValidationView
   RETURN " ValidationComponentInterface " + ::TitleBodyCustomizerView:jifaces()

    
METHOD jinit_EditTitleBodyValidationView_1(l_transformInfoInterface) CLASS EditTitleBodyValidationView
        ::TitleBodyCustomizerView:jinit_TitleBodyCustomizerView_1( l_transformInfoInterface )
        ::initFields_EditTitleBodyValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS EditTitleBodyValidationView
   LOCAL l_document, l_isValid, jvrv, jvx := "", jvcN70553, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_document := CustomizerUtil_jcls():getInstance_0():getViewDataForComponentsInObjectConfig_1( ::getTransformInfoInterface_0() )
            Self:f_titleBody := TitleBodyValidation():jinit_TitleBodyValidation_1( l_document )
            l_isValid := Self:f_titleBody:isValid_0()
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70553
            IF ValType( jvcN70553 ) != "C"
                jvcN70553 := JR_Caught( jvcN70553 )
                IF JR_InstanceOf( jvcN70553, "Exception" )
                l_e := jvcN70553
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70553 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditTitleBodyValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70934, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_titleBody:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70934
            IF ValType( jvcN70934 ) != "C"
                jvcN70934 := JR_Caught( jvcN70934 )
                IF JR_InstanceOf( jvcN70934, "Exception" )
                l_e := jvcN70934
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70934 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditTitleBodyValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditTitleBodyValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditTitleBodyValidationView
        RETURN ::TitleBodyCustomizerView:getTransformInfoInterface_0()



