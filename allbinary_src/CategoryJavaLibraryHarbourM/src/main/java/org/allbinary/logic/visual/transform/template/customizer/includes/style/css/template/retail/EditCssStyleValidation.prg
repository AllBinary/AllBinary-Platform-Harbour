// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
#include "hbclass.ch"

CREATE CLASS EditCssStyleValidation INHERIT CssStyleValidation
   METHOD initFields_EditCssStyleValidation()
   METHOD jifaces()
   METHOD jinit_EditCssStyleValidation_0()
   METHOD jinit_EditCssStyleValidation_1_Document(l_document)
   METHOD jinit_EditCssStyleValidation_1_HashMap(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_EditCssStyleValidation_1(a1)
ENDCLASS

CREATE CLASS EditCssStyleValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EditCssStyleValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EditCssStyleValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EditCssStyleValidation_jstatics
   RETURN Self

METHOD initFields_EditCssStyleValidation() CLASS EditCssStyleValidation
   EditCssStyleValidation_jcls()
   RETURN Self

METHOD jifaces() CLASS EditCssStyleValidation
   RETURN " ValidationInterface DomNodeInterface " + ::CssStyleValidation:jifaces()

    
METHOD jinit_EditCssStyleValidation_0() CLASS EditCssStyleValidation
   ::CssStyleValidation:jinit_CssStyleValidation_0()
   ::initFields_EditCssStyleValidation()
   RETURN Self

    
METHOD jinit_EditCssStyleValidation_1_Document(l_document) CLASS EditCssStyleValidation
        ::CssStyleValidation:jinit_CssStyleValidation_1( l_document )
        ::initFields_EditCssStyleValidation()
   RETURN Self

    
METHOD jinit_EditCssStyleValidation_1_HashMap(l_hashMap) CLASS EditCssStyleValidation
        ::CssStyleValidation:jinit_CssStyleValidation_1( l_hashMap )
        ::initFields_EditCssStyleValidation()
   RETURN Self

    
METHOD isValid_0() CLASS EditCssStyleValidation
        RETURN ::CssStyleValidation:isValid_0()

    
METHOD validationInfo_0() CLASS EditCssStyleValidation
        RETURN ::CssStyleValidation:validationInfo_0()

    
METHOD toValidationInfoDoc_0() CLASS EditCssStyleValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS EditCssStyleValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS EditCssStyleValidation
   LOCAL l_node, l_styleNode, l_size, l_i, jvforN68607, l_styleDomNodeInterface
        l_node := l_document:createElement_1( StylesData_jcls():getInstance_0():f_NAME )
        l_styleNode := l_document:createElement_1( StyleData_jcls():getInstance_0():f_NAME )
        l_node:appendChild_1( l_styleNode )
        l_styleNode:appendChild_1( ColorsView():jinit_ColorsView_0():toXmlNode_1( l_document ) )
        l_size := Self:f_cssStyleElementVector:size_0()
        l_i := 0
        jvforN68607 := .T.
        DO WHILE IIF( jvforN68607, ( jvforN68607 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_styleDomNodeInterface := ::f_cssStyleElementVector:get_1( l_i )
            l_styleNode:appendChild_1( l_styleDomNodeInterface:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node


METHOD jinit_EditCssStyleValidation_1(a1) CLASS EditCssStyleValidation
    IF JR_IsA(a1, "Document")
        RETURN ::jinit_EditCssStyleValidation_1_Document(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_EditCssStyleValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_EditCssStyleValidation_1_Document(a1)


