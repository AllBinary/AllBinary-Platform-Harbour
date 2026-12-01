// Generated Code Do Not Modify
// package org.allbinary.graphics.opengles.shader
#include "hbclass.ch"

CREATE CLASS ShaderStrings INHERIT JObject
   VAR f_NO_PROGRAM_HANDLE
   VAR f_UNIFORM_BLOCK_HANDLE
   VAR f_UNIFORM_HANDLE
   VAR f_UNIFORM_ATTRIBUTE_HANDLE
   METHOD initFields_ShaderStrings()
   METHOD jinit_ShaderStrings_0()
ENDCLASS

CREATE CLASS ShaderStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION ShaderStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ShaderStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ShaderStrings_jstatics
    ::f_instance := ShaderStrings():jinit_ShaderStrings_0()
   RETURN Self

METHOD initFields_ShaderStrings() CLASS ShaderStrings
   ShaderStrings_jcls()
    ::f_NO_PROGRAM_HANDLE := e"No program handle"
    ::f_UNIFORM_BLOCK_HANDLE := e"Uniform Block Handle: "
    ::f_UNIFORM_HANDLE := e"Uniform Handle: "
    ::f_UNIFORM_ATTRIBUTE_HANDLE := e"Uniform Attribute Handle: "
   RETURN Self

METHOD jinit_ShaderStrings_0() CLASS ShaderStrings
   ::JObject:jinit_JObject_0()
   ::initFields_ShaderStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS ShaderStrings_jstatics
        RETURN ShaderStrings_jcls():f_instance



