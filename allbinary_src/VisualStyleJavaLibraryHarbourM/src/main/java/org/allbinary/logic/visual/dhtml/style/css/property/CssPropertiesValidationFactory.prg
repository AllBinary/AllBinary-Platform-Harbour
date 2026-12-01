// Generated Code Do Not Modify
// package org.allbinary.logic.visual.dhtml.style.css.property
#include "hbclass.ch"

CREATE CLASS CssPropertiesValidationFactory INHERIT JObject
   MESSAGE initFields_CssPropertiesValidationFactory METHOD jm1()
   MESSAGE jinit_CssPropertiesValidationFactory_0 METHOD jm2()
ENDCLASS

CREATE CLASS CssPropertiesValidationFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_1_NodeList(l_nodeList)
   METHOD getInstance_1_HashMap(l_hashMap)
   METHOD getInstance_1(a1)
ENDCLASS

FUNCTION CssPropertiesValidationFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CssPropertiesValidationFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CssPropertiesValidationFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CssPropertiesValidationFactory
   CssPropertiesValidationFactory_jcls()
   RETURN Self

    
METHOD jm2() CLASS CssPropertiesValidationFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CssPropertiesValidationFactory()
   RETURN Self

    
METHOD getInstance_1_NodeList(l_nodeList) CLASS CssPropertiesValidationFactory_jstatics
   LOCAL l_propertiesVector, l_index, jvforN68129, l_node, l_cssPropertyValidationInterface
        l_propertiesVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_index := 0
        jvforN68129 := .T.
        DO WHILE IIF( jvforN68129, ( jvforN68129 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_node := l_nodeList:item_1( l_index )
            IF ( l_node:getNodeName_0():compareTo_1( CssPropertyData_jcls():getInstance_0():f_NAME ) == 0 )
                l_cssPropertyValidationInterface := CssPropertyValidationFactory_jcls():getInstance_1( l_node )
                l_propertiesVector:add_1( l_cssPropertyValidationInterface )
            ENDIF
        ENDDO
        RETURN l_propertiesVector

    
METHOD getInstance_1_HashMap(l_hashMap) CLASS CssPropertiesValidationFactory_jstatics
   LOCAL l_styles
        l_styles := BasicArrayListD():jinit_BasicArrayListD_0()
        RETURN l_styles


METHOD getInstance_1(a1) CLASS CssPropertiesValidationFactory_jstatics
    IF JR_IsA(a1, "NodeList")
        RETURN ::getInstance_1_NodeList(a1)
    ENDIF
    IF JR_IsA(a1, "HashMap")
        RETURN ::getInstance_1_HashMap(a1)
    ENDIF
    RETURN ::getInstance_1_NodeList(a1)


