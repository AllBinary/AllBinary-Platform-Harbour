// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS CategoryUtil INHERIT JObject
   METHOD initFields_CategoryUtil()
   METHOD jinit_CategoryUtil_0()
ENDCLASS

CREATE CLASS CategoryUtil_jstatics
   METHOD jclinit()
   METHOD getPathLevel_1(l_categoryPath)
   METHOD getNameFromNode_1(l_node)
ENDCLASS

FUNCTION CategoryUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryUtil_jstatics
   RETURN Self

METHOD initFields_CategoryUtil() CLASS CategoryUtil
   CategoryUtil_jcls()
   RETURN Self

    
METHOD jinit_CategoryUtil_0() CLASS CategoryUtil
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryUtil()
   RETURN Self

    
METHOD getPathLevel_1(l_categoryPath) CLASS CategoryUtil_jstatics
   LOCAL l_count
        l_count := StringUtils_jcls():countMatches_2( l_categoryPath:toString_0(), AbPathData_jcls():getInstance_0():f_SEPARATOR )
        RETURN l_count

    
METHOD getNameFromNode_1(l_node) CLASS CategoryUtil_jstatics
   LOCAL l_attributes, l_attrNode, l_labelNode
        l_attributes := l_node:getAttributes_0()
        l_attrNode := l_attributes:getNamedItem_1( CategoryData_jcls():getInstance_0():f_LABEL )
        IF ( l_attrNode != NIL )
            RETURN l_attrNode:getValue_0()
        ELSE
            l_labelNode := DomSearchHelper_jcls():getNodeNoThrow_2( CategoryData_jcls():getInstance_0():f_LABEL, l_node:getChildNodes_0() )
            IF ( l_labelNode != NIL )
                RETURN DomNodeHelper_jcls():getTextNodeValue_1( l_labelNode )
            ENDIF
        ENDIF
        RETURN StringUtil_jcls():getInstance_0():f_EMPTY_STRING



