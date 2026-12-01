// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigGenerator INHERIT JObject
   VAR f_commonStrings
   MESSAGE initFields_TransformInfoObjectCo_f237941ac9 METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_TransformInfoObjectConfigGenerator_0 METHOD jm2()
   METHOD process_1(l_input)
ENDCLASS

CREATE CLASS TransformInfoObjectConfigGenerator_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoObjectConfigGenerator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigGenerator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigGenerator_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigGenerator
   TransformInfoObjectConfigGenerator_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS TransformInfoObjectConfigGenerator
   RETURN " TransformInfoObjectConfigGeneratorInterface " + ::JObject:jifaces()

METHOD jm2() CLASS TransformInfoObjectConfigGenerator
   ::JObject:jinit_JObject_0()
   ::initFields_TransformInfoObjectCo_f237941ac9()
   RETURN Self

    
METHOD process_1(l_input) CLASS TransformInfoObjectConfigGenerator
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



