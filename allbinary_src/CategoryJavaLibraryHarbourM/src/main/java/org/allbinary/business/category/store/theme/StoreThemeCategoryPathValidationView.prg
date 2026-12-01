// Generated Code Do Not Modify
// package org.allbinary.business.category.store.theme
#include "hbclass.ch"

CREATE CLASS StoreThemeCategoryPathValidationView INHERIT StoreThemeCategoryPathView
   MESSAGE initFields_StoreThemeCategoryPat_bc8bc0379a METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_StoreThemeCategoryPathValidationView_1 METHOD jm2(l_categoryInterface)
   METHOD isValid_0()
   METHOD toValidationInfoDoc_0()
   METHOD toValidationInfoNode_1(l_document)
   METHOD validationInfo_0()
ENDCLASS

CREATE CLASS StoreThemeCategoryPathValidationView_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreThemeCategoryPathValidationView_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreThemeCategoryPathValidationView_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreThemeCategoryPathValidationView_jstatics
   RETURN Self

METHOD jm1() CLASS StoreThemeCategoryPathValidationView
   StoreThemeCategoryPathValidationView_jcls()
   RETURN Self

METHOD jifaces() CLASS StoreThemeCategoryPathValidationView
   RETURN " ValidationInterface " + ::StoreThemeCategoryPathView:jifaces()

    
METHOD jm2(l_categoryInterface) CLASS StoreThemeCategoryPathValidationView
        ::StoreThemeCategoryPathView:jinit_StoreThemeCategoryPathView_1( l_categoryInterface )
        ::initFields_StoreThemeCategoryPat_bc8bc0379a()
   RETURN Self

    
METHOD isValid_0() CLASS StoreThemeCategoryPathValidationView
        RETURN .T.

    
METHOD toValidationInfoDoc_0() CLASS StoreThemeCategoryPathValidationView
        RETURN NIL

    
METHOD toValidationInfoNode_1(l_document) CLASS StoreThemeCategoryPathValidationView
        RETURN NIL

    
METHOD validationInfo_0() CLASS StoreThemeCategoryPathValidationView
        RETURN e"Error"



