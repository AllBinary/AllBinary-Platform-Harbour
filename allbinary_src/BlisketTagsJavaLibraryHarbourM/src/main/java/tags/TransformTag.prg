// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS TransformTag INHERIT TransformInfoTag
   VAR f_logUtil
   METHOD initFields_TransformTag()
   METHOD jinit_TransformTag_0()
   METHOD jinit_TransformTag_1(l_tagHelperFactoryInterface)
   METHOD view_0()
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS TransformTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformTag_jstatics
   RETURN Self

METHOD initFields_TransformTag() CLASS TransformTag
   TransformTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformTag_0() CLASS TransformTag
        ::TransformInfoTag:jinit_TransformInfoTag_1( ViewHelperFactory():jinit_ViewHelperFactory_0() )
        ::initFields_TransformTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD jinit_TransformTag_1(l_tagHelperFactoryInterface) CLASS TransformTag
        ::TransformInfoTag:jinit_TransformInfoTag_1( l_tagHelperFactoryInterface )
        ::initFields_TransformTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD view_0() CLASS TransformTag
   LOCAL l_result, jvrv, jvx := "", jvcN69233, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_result := JR_GetClass( ::getHelper_0() ):getMethod_2( e"view", NIL ):invoke_2( ::getHelper_0(), NIL )
            jvrv := l_result
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69233
            IF ValType( jvcN69233 ) != "C"
                jvcN69233 := JR_Caught( jvcN69233 )
                IF JR_InstanceOf( jvcN69233, "Exception" )
                l_e := jvcN69233
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAGERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"view()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69233 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD doStartTag_0() CLASS TransformTag
   LOCAL l_stringBuffer, jvrv, jvx := "", jvcN69564, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( ( e"Creating with: \n" + ::getPropertiesHashMap_0():toString_0() ), Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"ViewTag Start For: " )
                l_stringBuffer:append_1( ::getName_0() )
                l_stringBuffer:append_1( e"\nViewFile: " )
                l_stringBuffer:append_1( ::getObjectFile_0() )
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            ::setHelper_0()
            ::f_pageContext:getOut_0():print_1( ::view_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( e"Tag End", Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            jvrv := JR_GetStatic( "TransformTag", "f_SKIP_BODY" )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69564
            IF ValType( jvcN69564 ) != "C"
                jvcN69564 := JR_Caught( jvcN69564 )
                IF JR_InstanceOf( jvcN69564, "LicensingException" )
                l_e := jvcN69564
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "TransformTag", "f_SKIP_BODY" )
                ELSEIF JR_InstanceOf( jvcN69564, "Exception" )
                l_e := jvcN69564
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "TransformTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN69564 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



