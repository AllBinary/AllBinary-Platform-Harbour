// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS StoreThemeCategoriesView INHERIT JObject
   VAR f_categoryInterface
   METHOD initFields_StoreThemeCategoriesView()
   METHOD jifaces()
   METHOD jinit_StoreThemeCategoriesView_1(l_categoryInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StoreThemeCategoriesView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreThemeCategoriesView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreThemeCategoriesView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreThemeCategoriesView_jstatics
   RETURN Self

METHOD initFields_StoreThemeCategoriesView() CLASS StoreThemeCategoriesView
   StoreThemeCategoriesView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreThemeCategoriesView
   RETURN " DomNodeInterface " + ::JObject:jifaces()

    
METHOD jinit_StoreThemeCategoriesView_1(l_categoryInterface) CLASS StoreThemeCategoriesView
   ::JObject:jinit_JObject_0()
   ::initFields_StoreThemeCategoriesView()
        Self:f_categoryInterface := l_categoryInterface
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StoreThemeCategoriesView
   LOCAL l_node, l_childArray, l_size, l_i, jvforN68113, l_childCategoryInterface, l_childCategoryNode
        l_node := StoreThemeCategoryView():jinit_StoreThemeCategoryView_1( Self:f_categoryInterface ):toXmlNode_1( l_document )
        l_childArray := Self:f_categoryInterface:getChildNodes_0():toArray_0()
        l_size := Len( l_childArray )
        l_i := 0
        jvforN68113 := .T.
        DO WHILE IIF( jvforN68113, ( jvforN68113 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_childCategoryInterface := l_childArray[ l_i + 1 ]
            l_childCategoryNode := StoreThemeCategoriesView():jinit_StoreThemeCategoriesView_1( l_childCategoryInterface ):toXmlNode_1( l_document )
            l_node:appendChild_1( l_childCategoryNode )
        ENDDO
        RETURN l_node



