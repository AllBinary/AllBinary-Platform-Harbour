// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS DomSearchHelper INHERIT JObject
   METHOD initFields_DomSearchHelper()
   METHOD jinit_DomSearchHelper_0()
ENDCLASS

CREATE CLASS DomSearchHelper_jstatics
   METHOD jclinit()
   METHOD getNodeNoThrow_2(l_nodeName, l_nodeList)
   METHOD getNode_2(l_nodeName, l_nodeList)
   METHOD getChildNodeList_2(l_nodeName, l_nodeList)
   METHOD getAllNodes_2(l_nodeName, l_nodeList)
   METHOD getAllNodesNoThrow_2(l_nodeName, l_nodeList)
ENDCLASS

FUNCTION DomSearchHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomSearchHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomSearchHelper_jstatics
   RETURN Self

METHOD initFields_DomSearchHelper() CLASS DomSearchHelper
   DomSearchHelper_jcls()
   RETURN Self

    
METHOD jinit_DomSearchHelper_0() CLASS DomSearchHelper
   ::JObject:jinit_JObject_0()
   ::initFields_DomSearchHelper()
   RETURN Self

    
METHOD getNodeNoThrow_2(l_nodeName, l_nodeList) CLASS DomSearchHelper_jstatics
   LOCAL l_numberOfNodes, l_index, jvforN67139, l_node
        l_numberOfNodes := l_nodeList:getLength_0()
        l_index := 0
        jvforN67139 := .T.
        DO WHILE IIF( jvforN67139, ( jvforN67139 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfNodes ) )
            l_node := l_nodeList:item_1( l_index )
            IF ( l_node:getNodeName_0():compareTo_1( l_nodeName ) == 0 )
                RETURN l_node
            ENDIF
        ENDDO
        RETURN NIL

    
METHOD getNode_2(l_nodeName, l_nodeList) CLASS DomSearchHelper_jstatics
   LOCAL l_node
        l_node := DomSearchHelper_jcls():getNodeNoThrow_2( l_nodeName, l_nodeList )
        IF ( l_node != NIL )
            RETURN l_node
        ELSE
            Break( JR_Throwable( Exception():jinit_Exception_1( ( l_nodeName + e" Node Not Found in search" ) ) ) )
        ENDIF
    RETURN NIL

    
METHOD getChildNodeList_2(l_nodeName, l_nodeList) CLASS DomSearchHelper_jstatics
   LOCAL l_node
        l_node := DomSearchHelper_jcls():getNode_2( l_nodeName, l_nodeList )
        RETURN l_node:getChildNodes_0()

    
METHOD getAllNodes_2(l_nodeName, l_nodeList) CLASS DomSearchHelper_jstatics
   LOCAL l_vector
        l_vector := DomSearchHelper_jcls():getAllNodesNoThrow_2( l_nodeName, l_nodeList )
        IF ( l_vector == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( ( l_nodeName + e" Node Not Found in search" ) ) ) )
        ELSE
            RETURN l_vector
        ENDIF
    RETURN NIL

    
METHOD getAllNodesNoThrow_2(l_nodeName, l_nodeList) CLASS DomSearchHelper_jstatics
   LOCAL l_nodeVector, l_numberOfNodes, l_index, jvforN68129, l_node
        l_nodeVector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_numberOfNodes := l_nodeList:getLength_0()
        l_index := 0
        jvforN68129 := .T.
        DO WHILE IIF( jvforN68129, ( jvforN68129 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfNodes ) )
            l_node := l_nodeList:item_1( l_index )
            IF ( l_node:getNodeName_0():compareTo_1( l_nodeName ) == 0 )
                l_nodeVector:add_1( l_node )
            ENDIF
        ENDDO
        RETURN l_nodeVector



