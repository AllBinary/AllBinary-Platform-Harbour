// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS InputProcessorFactory INHERIT JObject
   VAR f_inputProcessor
   METHOD initFields_InputProcessorFactory()
   METHOD jinit_InputProcessorFactory_0()
   METHOD getInputProcessor_0()
ENDCLASS

CREATE CLASS InputProcessorFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION InputProcessorFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputProcessorFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputProcessorFactory_jstatics
    ::f_instance := InputProcessorFactory():jinit_InputProcessorFactory_0()
   RETURN Self

METHOD initFields_InputProcessorFactory() CLASS InputProcessorFactory
   InputProcessorFactory_jcls()
    ::f_inputProcessor := InputProcessor():jinit_InputProcessor_0()
   RETURN Self

METHOD jinit_InputProcessorFactory_0() CLASS InputProcessorFactory
   ::JObject:jinit_JObject_0()
   ::initFields_InputProcessorFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS InputProcessorFactory_jstatics
        RETURN InputProcessorFactory_jcls():f_instance

    
METHOD getInputProcessor_0() CLASS InputProcessorFactory
        RETURN Self:f_inputProcessor



