// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.bodies.generic.title
#include "hbclass.ch"

CREATE CLASS NewTitleBodyValidationView INHERIT TitleBodyCustomizerView
   VAR f_logUtil
   MESSAGE initFields_NewTitleBodyValidationView METHOD jm1()
   METHOD jifaces()
   METHOD jinit_NewTitleBodyValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS NewTitleBodyValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NewTitleBodyValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewTitleBodyValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewTitleBodyValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS NewTitleBodyValidationView
   NewTitleBodyValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS NewTitleBodyValidationView
   RETURN " ValidationComponentInterface " + ::TitleBodyCustomizerView:jifaces()

    
METHOD jinit_NewTitleBodyValidationView_1(l_transformInfoInterface) CLASS NewTitleBodyValidationView
        ::TitleBodyCustomizerView:jinit_TitleBodyCustomizerView_1( l_transformInfoInterface )
        ::initFields_NewTitleBodyValidationView()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( ( e"View Name: " + l_transformInfoInterface:getName_0() ), Self, e"NewTitleBodyValidationView()" )
        ENDIF
        Self:f_titleBody := TitleBodyValidation():jinit_TitleBodyValidation_0()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS NewTitleBodyValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS NewTitleBodyValidationView
   LOCAL jvrv, jvx := "", jvcN70849, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"View Name: " + ::getTransformInfoInterface_0():getName_0() ), Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            // {
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self:f_titleBody )
            // }
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70849
            IF ValType( jvcN70849 ) != "C"
                jvcN70849 := JR_Caught( jvcN70849 )
                IF JR_InstanceOf( jvcN70849, "Exception" )
                l_e := jvcN70849
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70849 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS NewTitleBodyValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71306, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_titleBody:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71306
            IF ValType( jvcN71306 ) != "C"
                jvcN71306 := JR_Caught( jvcN71306 )
                IF JR_InstanceOf( jvcN71306, "Exception" )
                l_e := jvcN71306
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN71306 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS NewTitleBodyValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS NewTitleBodyValidationView
        RETURN NIL

    
METHOD view_0() CLASS NewTitleBodyValidationView
        RETURN ValidationOnlyTempUtil_jcls():getInstance_0():view_1( Self )

    
METHOD getTransformInfoInterface_0() CLASS NewTitleBodyValidationView
        RETURN ::TitleBodyCustomizerView:getTransformInfoInterface_0()



