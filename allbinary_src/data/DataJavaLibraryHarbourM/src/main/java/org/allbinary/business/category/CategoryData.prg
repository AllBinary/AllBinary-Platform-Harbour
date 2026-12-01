// Generated Code Do Not Modify
// package org.allbinary.business.category
#include "hbclass.ch"

CREATE CLASS CategoryData INHERIT JObject
   VAR f_PARENT
   VAR f_NAME
   VAR f_PATH
   VAR f_LABEL
   VAR f_VIEW
   VAR f_LEVEL
   VAR f_REQUEST
   VAR f_ROOTCATEGORY
   VAR f_UNCRYPTED_EXTENSION
   VAR f_ENCRYPTED_EXTENSION
   METHOD initFields_CategoryData()
   METHOD jinit_CategoryData_0()
ENDCLASS

CREATE CLASS CategoryData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CategoryData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CategoryData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CategoryData_jstatics
    ::f_instance := CategoryData():jinit_CategoryData_0()
   RETURN Self

METHOD initFields_CategoryData() CLASS CategoryData
   CategoryData_jcls()
    ::f_PARENT := e"CATEGORY_PARENT"
    ::f_NAME := e"CATEGORY_NAME"
    ::f_PATH := e"CATEGORY_PATH"
    ::f_LABEL := e"CATEGORY_LABEL"
    ::f_VIEW := e"CATEGORY_VIEW_CATEGORY"
    ::f_LEVEL := e"CATEGORY_LEVEL"
    ::f_REQUEST := e"request"
    ::f_ROOTCATEGORY := e"Category"
    ::f_UNCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_UNCRYPTED_EXTENSION
    ::f_ENCRYPTED_EXTENSION := CommonDataFileStrings_jcls():getInstance_0():f_ENCRYPTED_EXTENSION
   RETURN Self

    
METHOD getInstance_0() CLASS CategoryData_jstatics
        RETURN CategoryData_jcls():f_instance

    
METHOD jinit_CategoryData_0() CLASS CategoryData
   ::JObject:jinit_JObject_0()
   ::initFields_CategoryData()
   RETURN Self



