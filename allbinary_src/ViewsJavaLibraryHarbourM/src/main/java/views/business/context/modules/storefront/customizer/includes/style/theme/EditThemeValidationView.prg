// Generated Code Do Not Modify
// package views.business.context.modules.storefront.customizer.includes.style.theme
#include "hbclass.ch"

CREATE CLASS EditThemeValidationView INHERIT ThemeCustomizerView
   VAR f_logUtil
   METHOD initFields_EditThemeValidationView()
   METHOD jifaces()
   METHOD jinit_EditThemeValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS EditThemeValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditThemeValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditThemeValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditThemeValidationView_jstatics
   RETURN Self

METHOD initFields_EditThemeValidationView() CLASS EditThemeValidationView
   EditThemeValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS EditThemeValidationView
   RETURN " ValidationComponentInterface " + ::ThemeCustomizerView:jifaces()

    
METHOD jinit_EditThemeValidationView_1(l_transformInfoInterface) CLASS EditThemeValidationView
        ::ThemeCustomizerView:jinit_ThemeCustomizerView_1( l_transformInfoInterface )
        ::initFields_EditThemeValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS EditThemeValidationView
   LOCAL l_isValid, l_categoryFactoryInterface, l_categoryLoaderInterface, l_rootStoreThemeCategoryInterface, l_storeThemeCategoryInterface, l_domNodeInterface, l_document, l_documentString, jvrv, jvx := "", jvcN71128, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_isValid := .T.
            l_categoryFactoryInterface := StoreThemeCategoryFactory():jinit_StoreThemeCategoryFactory_1( ::getTransformInfoInterface_0() )
            l_categoryLoaderInterface := CategoryLoaderFactory_jcls():getInstance_1( l_categoryFactoryInterface )
            l_rootStoreThemeCategoryInterface := l_categoryFactoryInterface:getRootInstance_0()
            l_storeThemeCategoryInterface := l_categoryLoaderInterface:getAll_1( l_rootStoreThemeCategoryInterface )
            Self:f_validationInterface := StoreThemeCategoryPathValidationView():jinit_StoreThemeCategoryPathValidationView_1( l_storeThemeCategoryInterface )
            l_isValid := Self:f_validationInterface:isValid_0()
            l_domNodeInterface := Self:f_validationInterface
            l_document := DomDocumentHelper_jcls():create_0()
            l_document:appendChild_1( l_domNodeInterface:toXmlNode_1( l_document ) )
            l_documentString := XmlDocumentHelper_jcls():toString_1( l_document )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:putF_3( ( e"Setting Data: " + l_documentString ), Self, Self:f_commonStrings:f_CONSTRUCTOR )
            ENDIF
            ::getTransformInfoInterface_0():setData_1( l_documentString )
            jvrv := l_isValid
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71128
            IF ValType( jvcN71128 ) != "C"
                jvcN71128 := JR_Caught( jvcN71128 )
                IF JR_InstanceOf( jvcN71128, "Exception" )
                l_e := jvcN71128
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN71128 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS EditThemeValidationView
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN72095, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( Self:f_validationInterface:validationInfo_0() )
            jvrv := l_stringBuffer:toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72095
            IF ValType( jvcN72095 ) != "C"
                jvcN72095 := JR_Caught( jvcN72095 )
                IF JR_InstanceOf( jvcN72095, "Exception" )
                l_e := jvcN72095
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN72095 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS EditThemeValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditThemeValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS EditThemeValidationView
        RETURN ::ThemeCustomizerView:getTransformInfoInterface_0()



