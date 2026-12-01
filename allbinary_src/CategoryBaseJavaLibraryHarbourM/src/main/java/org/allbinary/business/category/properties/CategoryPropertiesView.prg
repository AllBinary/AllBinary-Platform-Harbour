// Generated Code Do Not Modify
// package org.allbinary.business.category.properties
#include "hbclass.ch"

CREATE CLASS CategoryPropertiesView INHERIT JObject
   VAR f_categoryPropertiesInterface
   METHOD initFields_CategoryPropertiesView()
   METHOD jifaces()
   METHOD jinit_CategoryPropertiesView_1(l_categoryPropertiesInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS CategoryPropertiesView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoryPropertiesView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryPropertiesView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryPropertiesView_jstatics
   RETURN Self

METHOD initFields_CategoryPropertiesView() CLASS CategoryPropertiesView
   CategoryPropertiesView_jcls()
   RETURN Self

METHOD jifaces() CLASS CategoryPropertiesView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_CategoryPropertiesView_1(l_categoryPropertiesInterface) CLASS CategoryPropertiesView
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryPropertiesView()
        Self:f_categoryPropertiesInterface := l_categoryPropertiesInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS CategoryPropertiesView
   LOCAL l_categoryNode, l_newCategoryNode
        l_categoryNode := l_document:createElement_1( CategoryData_jcls():getInstance_0():f_NAME )
        l_newCategoryNode := l_categoryNode
        l_newCategoryNode:setAttribute_2( CategoryData_jcls():getInstance_0():f_LABEL, Self:f_categoryPropertiesInterface:getValue_0() )
        RETURN l_categoryNode



