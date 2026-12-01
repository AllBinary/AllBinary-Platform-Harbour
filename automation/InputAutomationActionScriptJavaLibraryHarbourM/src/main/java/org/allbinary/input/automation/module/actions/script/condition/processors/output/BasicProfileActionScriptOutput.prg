// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.actions.script.condition.processors.output
#include "hbclass.ch"

CREATE CLASS BasicProfileActionScriptOutput INHERIT BasicProfileActionScriptProcessor
   MESSAGE initFields_BasicProfileActionScriptOutput METHOD jm1()
   METHOD jifaces()
   MESSAGE jinit_BasicProfileActionScriptOutput_2 METHOD jm2(l_label, l_node)
   MESSAGE jinit_BasicProfileActionScriptOutput_1 METHOD jm3(l_label)
   METHOD toXmlNode_1(l_document)
ENDCLASS

CREATE CLASS BasicProfileActionScriptOutput_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicProfileActionScriptOutput_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicProfileActionScriptOutput_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicProfileActionScriptOutput_jstatics
   RETURN Self

METHOD jm1() CLASS BasicProfileActionScriptOutput
   BasicProfileActionScriptOutput_jcls()
   RETURN Self

METHOD jifaces() CLASS BasicProfileActionScriptOutput
   RETURN " ProfileActionScriptOutputInterface " + ::BasicProfileActionScriptProcessor:jifaces()

    
METHOD jm2(l_label, l_node) CLASS BasicProfileActionScriptOutput
        ::BasicProfileActionScriptProcessor:jinit_BasicProfileActionScriptProcessor_2( l_label, l_node )
        ::initFields_BasicProfileActionScriptOutput()
   RETURN Self

    
METHOD jm3(l_label) CLASS BasicProfileActionScriptOutput
        ::BasicProfileActionScriptProcessor:jinit_BasicProfileActionScriptProcessor_1( l_label )
        ::initFields_BasicProfileActionScriptOutput()
   RETURN Self

    
METHOD toXmlNode_1(l_document) CLASS BasicProfileActionScriptOutput
   LOCAL l_node
        l_node := l_document:createElement_1( GenericProfileActionScriptOutputData_jcls():f_NAME )
        RETURN l_node



