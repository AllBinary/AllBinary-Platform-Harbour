// Generated Code Do Not Modify
// package org.allbinary.logic.visual.theme
#include "hbclass.ch"

CREATE CLASS ThemesValidation INHERIT Validation
   VAR f_themeVector
   METHOD initFields_ThemesValidation()
   METHOD jifaces()
   METHOD jinit_ThemesValidation_0()
   METHOD jinit_ThemesValidation_1_Node(l_node)
   METHOD jinit_ThemesValidation_1_HashMap(l_hashMap)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD toXmlNode_1(l_document)
   METHOD jinit_ThemesValidation_1(a1)
ENDCLASS

CREATE CLASS ThemesValidation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ThemesValidation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ThemesValidation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ThemesValidation_jstatics
   RETURN Self

METHOD initFields_ThemesValidation() CLASS ThemesValidation
   ThemesValidation_jcls()
   RETURN Self

METHOD jifaces() CLASS ThemesValidation
   RETURN " DomNodeInterface " + ::Validation:jifaces()

    
METHOD jinit_ThemesValidation_0() CLASS ThemesValidation
   ::Validation:jinit_Validation_0()
   ::initFields_ThemesValidation()
        Self:f_themeVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_ThemesValidation_1_Node(l_node) CLASS ThemesValidation
   ::Validation:jinit_Validation_0()
   ::initFields_ThemesValidation()
   RETURN Self

    
METHOD jinit_ThemesValidation_1_HashMap(l_hashMap) CLASS ThemesValidation
   ::Validation:jinit_Validation_0()
   ::initFields_ThemesValidation()
   RETURN Self

    
METHOD isValid_0() CLASS ThemesValidation
        RETURN .T.

    
METHOD validationInfo_0() CLASS ThemesValidation
        RETURN NIL

    
METHOD toValidationInfoDoc_0() CLASS ThemesValidation
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS ThemesValidation
        RETURN NIL

    
METHOD toXmlNode_1(l_document) CLASS ThemesValidation
   LOCAL l_node, l_size, l_i, jvforN68932, l_themeDomNodeInterface
        l_node := l_document:createElement_1( ThemesData_jcls():getInstance_0():f_NAME )
        l_size := Self:f_themeVector:size_0()
        l_i := 0
        jvforN68932 := .T.
        DO WHILE IIF( jvforN68932, ( jvforN68932 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_themeDomNodeInterface := Self:f_themeVector:get_1( l_i )
            l_node:appendChild_1( l_themeDomNodeInterface:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node


METHOD jinit_ThemesValidation_1(a1) CLASS ThemesValidation
    IF JR_IsA(a1, "Node")
        RETURN ::jinit_ThemesValidation_1_Node(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::jinit_ThemesValidation_1_HashMap(a1)
    ENDIF
    RETURN ::jinit_ThemesValidation_1_Node(a1)


