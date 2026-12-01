// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS CustomTransformInfo INHERIT TransformInfo
   METHOD initFields_CustomTransformInfo()
   METHOD jifaces()
   METHOD jinit_CustomTransformInfo_8(l_outputTypeName, l_inputOutputTypeName, l_inputOutputTypeFile, l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName)
ENDCLASS

CREATE CLASS CustomTransformInfo_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CustomTransformInfo_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CustomTransformInfo_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CustomTransformInfo_jstatics
   RETURN Self

METHOD initFields_CustomTransformInfo() CLASS CustomTransformInfo
   CustomTransformInfo_jcls()
   RETURN Self

METHOD jifaces() CLASS CustomTransformInfo
   RETURN " TransformInfoInterface " + ::TransformInfo:jifaces()

    
METHOD jinit_CustomTransformInfo_8(l_outputTypeName, l_inputOutputTypeName, l_inputOutputTypeFile, l_name, l_objectFileName, l_objectConfigFileName, l_templateFileName, l_dataFileName) CLASS CustomTransformInfo
   ::TransformInfo:jinit_TransformInfo_0()
   ::initFields_CustomTransformInfo()
   RETURN Self



