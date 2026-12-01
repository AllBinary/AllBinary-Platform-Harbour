// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css
#include "hbclass.ch"

CREATE CLASS CssElementsValidationFactory INHERIT JObject
   MESSAGE initFields_CssElementsValidationFactory METHOD jm1()
   MESSAGE jinit_CssElementsValidationFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS CssElementsValidationFactory_jstatics
   METHOD jclinit()
   MESSAGE getInstance_1_BasicArrayList METHOD jm1(l_cssElementStyleNodeList)
   METHOD getInstance_1_HashMap(l_hashMap)
   METHOD getInstance_1(a1)
ENDCLASS

FUNCTION CssElementsValidationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssElementsValidationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssElementsValidationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CssElementsValidationFactory
   CssElementsValidationFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS CssElementsValidationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CssElementsValidationFactory()
   RETURN Self

    
METHOD jm1(l_cssElementStyleNodeList) CLASS CssElementsValidationFactory_jstatics
   LOCAL l_styles, l_size, l_cssElementStyleNode, l_cssValidationInterface, l_index, jvforN68178
        l_styles := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_cssElementStyleNodeList:size_0()
        l_cssElementStyleNode := NIL
        l_cssValidationInterface := NIL
        l_index := 0
        jvforN68178 := .T.
        DO WHILE IIF( jvforN68178, ( jvforN68178 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_cssElementStyleNode := l_cssElementStyleNodeList:get_1( l_index )
            l_cssValidationInterface := CssElementValidationFactory_jcls():getInstance_1( l_cssElementStyleNode )
            l_styles:add_1( l_cssValidationInterface )
        ENDDO
        RETURN l_styles

    
METHOD getInstance_1_HashMap(l_hashMap) CLASS CssElementsValidationFactory_jstatics
   LOCAL l_styles
        l_styles := BasicArrayListD():jinit_BasicArrayListD_0()
        RETURN l_styles


METHOD getInstance_1(a1) CLASS CssElementsValidationFactory_jstatics
    IF JR_IsA(a1, "BasicArrayList")
        RETURN ::getInstance_1_BasicArrayList(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::getInstance_1_HashMap(a1)
    ENDIF
    RETURN ::getInstance_1_BasicArrayList(a1)


