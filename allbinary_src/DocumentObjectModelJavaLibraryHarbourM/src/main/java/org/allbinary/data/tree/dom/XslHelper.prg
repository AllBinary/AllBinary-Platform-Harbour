// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS XslHelper INHERIT JObject
   METHOD initFields_XslHelper()
   METHOD jinit_XslHelper_0()
   METHOD translate_3_StreamSource_StreamS_b5a339585f(l_xsltStreamSource, l_xmlStreamSource, l_streamResult)
   METHOD translate_4(l_resolver, l_xsltStreamSource, l_xmlStreamSource, l_streamResult)
   METHOD translateTemplate_2(l_templates, l_xmlStreamSource)
   METHOD translate_2_StreamSource_Document(l_xsltStreamSource, l_xmlDocument)
   METHOD translate_2_StreamSource_StreamSource(l_xsltStreamSource, l_xmlStreamSource)
   METHOD translate_3_URIResolver_StreamSo_27180afaf0(l_resolver, l_xsltStreamSource, l_xmlStreamSource)
   METHOD export_3(l_outputFile, l_xsltFilePath, l_xmlDocument)
   METHOD translate_3(a1, a2, a3)
   METHOD translate_2(a1, a2)
ENDCLASS

CREATE CLASS XslHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION XslHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := XslHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS XslHelper_jstatics
    ::f_instance := XslHelper():jinit_XslHelper_0()
   RETURN Self

METHOD initFields_XslHelper() CLASS XslHelper
   XslHelper_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS XslHelper_jstatics
        RETURN XslHelper_jcls():f_instance

    
METHOD jinit_XslHelper_0() CLASS XslHelper
   ::JObject:jinit_JObject_0()
   ::initFields_XslHelper()
   RETURN Self

    
