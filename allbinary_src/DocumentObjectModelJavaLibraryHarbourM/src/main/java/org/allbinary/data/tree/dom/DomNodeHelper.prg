// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS DomNodeHelper INHERIT JObject
   METHOD initFields_DomNodeHelper()
   METHOD jinit_DomNodeHelper_0()
ENDCLASS

CREATE CLASS DomNodeHelper_jstatics
   METHOD jclinit()
   METHOD getFirstChildElement_1(l_parentNode)
   METHOD getTextNodeValue_1(l_node)
   METHOD getTextNodeValue_2(l_nodeName, l_nodeList)
   METHOD getTextNodesValue_1(l_node)
ENDCLASS

FUNCTION DomNodeHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomNodeHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomNodeHelper_jstatics
   RETURN Self

METHOD initFields_DomNodeHelper() CLASS DomNodeHelper
   DomNodeHelper_jcls()
   RETURN Self

    
METHOD jinit_DomNodeHelper_0() CLASS DomNodeHelper
   ::JObject:jinit_JObject_0()
   ::initFields_DomNodeHelper()
   RETURN Self

    
METHOD getFirstChildElement_1(l_parentNode) CLASS DomNodeHelper_jstatics
   LOCAL l_node, l_nodeList, l_index, jvforN67248
        l_node := l_parentNode:getFirstChild_0()
        IF ( ( l_node != NIL ) .AND. ( ! JR_Eq( l_node:getNodeType_0(), Node_jcls():f_ELEMENT_NODE ) ) )
            l_nodeList := l_parentNode:getChildNodes_0()
            l_index := 0
            jvforN67248 := .T.
            DO WHILE IIF( jvforN67248, ( jvforN67248 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
                l_node := l_nodeList:item_1( l_index )
                IF ( JR_Eq( l_node:getNodeType_0(), 1 ) )
                    EXIT
                ENDIF
            ENDDO
        ENDIF
        RETURN l_node

    
METHOD getTextNodeValue_1(l_node) CLASS DomNodeHelper_jstatics
   LOCAL l_nodeTextNode
        l_nodeTextNode := l_node:getFirstChild_0()
        IF ( l_nodeTextNode != NIL )
            RETURN l_nodeTextNode:getNodeValue_0()
        ELSE
            RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING
        ENDIF
    RETURN NIL

    
METHOD getTextNodeValue_2(l_nodeName, l_nodeList) CLASS DomNodeHelper_jstatics
   LOCAL l_node
        l_node := DomSearchHelper_jcls():getNode_2( l_nodeName, l_nodeList )
        RETURN DomNodeHelper_jcls():getTextNodeValue_1( l_node )

    
METHOD getTextNodesValue_1(l_node) CLASS DomNodeHelper_jstatics
   LOCAL l_stringBuffer, l_nodeList, l_index, jvforN67925, l_nodeTextNode
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_nodeList := l_node:getChildNodes_0()
        l_index := 0
        jvforN67925 := .T.
        DO WHILE IIF( jvforN67925, ( jvforN67925 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_nodeList:getLength_0() ) )
            l_nodeTextNode := l_nodeList:item_1( l_index )
            IF ( JR_Eq( l_nodeTextNode:getNodeType_0(), Node_jcls():f_TEXT_NODE ) )
                IF ( l_nodeTextNode != NIL )
                    l_stringBuffer:append_1( l_nodeTextNode:getNodeValue_0() )
                ENDIF
            ENDIF
        ENDDO
        RETURN l_stringBuffer:toString_0()



