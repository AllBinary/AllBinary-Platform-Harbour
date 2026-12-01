// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS AbXslHelper INHERIT JObject
   METHOD initFields_AbXslHelper()
   METHOD jinit_AbXslHelper_0()
   METHOD translate_2_AbFile_AbFile(l_xslFile, l_xmlFile)
   METHOD translate_2_AbPath_AbPath(l_xslPath, l_xmlPath)
   METHOD translate_2_String_String(l_xsltFilePath, l_xmlFilePath)
   METHOD translate_2(a1, a2)
ENDCLASS

CREATE CLASS AbXslHelper_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AbXslHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AbXslHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AbXslHelper_jstatics
    ::f_instance := AbXslHelper():jinit_AbXslHelper_0()
   RETURN Self

METHOD initFields_AbXslHelper() CLASS AbXslHelper
   AbXslHelper_jcls()
   RETURN Self

METHOD jinit_AbXslHelper_0() CLASS AbXslHelper
   ::JObject:jinit_JObject_0()
   ::initFields_AbXslHelper()
   RETURN Self

    
METHOD getInstance_0() CLASS AbXslHelper_jstatics
        RETURN AbXslHelper_jcls():f_instance

    
METHOD translate_2_AbFile_AbFile(l_xslFile, l_xmlFile) CLASS AbXslHelper
        RETURN ::translate_2( l_xslFile:getAbsolutePath_0(), l_xmlFile:getAbsolutePath_0() )

    
METHOD translate_2_AbPath_AbPath(l_xslPath, l_xmlPath) CLASS AbXslHelper
        RETURN ::translate_2( l_xslPath:getPath_0(), l_xmlPath:getPath_0() )

    
METHOD translate_2_String_String(l_xsltFilePath, l_xmlFilePath) CLASS AbXslHelper
   LOCAL l_outputStream, jvrv, jvx := "", jvcN68368, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_outputStream := ByteArrayOutputStream():jinit_ByteArrayOutputStream_0()
            jvrv := XslHelper_jcls():getInstance_0():translate_3( StreamSource():jinit_StreamSource_1( l_xsltFilePath ), StreamSource():jinit_StreamSource_1( l_xmlFilePath ), StreamResult():jinit_StreamResult_1( l_outputStream ) ):toString_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN68368
            IF ValType( jvcN68368 ) != "C"
                jvcN68368 := JR_Caught( jvcN68368 )
                IF JR_InstanceOf( jvcN68368, "Exception" )
                l_e := jvcN68368
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN68368 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD translate_2(a1, a2) CLASS AbXslHelper
    IF JR_IsStr(a1) .AND. JR_IsStr(a2)
        RETURN ::translate_2_String_String(a1, a2)
    ENDIF
    IF JR_IsA(a1, "AbFile") .AND. JR_IsA(a2, "AbFile")
        RETURN ::translate_2_AbFile_AbFile(a1, a2)
    ENDIF
    IF JR_IsA(a1, "AbPath") .AND. JR_IsA(a2, "AbPath")
        RETURN ::translate_2_AbPath_AbPath(a1, a2)
    ENDIF
    RETURN ::translate_2_String_String(a1, a2)


