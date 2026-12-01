// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS ValidationTransformTag INHERIT TransformTag
   VAR f_logUtil
   VAR f_xslFile
   VAR f_logic INIT .F.
   METHOD initFields_ValidationTransformTag()
   METHOD jinit_ValidationTransformTag_0()
   METHOD setXsl_1(l_value)
   METHOD setLogic_1(l_logic)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD doStartTag_0()
   METHOD doEndTag_0()
ENDCLASS

CREATE CLASS ValidationTransformTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidationTransformTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationTransformTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationTransformTag_jstatics
   RETURN Self

METHOD initFields_ValidationTransformTag() CLASS ValidationTransformTag
   ValidationTransformTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_ValidationTransformTag_0() CLASS ValidationTransformTag
        ::TransformTag:jinit_TransformTag_1( ValidatedViewHelperFactory():jinit_ValidatedViewHelperFactory_0() )
        ::initFields_ValidationTransformTag()
        Self:f_logic := .T.
   RETURN Self

    
METHOD setXsl_1(l_value) CLASS ValidationTransformTag
        Self:f_xslFile := l_value
        ::setTemplateFile_1( Self:f_xslFile )
    RETURN NIL

    
METHOD setLogic_1(l_logic) CLASS ValidationTransformTag
        Self:f_logic := l_logic
    RETURN NIL

    
METHOD isValid_0() CLASS ValidationTransformTag
   LOCAL l_helperClass, l_method, l_result, jvrv, jvx := "", jvcN70128, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_helperClass := JR_GetClass( ::getHelper_0() )
            l_method := l_helperClass:getMethod_2( ::f_commonStrings:f_IS_VALID, NIL )
            l_result := l_method:invoke_2( ::getHelper_0(), NIL )
            jvrv := l_result:booleanValue_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70128
            IF ValType( jvcN70128 ) != "C"
                jvcN70128 := JR_Caught( jvcN70128 )
                IF JR_InstanceOf( jvcN70128, "Exception" )
                l_e := jvcN70128
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_IS_VALID, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70128 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD validationInfo_0() CLASS ValidationTransformTag
   LOCAL l_addressHelperClass, l_method, l_result, jvrv, jvx := "", jvcN70560, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_addressHelperClass := JR_GetClass( ::getHelper_0() )
            l_method := l_addressHelperClass:getMethod_2( e"validationInfo", NIL )
            l_result := l_method:invoke_2( ::getHelper_0(), NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70560
            IF ValType( jvcN70560 ) != "C"
                jvcN70560 := JR_Caught( jvcN70560 )
                IF JR_InstanceOf( jvcN70560, "Exception" )
                l_e := jvcN70560
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"validationInfo()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70560 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS ValidationTransformTag
   LOCAL l_stringBuffer, l_request, jvrv, jvx := "", jvcN70961, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_request := Self:f_pageContext:getRequest_0()
                l_stringBuffer:append_1( e"ValidationViewTag Start For: " )
                l_stringBuffer:append_1( ::getName_0() )
                l_stringBuffer:append_1( e"\nView FIle: " )
                l_stringBuffer:append_1( ::getObjectFile_0() )
                l_stringBuffer:append_1( e"\nRequest URI: " )
                l_stringBuffer:append_1( l_request:getRequestURI_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            ::setHelper_0()
            IF ::isValid_0()
                ::TransformTag:doStartTag_0()
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"View File: " )
                    l_stringBuffer:append_1( ::getObjectFile_0() )
                    l_stringBuffer:append_1( e"\nLogic includes body if true=" )
                    l_stringBuffer:appendboolean_1( Self:f_logic )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ::f_tagStrings:f_DO_START_TAG )
                ENDIF
                IF Self:f_logic
                    jvrv := JR_GetStatic( "ValidationTransformTag", "f_EVAL_BODY_INCLUDE" )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    jvrv := JR_GetStatic( "ValidationTransformTag", "f_SKIP_BODY" )
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ELSE
                ::f_pageContext:getOut_0():print_1( ::validationInfo_0() )
                IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                    l_stringBuffer := StringMaker():jinit_StringMaker_0()
                    l_stringBuffer:append_1( e"View File: " )
                    l_stringBuffer:append_1( ::getObjectFile_0() )
                    l_stringBuffer:append_1( e"\nisValid()=false" )
                    l_stringBuffer:append_1( e"\nLogic skips body if true=" )
                    l_stringBuffer:appendboolean_1( Self:f_logic )
                    Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ::f_tagStrings:f_DO_START_TAG )
                ENDIF
                IF Self:f_logic
                    jvrv := JR_GetStatic( "ValidationTransformTag", "f_SKIP_BODY" )
                    jvx := "r"
                    Break( JR_Esc() )
                ELSE
                    jvrv := JR_GetStatic( "ValidationTransformTag", "f_EVAL_BODY_INCLUDE" )
                    jvx := "r"
                    Break( JR_Esc() )
                ENDIF
            ENDIF
        RECOVER USING jvcN70961
            IF ValType( jvcN70961 ) != "C"
                jvcN70961 := JR_Caught( jvcN70961 )
                IF JR_InstanceOf( jvcN70961, "LicensingException" )
                l_e := jvcN70961
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ValidationTransformTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN70961, "Exception" )
                l_e := jvcN70961
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "ValidationTransformTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN70961 )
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
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doEndTag_0() CLASS ValidationTransformTag
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( e"Tag Ended", Self, e"doEndTag" )
        ENDIF
        Self:f_logic := .T.
        RETURN ::TransformTag:doEndTag_0()



