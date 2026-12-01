// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS ImageActionScriptOutputProcessor INHERIT JObject
   VAR f_logUtil
   MESSAGE initFields_ImageActionScriptOutputProcessor METHOD jm1()
   MESSAGE jinit_ImageActionScriptOutputProcessor_0 METHOD jm2()
ENDCLASS

CREATE CLASS ImageActionScriptOutputProcessor_jstatics
   METHOD jclinit()
   METHOD process_2(l_imageActionScriptOutputInterface, l_frame)
ENDCLASS

FUNCTION ImageActionScriptOutputProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ImageActionScriptOutputProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ImageActionScriptOutputProcessor_jstatics
   RETURN Self

METHOD jm1() CLASS ImageActionScriptOutputProcessor
   ImageActionScriptOutputProcessor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS ImageActionScriptOutputProcessor
   ::JObject:jinit_JObject_0()
   ::initFields_ImageActionScriptOutputProcessor()
   RETURN Self

    
METHOD process_2(l_imageActionScriptOutputInterface, l_frame) CLASS ImageActionScriptOutputProcessor_jstatics
   LOCAL l_logUtil, l_commonStrings, l_imageTypes, l_vector, l_size, l_index, jvforN68663, l_imageType, l_imageIOInterface
        l_logUtil := LogUtil_jcls():getInstance_0()
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_logUtil:putF_3( ( e"Start - Processing at: " + l_imageActionScriptOutputInterface:toString_0() ), e"ImageActionScriptOutputProcessor", l_commonStrings:f_PROCESS )
        l_imageTypes := l_imageActionScriptOutputInterface:getImageTypes_0()
        l_vector := l_imageTypes:getVector_0()
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68663 := .T.
        DO WHILE IIF( jvforN68663, ( jvforN68663 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_imageType := l_vector:get_1( l_index )
            l_imageIOInterface := InputImageIOInterfaceFactory_jcls():getInstance_1( l_imageType )
            l_imageIOInterface:save_1( l_frame )
        ENDDO
    RETURN NIL



