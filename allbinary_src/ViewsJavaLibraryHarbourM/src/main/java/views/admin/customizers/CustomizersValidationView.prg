// Generated Code Do Not Modify
// package views.admin.customizers
#include "hbclass.ch"

CREATE CLASS CustomizersValidationView INHERIT CustomizersView
   VAR f_logUtil
   METHOD initFields_CustomizersValidationView()
   METHOD jifaces()
   METHOD jinit_CustomizersValidationView_1(l_transformInfoInterface)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS CustomizersValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomizersValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomizersValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomizersValidationView_jstatics
   RETURN Self

METHOD initFields_CustomizersValidationView() CLASS CustomizersValidationView
   CustomizersValidationView_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS CustomizersValidationView
   RETURN " ValidationComponentInterface " + ::CustomizersView:jifaces()

    
METHOD jinit_CustomizersValidationView_1(l_transformInfoInterface) CLASS CustomizersValidationView
        ::CustomizersView:jinit_CustomizersView_1( l_transformInfoInterface )
        ::initFields_CustomizersValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS CustomizersValidationView
   LOCAL jvrv, jvx := "", jvcN70099, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ( Self:f_customizersVector:size_0() > 0 )
                jvrv := .T.
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                jvrv := .F.
            jvx := "r"
            Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN70099
            IF ValType( jvcN70099 ) != "C"
                jvcN70099 := JR_Caught( jvcN70099 )
                IF JR_InstanceOf( jvcN70099, "Exception" )
                l_e := jvcN70099
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to validate", Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN70099 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS CustomizersValidationView
   LOCAL jvrv, jvx := "", jvcN70393, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := e"No Customizers"
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70393
            IF ValType( jvcN70393 ) != "C"
                jvcN70393 := JR_Caught( jvcN70393 )
                IF JR_InstanceOf( jvcN70393, "Exception" )
                l_e := jvcN70393
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( e"Failed to generate validation error info", Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Error Getting Validation Info"
                ELSE
                    Break( jvcN70393 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS CustomizersValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS CustomizersValidationView
        RETURN NIL

    
METHOD getTransformInfoInterface_0() CLASS CustomizersValidationView
        RETURN ::CustomizersView:getTransformInfoInterface_0()



