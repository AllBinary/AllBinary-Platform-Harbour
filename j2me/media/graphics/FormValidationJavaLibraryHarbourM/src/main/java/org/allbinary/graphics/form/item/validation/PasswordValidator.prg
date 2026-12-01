// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item.validation
#include "hbclass.ch"

CREATE CLASS PasswordValidator INHERIT TextFieldItemValidator
   METHOD initFields_PasswordValidator()
   METHOD jinit_PasswordValidator_4(l_textFieldItem, l_min, l_max, l_allowOnEmpty)
ENDCLASS

CREATE CLASS PasswordValidator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PasswordValidator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PasswordValidator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PasswordValidator_jstatics
   RETURN Self

METHOD initFields_PasswordValidator() CLASS PasswordValidator
   PasswordValidator_jcls()
   RETURN Self

    
METHOD jinit_PasswordValidator_4(l_textFieldItem, l_min, l_max, l_allowOnEmpty) CLASS PasswordValidator
        ::TextFieldItemValidator:jinit_TextFieldItemValidator_4( l_textFieldItem, l_min, l_max, l_allowOnEmpty )
        ::initFields_PasswordValidator()
   RETURN Self



