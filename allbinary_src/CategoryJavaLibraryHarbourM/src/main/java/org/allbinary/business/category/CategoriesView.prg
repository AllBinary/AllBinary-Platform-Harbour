// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS CategoriesView INHERIT JObject
   VAR f_categoryInterface
   METHOD initFields_CategoriesView()
   METHOD jifaces()
   METHOD jinit_CategoriesView_1(l_categoryInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS CategoriesView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CategoriesView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoriesView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoriesView_jstatics
   RETURN Self

METHOD initFields_CategoriesView() CLASS CategoriesView
   CategoriesView_jcls()
   RETURN Self

METHOD jifaces() CLASS CategoriesView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_CategoriesView_1(l_categoryInterface) CLASS CategoriesView
   ::JObject:jinit_JObject_0()
   ::initFields_CategoriesView()
        Self:f_categoryInterface := l_categoryInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS CategoriesView
   LOCAL l_node, l_childArray, l_size, l_i, jvforN67870, l_childCategoryInterface, l_childCategoryNode
        l_node := CategoryView():jinit_CategoryView_1( Self:f_categoryInterface ):toXmlNode_1( l_document )
        l_childArray := Self:f_categoryInterface:getChildNodes_0():toArray_0()
        l_size := Len( l_childArray )
        l_i := 0
        jvforN67870 := .T.
        DO WHILE IIF( jvforN67870, ( jvforN67870 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_childCategoryInterface := l_childArray[ l_i + 1 ]
            l_childCategoryNode := CategoriesView():jinit_CategoriesView_1( l_childCategoryInterface ):toXmlNode_1( l_document )
            l_node:appendChild_1( l_childCategoryNode )
        ENDDO
        RETURN l_node



