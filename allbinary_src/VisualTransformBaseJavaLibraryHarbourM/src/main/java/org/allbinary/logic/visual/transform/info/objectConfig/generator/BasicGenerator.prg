// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include "hbclass.ch"

CREATE CLASS BasicGenerator INHERIT TransformInfoObjectConfigGenerator
   VAR f_logUtil
   METHOD initFields_BasicGenerator()
   METHOD jinit_BasicGenerator_0()
   METHOD process_1(l_input)
ENDCLASS

CREATE CLASS BasicGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGenerator_jstatics
   RETURN Self

METHOD initFields_BasicGenerator() CLASS BasicGenerator
   BasicGenerator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_BasicGenerator_0() CLASS BasicGenerator
   ::TransformInfoObjectConfigGenerator:jinit_TransformInfoObjectConfigGenerator_0()
   ::initFields_BasicGenerator()
   RETURN Self

    
METHOD process_1(l_input) CLASS BasicGenerator
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
            Self:f_logUtil:putF_3( e"Processing", Self, Self:f_commonStrings:f_PROCESS )
        ENDIF
        RETURN l_input