METHOD translate_3_StreamSource_StreamS_b5a339585f(l_xsltStreamSource, l_xmlStreamSource, l_streamResult) CLASS XslHelper
   LOCAL l_transformerFactory, l_transformer, jvrv, jvx := "", jvcN67906, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_transformerFactory := TransformerFactory_jcls():newInstance_0()
            l_transformer := l_transformerFactory:newTransformer_1( l_xsltStreamSource )
            l_transformer:transform_2( l_xmlStreamSource, l_streamResult )
            jvrv := l_streamResult:getOutputStream_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN67906
            IF ValType( jvcN67906 ) != "C"
                jvcN67906 := JR_Caught( jvcN67906 )
                IF JR_InstanceOf( jvcN67906, "Exception" )
                l_e := jvcN67906
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN67906 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD translate_4(l_resolver, l_xsltStreamSource, l_xmlStreamSource, l_streamResult) CLASS XslHelper
   LOCAL l_tFactory, l_transformer, jvrv, jvx := "", jvcN68260, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_tFactory := TransformerFactory_jcls():newInstance_0()
            l_tFactory:setURIResolver_1( l_resolver )
            l_transformer := l_tFactory:newTransformer_1( l_xsltStreamSource )
            l_transformer:transform_2( l_xmlStreamSource, l_streamResult )
            jvrv := l_streamResult:getOutputStream_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68260
            IF ValType( jvcN68260 ) != "C"
                jvcN68260 := JR_Caught( jvcN68260 )
                IF JR_InstanceOf( jvcN68260, "Exception" )
                l_e := jvcN68260
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN68260 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD translateTemplate_2(l_templates, l_xmlStreamSource) CLASS XslHelper
   LOCAL l_outputStream, l_streamResult, jvrv, jvx := "", jvcN68673, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            l_streamResult := StreamResult():jinit_StreamResult_1( l_outputStream )
            l_templates:newTransformer_0():transform_2( l_xmlStreamSource, l_streamResult )
            jvrv := l_streamResult:getOutputStream_0():toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68673
            IF ValType( jvcN68673 ) != "C"
                jvcN68673 := JR_Caught( jvcN68673 )
                IF JR_InstanceOf( jvcN68673, "Exception" )
                l_e := jvcN68673
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN68673 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD translate_2_StreamSource_Document(l_xsltStreamSource, l_xmlDocument) CLASS XslHelper
   LOCAL l_outputStream, jvrv, jvx := "", jvcN68998, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            jvrv := ::translate_3( l_xsltStreamSource, StreamSource():jinit_StreamSource_1( StringBufferInputStream():jinit_StringBufferInputStream_1( XmlDocumentHelper_jcls():toString_1( l_xmlDocument ) ) ), StreamResult():jinit_StreamResult_1( l_outputStream ) ):toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68998
            IF ValType( jvcN68998 ) != "C"
                jvcN68998 := JR_Caught( jvcN68998 )
                IF JR_InstanceOf( jvcN68998, "Exception" )
                l_e := jvcN68998
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN68998 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD translate_2_StreamSource_StreamSource(l_xsltStreamSource, l_xmlStreamSource) CLASS XslHelper
   LOCAL l_outputStream, jvrv, jvx := "", jvcN69305, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            jvrv := ::translate_3( l_xsltStreamSource, l_xmlStreamSource, StreamResult():jinit_StreamResult_1( l_outputStream ) ):toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69305
            IF ValType( jvcN69305 ) != "C"
                jvcN69305 := JR_Caught( jvcN69305 )
                IF JR_InstanceOf( jvcN69305, "Exception" )
                l_e := jvcN69305
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69305 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD translate_3_URIResolver_StreamSo_27180afaf0(l_resolver, l_xsltStreamSource, l_xmlStreamSource) CLASS XslHelper
   LOCAL l_outputStream, jvrv, jvx := "", jvcN69563, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            jvrv := ::translate_4( l_resolver, l_xsltStreamSource, l_xmlStreamSource, StreamResult():jinit_StreamResult_1( l_outputStream ) ):toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69563
            IF ValType( jvcN69563 ) != "C"
                jvcN69563 := JR_Caught( jvcN69563 )
                IF JR_InstanceOf( jvcN69563, "Exception" )
                l_e := jvcN69563
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69563 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD export_3(l_outputFile, l_xsltFilePath, l_xmlDocument) CLASS XslHelper
   LOCAL jvcN69853, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputFile:createNewFile_0()
            ::translate_3( StreamSource():jinit_StreamSource_1( l_xsltFilePath ), StreamSource():jinit_StreamSource_1( StringBufferInputStream():jinit_StringBufferInputStream_1( XmlDocumentHelper_jcls():toString_1( l_xmlDocument ) ) ), StreamResult():jinit_StreamResult_1( l_outputFile ) )
        RECOVER USING jvcN69853
            IF ValType( jvcN69853 ) != "C"
                jvcN69853 := JR_Caught( jvcN69853 )
                IF JR_InstanceOf( jvcN69853, "Exception" )
                l_e := jvcN69853
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69853 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL


METHOD translate_3(a1, a2, a3) CLASS XslHelper
    IF JR_IsA(a1, "StreamSource") .AND. JR_IsA(a2, "StreamSource") .AND. JR_IsA(a3, "StreamResult")
        RETURN ::translate_3_StreamSource_StreamS_b5a339585f(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "URIResolver") .AND. JR_IsA(a2, "StreamSource") .AND. JR_IsA(a3, "StreamSource")
        RETURN ::translate_3_URIResolver_StreamSo_27180afaf0(a1, a2, a3)
    ENDIF
    RETURN ::translate_3_StreamSource_StreamS_b5a339585f(a1, a2, a3)

METHOD translate_2(a1, a2) CLASS XslHelper
    IF JR_IsA(a1, "StreamSource") .AND. JR_IsA(a2, "Document")
        RETURN ::translate_2_StreamSource_Document(a1, a2)
    ENDIF
    IF JR_IsA(a1, "StreamSource") .AND. JR_IsA(a2, "StreamSource")
        RETURN ::translate_2_StreamSource_StreamSource(a1, a2)
    ENDIF
    RETURN ::translate_2_StreamSource_Document(a1, a2)


