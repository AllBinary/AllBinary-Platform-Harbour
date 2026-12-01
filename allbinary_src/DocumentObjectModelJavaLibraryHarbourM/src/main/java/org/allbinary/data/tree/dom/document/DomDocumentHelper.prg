// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom.document
#include "hbclass.ch"

CREATE CLASS DomDocumentHelper INHERIT JObject
   METHOD initFields_DomDocumentHelper()
   METHOD jinit_DomDocumentHelper_0()
ENDCLASS

CREATE CLASS DomDocumentHelper_jstatics
   METHOD jclinit()
   METHOD init_0()
   METHOD create_0()
   METHOD create_1_InputStream(l_inputStream)
   METHOD create_1_String(l_xmlString)
   METHOD create_1(a1)
ENDCLASS

FUNCTION DomDocumentHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomDocumentHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomDocumentHelper_jstatics
   RETURN Self

METHOD initFields_DomDocumentHelper() CLASS DomDocumentHelper
   DomDocumentHelper_jcls()
   RETURN Self

    
METHOD jinit_DomDocumentHelper_0() CLASS DomDocumentHelper
   ::JObject:jinit_JObject_0()
   ::initFields_DomDocumentHelper()
   RETURN Self

    
METHOD init_0() CLASS DomDocumentHelper_jstatics
   LOCAL l_commonPhoneStrings, l_LIMIT
        l_commonPhoneStrings := CommonPhoneStrings_jcls():getInstance_0()
        System_jcls():setProperty_2( e"jdk.xml.maxElementDepth", l_commonPhoneStrings:f_ZERO )
        System_jcls():setProperty_2( e"jdk.xml.xpathExprOpLimit", l_commonPhoneStrings:f_ZERO )
        System_jcls():setProperty_2( e"jdk.xml.xpathTotalOpLimit", l_commonPhoneStrings:f_ZERO )
        l_LIMIT := e"500000"
        System_jcls():setProperty_2( e"jdk.xml.maxGeneralEntitySizeLimit", l_LIMIT )
        System_jcls():setProperty_2( e"jdk.xml.totalEntitySizeLimit", l_LIMIT )
    RETURN NIL

    
METHOD create_0() CLASS DomDocumentHelper_jstatics
   LOCAL l_factory, l_builder, l_document, jvrv, jvx := "", jvcN68840, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_factory := DocumentBuilderFactory_jcls():newInstance_0()
            l_builder := l_factory:newDocumentBuilder_0()
            l_document := l_builder:newDocument_0()
            jvrv := l_document
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68840
            IF ValType( jvcN68840 ) != "C"
                jvcN68840 := JR_Caught( jvcN68840 )
                IF JR_InstanceOf( jvcN68840, "Exception" )
                l_e := jvcN68840
            RETURN NIL
                ELSE
                    Break( jvcN68840 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_1_InputStream(l_inputStream) CLASS DomDocumentHelper_jstatics
   LOCAL l_factory, l_builder, l_document, jvrv, jvx := "", jvcN69065, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_factory := DocumentBuilderFactory_jcls():newInstance_0()
            l_builder := l_factory:newDocumentBuilder_0()
            l_document := l_builder:parse_1( l_inputStream )
            jvrv := l_document
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69065
            IF ValType( jvcN69065 ) != "C"
                jvcN69065 := JR_Caught( jvcN69065 )
                IF JR_InstanceOf( jvcN69065, "Exception" )
                l_e := jvcN69065
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69065 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD create_1_String(l_xmlString) CLASS DomDocumentHelper_jstatics
   LOCAL l_factory, l_builder, l_document, jvrv, jvx := "", jvcN69341, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_factory := DocumentBuilderFactory_jcls():newInstance_0()
            l_builder := l_factory:newDocumentBuilder_0()
            l_document := l_builder:parse_1( StringBufferInputStream():jinit_StringBufferInputStream_1( l_xmlString ) )
            jvrv := l_document
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69341
            IF ValType( jvcN69341 ) != "C"
                jvcN69341 := JR_Caught( jvcN69341 )
                IF JR_InstanceOf( jvcN69341, "Exception" )
                l_e := jvcN69341
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69341 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD create_1(a1) CLASS DomDocumentHelper_jstatics
    IF JR_IsStr(a1)
        RETURN ::create_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "InputStream")
        RETURN ::create_1_InputStream(a1)
    ENDIF
    RETURN ::create_1_String(a1)


