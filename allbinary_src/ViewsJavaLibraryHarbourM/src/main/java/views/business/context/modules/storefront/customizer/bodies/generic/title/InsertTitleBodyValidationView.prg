// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.bodies.generic.title
#include "hbclass.ch"

CREATE CLASS InsertTitleBodyValidationView INHERIT TitleBodyCustomizerView
   VAR f_logUtil
   MESSAGE initFields_InsertTitleBodyValidationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_InsertTitleBodyValidationView_1 METHOD jm2(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS InsertTitleBodyValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertTitleBodyValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertTitleBodyValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertTitleBodyValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS InsertTitleBodyValidationView
   InsertTitleBodyValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InsertTitleBodyValidationView
   RETURN " ValidationComponentInterface " + ::TitleBodyCustomizerView:jifaces()

    
METHOD jm2(l_transformInfoInterface) CLASS InsertTitleBodyValidationView
   LOCAL l_requestHashMap
        ::TitleBodyCustomizerView:jinit_TitleBodyCustomizerView_1( l_transformInfoInterface )
        ::initFields_InsertTitleBodyValidationView()
        l_requestHashMap := RequestParams():jinit_RequestParams_1( ::getPageContext_0() ):toHashMap_0()
        Self:f_titleBody := TitleBodyValidation():jinit_TitleBodyValidation_1( l_requestHashMap )
   RETURN Self

    
METHOD toXmlDoc_0() CLASS InsertTitleBodyValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS InsertTitleBodyValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN71050, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Started Validation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            l_isValid := Self:f_titleBody:isValid_0()
            IF ( JR_Eq( l_isValid, .T. ) )
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self:f_titleBody )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71050
            IF ValType( jvcN71050 ) != "C"
                jvcN71050 := JR_Caught( jvcN71050 )
                IF JR_InstanceOf( jvcN71050, "Exception" )
                l_e := jvcN71050
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71050 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS InsertTitleBodyValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN71546, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_titleBody:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71546
            IF ValType( jvcN71546 ) != "C"
                jvcN71546 := JR_Caught( jvcN71546 )
                IF JR_InstanceOf( jvcN71546, "Exception" )
                l_e := jvcN71546
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN71546 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS InsertTitleBodyValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS InsertTitleBodyValidationView
        RETURN NIL

    
METHOD view_0() CLASS InsertTitleBodyValidationView
   LOCAL jvrv, jvx := "", jvcN71931, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreCustomizerComponentUtil_jcls():getInstance_0():generate_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71931
            IF ValType( jvcN71931 ) != "C"
                jvcN71931 := JR_Caught( jvcN71931 )
                IF JR_InstanceOf( jvcN71931, "Exception" )
                l_e := jvcN71931
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71931 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS InsertTitleBodyValidationView
        RETURN ::TitleBodyCustomizerView:getTransformInfoInterface_0()



