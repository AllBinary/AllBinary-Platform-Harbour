// Generated Code Do Not Modify
// package org.allbinary.logic.system.security.crypt.jcehelper
#include "hbclass.ch"

CREATE CLASS BaseSecretComposite INHERIT JObject
   METHOD initFields_BaseSecretComposite()
   METHOD jinit_BaseSecretComposite_0()
   METHOD encrypt_1(l_array)
   METHOD decrypt_1(l_array)
ENDCLASS

CREATE CLASS BaseSecretComposite_jstatics
   VAR f_NULL_SECRET_COMPOSITE
   METHOD jclinit()
ENDCLASS

FUNCTION BaseSecretComposite_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BaseSecretComposite_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BaseSecretComposite_jstatics
    ::f_NULL_SECRET_COMPOSITE := BaseSecretComposite():jinit_BaseSecretComposite_0()
   RETURN Self

METHOD initFields_BaseSecretComposite() CLASS BaseSecretComposite
   BaseSecretComposite_jcls()
   RETURN Self

METHOD jinit_BaseSecretComposite_0() CLASS BaseSecretComposite
   ::JObject:jinit_JObject_0()
   ::initFields_BaseSecretComposite()
   RETURN Self

    
METHOD encrypt_1(l_array) CLASS BaseSecretComposite
        RETURN NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY

    
METHOD decrypt_1(l_array) CLASS BaseSecretComposite
        RETURN NullUtil_jcls():getInstance_0():f_NULL_BYTE_ARRAY



