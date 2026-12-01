// Generated Code Do Not Modify
// package taghelpers
#include "hbclass.ch"

CREATE CLASS ValidationViewHelper INHERIT ViewHelper
   VAR f_logUtil
   VAR f_viewInterface
   METHOD initFields_ValidationViewHelper()
   METHOD jifaces()
   METHOD jinit_ValidationViewHelper_2(l_hashMap, l_pageContext)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
ENDCLASS

CREATE CLASS ValidationViewHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidationViewHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationViewHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationViewHelper_jstatics
   RETURN Self

METHOD initFields_ValidationViewHelper() CLASS ValidationViewHelper
   ValidationViewHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS ValidationViewHelper
   RETURN " ValidationComponentInterface " + ::ViewHelper:jifaces()

    
METHOD jinit_ValidationViewHelper_2(l_hashMap, l_pageContext) CLASS ValidationViewHelper
        ::ViewHelper:jinit_ViewHelper_2( l_hashMap, l_pageContext )
        ::initFields_ValidationViewHelper()
        Self:f_viewInterface := ::getViewObject_0()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD isValid_0() CLASS ValidationViewHelper
   LOCAL jvrv, jvx := "", jvcN69631, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPER )
                Self:f_logUtil:putF_3( e"Started", Self, Self:f_commonStrings:f_IS_VALID )
            ENDIF
            jvrv := Self:f_viewInterface:isValid_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69631
            IF ValType( jvcN69631 ) != "C"
                jvcN69631 := JR_Caught( jvcN69631 )
                IF JR_InstanceOf( jvcN69631, "Exception" )
                l_e := jvcN69631
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69631 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS ValidationViewHelper
   LOCAL jvrv, jvx := "", jvcN70002, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_viewInterface:validationInfo_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70002
            IF ValType( jvcN70002 ) != "C"
                jvcN70002 := JR_Caught( jvcN70002 )
                IF JR_InstanceOf( jvcN70002, "Exception" )
                l_e := jvcN70002
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"validationInfo()", l_e )
            ENDIF
            RETURN e"Unknown Validation Error"
                ELSE
                    Break( jvcN70002 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS ValidationViewHelper
   LOCAL jvrv, jvx := "", jvcN70232, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_viewInterface:toValidationInfoDoc_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70232
            IF ValType( jvcN70232 ) != "C"
                jvcN70232 := JR_Caught( jvcN70232 )
                IF JR_InstanceOf( jvcN70232, "Exception" )
                l_e := jvcN70232
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toValidationInfoDoc()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70232 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ValidationViewHelper
   LOCAL jvrv, jvx := "", jvcN70461, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := Self:f_viewInterface:toValidationInfoNode_1( l_document )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70461
            IF ValType( jvcN70461 ) != "C"
                jvcN70461 := JR_Caught( jvcN70461 )
                IF JR_InstanceOf( jvcN70461, "Exception" )
                l_e := jvcN70461
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"toValidationInfoNode()", l_e )
            ENDIF
            RETURN NIL
                ELSE
                    Break( jvcN70461 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



