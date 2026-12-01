// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom.document
#include "hbclass.ch"

CREATE CLASS DomDocumentFileHelper INHERIT JObject
   METHOD initFields_DomDocumentFileHelper()
   METHOD jinit_DomDocumentFileHelper_0()
ENDCLASS

CREATE CLASS DomDocumentFileHelper_jstatics
   METHOD jclinit()
   METHOD createDocument_1(l_xmlFile)
   METHOD save_2(l_file, l_document)
ENDCLASS

FUNCTION DomDocumentFileHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomDocumentFileHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomDocumentFileHelper_jstatics
   RETURN Self

METHOD initFields_DomDocumentFileHelper() CLASS DomDocumentFileHelper
   DomDocumentFileHelper_jcls()
   RETURN Self

    
METHOD jinit_DomDocumentFileHelper_0() CLASS DomDocumentFileHelper
   ::JObject:jinit_JObject_0()
   ::initFields_DomDocumentFileHelper()
   RETURN Self

    
METHOD createDocument_1(l_xmlFile) CLASS DomDocumentFileHelper_jstatics
   LOCAL jvrv, jvx := "", jvcN69970, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            jvrv := DomDocumentHelper_jcls():create_1( AbFileInputStream_jcls():createFromAbFile_1( l_xmlFile ) )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69970
            IF ValType( jvcN69970 ) != "C"
                jvcN69970 := JR_Caught( jvcN69970 )
                IF JR_InstanceOf( jvcN69970, "Exception" )
                l_e := jvcN69970
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69970 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD save_2(l_file, l_document) CLASS DomDocumentFileHelper_jstatics
   LOCAL l_dataOutputStream, l_copyTransformerFactory, l_copyTransformer, l_domSource, l_streamResult, jvcN70178, l_e
        l_dataOutputStream := NIL
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_copyTransformerFactory := TransformerFactory_jcls():newInstance_0()
            l_copyTransformer := l_copyTransformerFactory:newTransformer_0()
            l_domSource := DOMSource():jinit_DOMSource_1( l_document )
            IF l_file:isFile_0()
                l_file:delete_0()
            ENDIF
            l_file:createNewFile_0()
            l_dataOutputStream := DataOutputStreamFactory_jcls():getInstance_0():getInstanceForAbFile_1( l_file )
            l_streamResult := StreamResult():jinit_StreamResult_1( l_dataOutputStream )
            l_copyTransformer:transform_2( l_domSource, l_streamResult )
            l_dataOutputStream:flush_0()
        RECOVER USING jvcN70178
            IF ValType( jvcN70178 ) != "C"
                jvcN70178 := JR_Caught( jvcN70178 )
                IF JR_InstanceOf( jvcN70178, "Exception" )
                l_e := jvcN70178
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70178 )
                ENDIF
            ENDIF
        ALWAYS
            StreamUtil_jcls():getInstance_0():close_1( l_dataOutputStream )
        END SEQUENCE
    RETURN NIL



