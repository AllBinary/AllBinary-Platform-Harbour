// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS StoreThemeCategoryView INHERIT CategoryView
   METHOD initFields_StoreThemeCategoryView()
   METHOD jifaces()
   METHOD jinit_StoreThemeCategoryView_1(l_categoryInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StoreThemeCategoryView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreThemeCategoryView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreThemeCategoryView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreThemeCategoryView_jstatics
   RETURN Self

METHOD initFields_StoreThemeCategoryView() CLASS StoreThemeCategoryView
   StoreThemeCategoryView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreThemeCategoryView
   RETURN " DomNodeInterface " + ::CategoryView:jifaces()

    
METHOD jinit_StoreThemeCategoryView_1(l_categoryInterface) CLASS StoreThemeCategoryView
        ::CategoryView:jinit_CategoryView_1( l_categoryInterface )
        ::initFields_StoreThemeCategoryView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StoreThemeCategoryView
   LOCAL l_node, l_storeThemeCategoryInterface, l_themeValidationArray, l_size, l_index, jvforN68748, l_themeValidation
        l_node := ::CategoryView:toXmlNode_1( l_document )
        l_storeThemeCategoryInterface := ::getCategoryInterface_0()
        l_themeValidationArray := l_storeThemeCategoryInterface:getThemes_0():toArray_0()
        Arrays_jcls():sort_2( l_themeValidationArray, ThemeComparator():jinit_ThemeComparator_0() )
        l_size := Len( l_themeValidationArray )
        l_index := 0
        jvforN68748 := .T.
        DO WHILE IIF( jvforN68748, ( jvforN68748 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_themeValidation := l_themeValidationArray[ l_index + 1 ]
            l_node:appendChild_1( l_themeValidation:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node



