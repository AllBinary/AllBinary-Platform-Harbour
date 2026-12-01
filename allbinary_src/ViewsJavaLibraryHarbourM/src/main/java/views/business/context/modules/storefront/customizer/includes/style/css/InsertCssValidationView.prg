// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.style.css
#include "hbclass.ch"

CREATE CLASS InsertCssValidationView INHERIT CssCustomizerView
   VAR f_logUtil
   METHOD initFields_InsertCssValidationView()
   METHOD jifaces()
   METHOD jinit_InsertCssValidationView_1(l_transformInfoInterface)
   METHOD toXmlDoc_0()
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD view_0()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS InsertCssValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InsertCssValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InsertCssValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InsertCssValidationView_jstatics
   RETURN Self

METHOD initFields_InsertCssValidationView() CLASS InsertCssValidationView
   InsertCssValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS InsertCssValidationView
   RETURN " ValidationComponentInterface " + ::CssCustomizerView:jifaces()

    
METHOD jinit_InsertCssValidationView_1(l_transformInfoInterface) CLASS InsertCssValidationView
        ::CssCustomizerView:jinit_CssCustomizerView_1( l_transformInfoInterface )
        ::initFields_InsertCssValidationView()
   RETURN Self

    
METHOD toXmlDoc_0() CLASS InsertCssValidationView
        RETURN NIL

    
METHOD isValid_0() CLASS InsertCssValidationView
   LOCAL l_isValid, jvrv, jvx := "", jvcN70450, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( e"Started Validation", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            IF ( JR_Eq( l_isValid, .T. ) )
                CustomizerUtil_jcls():getInstance_0():insert_2( ::getTransformInfoInterface_0(), Self:f_styleValidationInterface )
            ENDIF
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70450
            IF ValType( jvcN70450 ) != "C"
                jvcN70450 := JR_Caught( jvcN70450 )
                IF JR_InstanceOf( jvcN70450, "Exception" )
                l_e := jvcN70450
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70450 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS InsertCssValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN70947, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70947
            IF ValType( jvcN70947 ) != "C"
                jvcN70947 := JR_Caught( jvcN70947 )
                IF JR_InstanceOf( jvcN70947, "Exception" )
                l_e := jvcN70947
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70947 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS InsertCssValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS InsertCssValidationView
        RETURN NIL

    
METHOD view_0() CLASS InsertCssValidationView
   LOCAL jvrv, jvx := "", jvcN71294, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := StoreCustomizerComponentUtil_jcls():getInstance_0():generate_2( Self:f_abeClientInformation, ::getTransformInfoInterface_0() )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71294
            IF ValType( jvcN71294 ) != "C"
                jvcN71294 := JR_Caught( jvcN71294 )
                IF JR_InstanceOf( jvcN71294, "Exception" )
                l_e := jvcN71294
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71294 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS InsertCssValidationView
        RETURN ::CssCustomizerView:getTransformInfoInterface_0()



