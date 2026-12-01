// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS StoreThemeCategoryValidationView INHERIT StoreThemeCategoryView
   MESSAGE initFields_StoreThemeCategoryValidationView METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreThemeCategoryValidationView_1 METHOD jm2(l_categoryInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
ENDCLASS

CREATE CLASS StoreThemeCategoryValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreThemeCategoryValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreThemeCategoryValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreThemeCategoryValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS StoreThemeCategoryValidationView
   StoreThemeCategoryValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreThemeCategoryValidationView
   RETURN " ValidationInterface " + ::StoreThemeCategoryView:jifaces()

    
METHOD jm2(l_categoryInterface) CLASS StoreThemeCategoryValidationView
        ::StoreThemeCategoryView:jinit_StoreThemeCategoryView_1( l_categoryInterface )
        ::initFields_StoreThemeCategoryValidationView()
   RETURN Self

    
METHOD isValid_0() CLASS StoreThemeCategoryValidationView
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS StoreThemeCategoryValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS StoreThemeCategoryValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS StoreThemeCategoryValidationView
        RETURN e"Error"



