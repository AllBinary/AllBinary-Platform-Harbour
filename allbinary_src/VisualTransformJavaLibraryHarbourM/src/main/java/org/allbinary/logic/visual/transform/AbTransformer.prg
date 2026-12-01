// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform
#include "hbclass.ch"

CREATE CLASS AbTransformer INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_transformInfoInterface
   VAR f_inputStream
   VAR f_uriResolver
   METHOD initFields_AbTransformer()
   METHOD jifaces()
   METHOD jinit_AbTransformer_1(l_transformInfoInterface)
   METHOD getTransformInfoInterface_0()
   METHOD setInputStream_1(l_inputStream)
   METHOD setURIResolver_1(l_uriResolver)
   METHOD getInputStream_0()
   METHOD getURIResolver_0()
   METHOD getStreamSource_0()
   METHOD translate_1(l_xmlDocumentStr)
ENDCLASS

CREATE CLASS AbTransformer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AbTransformer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbTransformer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbTransformer_jstatics
   RETURN Self

METHOD initFields_AbTransformer() CLASS AbTransformer
   AbTransformer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AbTransformer
   RETURN " BasicTransformerInterface " + ::JObject:jifaces()

    
METHOD jinit_AbTransformer_1(l_transformInfoInterface) CLASS AbTransformer
   ::JObject:jinit_JObject_0()
   ::initFields_AbTransformer()
        Self:f_transformInfoInterface := l_transformInfoInterface
   RETURN Self

    
METHOD getTransformInfoInterface_0() CLASS AbTransformer
        RETURN Self:f_transformInfoInterface

    
METHOD setInputStream_1(l_inputStream) CLASS AbTransformer
        Self:f_inputStream := l_inputStream
    RETURN NIL

    
METHOD setURIResolver_1(l_uriResolver) CLASS AbTransformer
        Self:f_uriResolver := l_uriResolver
    RETURN NIL

    
METHOD getInputStream_0() CLASS AbTransformer
        RETURN Self:f_inputStream

    
METHOD getURIResolver_0() CLASS AbTransformer
        RETURN Self:f_uriResolver

    
METHOD getStreamSource_0() CLASS AbTransformer
        RETURN StreamSource():jinit_StreamSource_1( ::getInputStream_0() )

    
METHOD translate_1(l_xmlDocumentStr) CLASS AbTransformer
   LOCAL l_result, l_transformInfoObjectConfigGener_04a12b2ea9, jvrv, jvx := "", jvcN71226, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XMLLOGGING )
                Self:f_logUtil:putF_3( ( e"xml: \n" + l_xmlDocumentStr ), Self, e"translate(String xmlDocumentStr)" )
            ENDIF
            IF ( ::getURIResolver_0() == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( e"No URIResolver" ) ) )
            ENDIF
            l_result := XslHelper_jcls():getInstance_0():translate_3( ::getURIResolver_0(), StreamSource():jinit_StreamSource_1( ::getInputStream_0() ), StreamSource():jinit_StreamSource_1( StringBufferInputStream():jinit_StringBufferInputStream_1( l_xmlDocumentStr ) ) )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_XSLLOGGING )
                Self:f_logUtil:putF_3( ( e"translated xml: " + l_result ), Self, e"translate(String xmlDocumentStr)" )
            ENDIF
            l_transformInfoObjectConfigGener_04a12b2ea9 := TransformInfoObjectConfigGeneratorFactory_jcls():getInstance_0():getInstance_1( ::getTransformInfoInterface_0() )
            jvrv := l_transformInfoObjectConfigGener_04a12b2ea9:process_1( l_result )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71226
            IF ValType( jvcN71226 ) != "C"
                jvcN71226 := JR_Caught( jvcN71226 )
                IF JR_InstanceOf( jvcN71226, "Exception" )
                l_e := jvcN71226
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEWERROR )
                Self:f_logUtil:put_4( Self:f_transformInfoInterface:log_0(), Self, e"translate(document)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN71226 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



