// Generated Code Do Not Modify
// package org.allbinary.graphics.form
#include "hbclass.ch"

CREATE CLASS FormTypeFactory INHERIT JObject
   VAR f_UNK
   VAR f_NULL_FORM_TYPE
   VAR f_TEMP_HORIZONTAL_FORM
   VAR f_HORIZONTAL_FORM
   VAR f_VERTICAL_CENTER_FORM
   METHOD initFields_FormTypeFactory()
   METHOD jinit_FormTypeFactory_0()
   METHOD getFormType_0()
ENDCLASS

CREATE CLASS FormTypeFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FormTypeFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FormTypeFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FormTypeFactory_jstatics
    ::f_instance := FormTypeFactory():jinit_FormTypeFactory_0()
   RETURN Self

METHOD initFields_FormTypeFactory() CLASS FormTypeFactory
   FormTypeFactory_jcls()
    ::f_UNK := e"Unknown FormType"
    ::f_NULL_FORM_TYPE := FormType():jinit_FormType_1( StringUtil_jcls():getInstance_0():f_NULL_STRING )
    ::f_TEMP_HORIZONTAL_FORM := FormType():jinit_FormType_1( e"TempHorizontal" )
    ::f_HORIZONTAL_FORM := FormType():jinit_FormType_1( e"Horizontal" )
    ::f_VERTICAL_CENTER_FORM := FormType():jinit_FormType_1( e"Vertical" )
   RETURN Self

METHOD jinit_FormTypeFactory_0() CLASS FormTypeFactory
   ::JObject:jinit_JObject_0()
   ::initFields_FormTypeFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS FormTypeFactory_jstatics
        RETURN FormTypeFactory_jcls():f_instance

    
METHOD getFormType_0() CLASS FormTypeFactory
   LOCAL l_displayInfo, l_formType
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_formType := NIL
        IF l_displayInfo:isPortrait_0()
            l_formType := Self:f_VERTICAL_CENTER_FORM
        ELSE
            l_formType := Self:f_HORIZONTAL_FORM
        ENDIF
        RETURN l_formType



