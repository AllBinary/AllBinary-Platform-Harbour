// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS SimpleTransform INHERIT JObject
   VAR f_xsltFilePath
   VAR f_dataFilePath
   METHOD initFields_SimpleTransform()
   METHOD jinit_SimpleTransform_2(l_xsltFilePath, l_dataFilePath)
   METHOD transform_0()
ENDCLASS

CREATE CLASS SimpleTransform_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SimpleTransform_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SimpleTransform_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SimpleTransform_jstatics
   RETURN Self

METHOD initFields_SimpleTransform() CLASS SimpleTransform
   SimpleTransform_jcls()
   RETURN Self

    
METHOD jinit_SimpleTransform_2(l_xsltFilePath, l_dataFilePath) CLASS SimpleTransform
   ::JObject:jinit_JObject_0()
   ::initFields_SimpleTransform()
        Self:f_xsltFilePath := l_xsltFilePath
        Self:f_dataFilePath := l_dataFilePath
   RETURN Self

    
METHOD transform_0() CLASS SimpleTransform
   LOCAL l_inputStream, l_document, l_result
        l_inputStream := AbFileLocalInputStream():jinit_AbFileLocalInputStream_1( AbFile_jcls():createAbFileFromAbPath_1( Self:f_xsltFilePath ) )
        l_document := DomDocumentHelper_jcls():create_1( AbFileLocalInputStream():jinit_AbFileLocalInputStream_1( AbFile_jcls():createAbFileFromAbPath_1( Self:f_dataFilePath ) ) )
        l_result := XslHelper_jcls():getInstance_0():translate_2( StreamSource():jinit_StreamSource_1( l_inputStream ), StreamSource():jinit_StreamSource_1( StringBufferInputStream():jinit_StringBufferInputStream_1( XmlDocumentHelper_jcls():toString_1( l_document ) ) ) )
        RETURN l_result



