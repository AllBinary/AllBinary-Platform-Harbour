// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS StoreThemeCategoryInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_StoreThemeCategoryInterface_0()
   METHOD addTheme_1(l_themeValidation)
   METHOD getThemes_0()
ENDCLASS

CREATE CLASS StoreThemeCategoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreThemeCategoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreThemeCategoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreThemeCategoryInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS StoreThemeCategoryInterface
   RETURN " CategoryInterface TableMappingInterface ValidationInterface CompositeTransformInfoInterface " + ::JObject:jifaces()

METHOD jinit_StoreThemeCategoryInterface_0() CLASS StoreThemeCategoryInterface
   RETURN Self

    
METHOD addTheme_1(l_themeValidation) CLASS StoreThemeCategoryInterface
   Break( JR_AbstractMethod( "addTheme" ) )
   RETURN NIL

    
METHOD getThemes_0() CLASS StoreThemeCategoryInterface
   Break( JR_AbstractMethod( "getThemes" ) )
   RETURN NIL



