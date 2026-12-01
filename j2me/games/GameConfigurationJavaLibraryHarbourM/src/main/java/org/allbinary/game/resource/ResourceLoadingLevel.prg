// Generated Code Do Not Modify
// package org.allbinary.game.resource
#include "hbclass.ch"

CREATE CLASS ResourceLoadingLevel INHERIT JObject
   VAR f_name
   VAR f_level INIT 0
   METHOD initFields_ResourceLoadingLevel()
   METHOD jinit_ResourceLoadingLevel_2(l_name, l_level)
   METHOD getLevel_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS ResourceLoadingLevel_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ResourceLoadingLevel_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ResourceLoadingLevel_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ResourceLoadingLevel_jstatics
   RETURN Self

METHOD initFields_ResourceLoadingLevel() CLASS ResourceLoadingLevel
   ResourceLoadingLevel_jcls()
   RETURN Self

    
METHOD jinit_ResourceLoadingLevel_2(l_name, l_level) CLASS ResourceLoadingLevel
   ::JObject:jinit_JObject_0()
   ::initFields_ResourceLoadingLevel()
        Self:f_name := l_name
        Self:f_level := l_level
   RETURN Self

    
METHOD getLevel_0() CLASS ResourceLoadingLevel
        RETURN Self:f_level

    
METHOD getName_0() CLASS ResourceLoadingLevel
        RETURN Self:f_name



