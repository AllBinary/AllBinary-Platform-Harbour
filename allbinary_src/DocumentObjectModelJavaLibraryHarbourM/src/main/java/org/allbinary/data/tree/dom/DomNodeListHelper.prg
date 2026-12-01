// Generated Code Do Not Modify
// package org.allbinary.data.tree.dom
#include "hbclass.ch"

CREATE CLASS DomNodeListHelper INHERIT JObject
   METHOD initFields_DomNodeListHelper()
   METHOD jinit_DomNodeListHelper_0()
ENDCLASS

CREATE CLASS DomNodeListHelper_jstatics
   METHOD jclinit()
   METHOD getVector_1(l_nodeList)
ENDCLASS

FUNCTION DomNodeListHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DomNodeListHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DomNodeListHelper_jstatics
   RETURN Self

METHOD initFields_DomNodeListHelper() CLASS DomNodeListHelper
   DomNodeListHelper_jcls()
   RETURN Self

METHOD jinit_DomNodeListHelper_0() CLASS DomNodeListHelper
   ::JObject:jinit_JObject_0()
   ::initFields_DomNodeListHelper()
   RETURN Self

    
METHOD getVector_1(l_nodeList) CLASS DomNodeListHelper_jstatics
   LOCAL l_vector, l_size, l_index, jvforN67543
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        l_size := l_nodeList:getLength_0()
        l_index := 0
        jvforN67543 := .T.
        DO WHILE IIF( jvforN67543, ( jvforN67543 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_vector:add_1( DomNodeHelper_jcls():getTextNodeValue_1( l_nodeList:item_1( l_index ) ) )
        ENDDO
        RETURN l_vector



