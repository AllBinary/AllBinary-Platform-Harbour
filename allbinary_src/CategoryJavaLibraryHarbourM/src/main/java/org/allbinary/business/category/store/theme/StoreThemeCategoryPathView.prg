// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS StoreThemeCategoryPathView INHERIT CategoryView
   MESSAGE initFields_StoreThemeCategoryPathView METHOD jm1()
   METHOD jifaces()
   METHOD jinit_StoreThemeCategoryPathView_1(l_categoryInterface)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS StoreThemeCategoryPathView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreThemeCategoryPathView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreThemeCategoryPathView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreThemeCategoryPathView_jstatics
   RETURN Self

METHOD jm1() CLASS StoreThemeCategoryPathView
   StoreThemeCategoryPathView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreThemeCategoryPathView
   RETURN " DomNodeInterface " + ::CategoryView:jifaces()

    
METHOD jinit_StoreThemeCategoryPathView_1(l_categoryInterface) CLASS StoreThemeCategoryPathView
        ::CategoryView:jinit_CategoryView_1( l_categoryInterface )
        ::initFields_StoreThemeCategoryPathView()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS StoreThemeCategoryPathView
   LOCAL l_node, l_storeThemeCategoryInterface, l_themeArray, l_size, l_i, jvforN68786, l_themeValidation, l_domNodeInterface
        l_node := ::CategoryView:toXmlNode_1( l_document )
        l_storeThemeCategoryInterface := ::getCategoryInterface_0()
        l_themeArray := l_storeThemeCategoryInterface:getThemes_0():toArray_0()
        l_size := Len( l_themeArray )
        l_i := 0
        jvforN68786 := .T.
        DO WHILE IIF( jvforN68786, ( jvforN68786 := .F., .T. ), ( l_i++, .T. ) ) .AND. ( ( l_i < l_size ) )
            l_themeValidation := l_themeArray[ l_i + 1 ]
            l_domNodeInterface := ThemePropertiesView():jinit_ThemePropertiesView_1( l_themeValidation )
            l_node:appendChild_1( l_domNodeInterface:toXmlNode_1( l_document ) )
        ENDDO
        RETURN l_node



