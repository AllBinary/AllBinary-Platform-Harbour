// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS XmlValidationTransformTag INHERIT TransformTag
   VAR f_logUtil
   METHOD initFields_XmlValidationTransformTag()
   METHOD jinit_XmlValidationTransformTag_0()
   METHOD isValid_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS XmlValidationTransformTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION XmlValidationTransformTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XmlValidationTransformTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XmlValidationTransformTag_jstatics
   RETURN Self

METHOD initFields_XmlValidationTransformTag() CLASS XmlValidationTransformTag
   XmlValidationTransformTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_XmlValidationTransformTag_0() CLASS XmlValidationTransformTag
   ::TransformTag:jinit_TransformTag_0()
   ::initFields_XmlValidationTransformTag()
   RETURN Self

    
METHOD isValid_0() CLASS XmlValidationTransformTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN69678, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( ::getHelper_0() )
            l_method := l_helperClass:getMethod_2( ::f_commonStrings:f_IS_VALID, NIL )
            l_result := l_method:invoke_2( ::getHelper_0(), NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69678
            IF ValType( jvcN69678 ) != "C"
                jvcN69678 := JR_Caught( jvcN69678 )
                IF JR_InstanceOf( jvcN69678, "Exception" )
                l_e := jvcN69678
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69678 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS XmlValidationTransformTag
   LOCAL jvrv, jvx := "", jvcN70110, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            ::setHelper_0()
            IF ::isValid_0()
                ::TransformTag:doStartTag_0()
                jvrv := Self:f_EVAL_BODY_INCLUDE
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                ::TransformTag:doStartTag_0()
                jvrv := Self:f_SKIP_BODY
                jvx := "r"
                Break( JR_Esc() )
            ENDIF
        RECOVER USING jvcN70110
            IF ValType( jvcN70110 ) != "C"
                jvcN70110 := JR_Caught( jvcN70110 )
                IF JR_InstanceOf( jvcN70110, "LicensingException" )
                l_e := jvcN70110
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "XmlValidationTransformTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN70110, "Exception" )
                l_e := jvcN70110
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "XmlValidationTransformTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN70110 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



