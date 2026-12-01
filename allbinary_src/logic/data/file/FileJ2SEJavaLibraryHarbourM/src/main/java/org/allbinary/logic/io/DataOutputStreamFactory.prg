// Generated Code Do Not Modify
// package org.allbinary.logic.io
#include "hbclass.ch"

CREATE CLASS DataOutputStreamFactory INHERIT JObject
   METHOD initFields_DataOutputStreamFactory()
   METHOD jinit_DataOutputStreamFactory_0()
   METHOD getInstanceForAbFile_1(l_file)
   METHOD getInstance_2(l_filePath, l_fileName)
ENDCLASS

CREATE CLASS DataOutputStreamFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DataOutputStreamFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DataOutputStreamFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DataOutputStreamFactory_jstatics
    ::f_instance := DataOutputStreamFactory():jinit_DataOutputStreamFactory_0()
   RETURN Self

METHOD initFields_DataOutputStreamFactory() CLASS DataOutputStreamFactory
   DataOutputStreamFactory_jcls()
   RETURN Self

METHOD jinit_DataOutputStreamFactory_0() CLASS DataOutputStreamFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DataOutputStreamFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS DataOutputStreamFactory_jstatics
        RETURN DataOutputStreamFactory_jcls():f_instance

    
METHOD getInstanceForAbFile_1(l_file) CLASS DataOutputStreamFactory
   LOCAL l_idFileOutputStream, l_idOutData
        l_idFileOutputStream := AbFileOutputStream_jcls():createFromAbFile_1( l_file )
        l_idOutData := AbDataOutputStream():jinit_AbDataOutputStream_1( l_idFileOutputStream )
        RETURN l_idOutData

    
METHOD getInstance_2(l_filePath, l_fileName) CLASS DataOutputStreamFactory
   LOCAL l_fileStreamFactory, l_fileOutputStream, l_idOutData
        l_fileStreamFactory := FileStreamFactory_jcls():getInstance_0()
        l_fileOutputStream := l_fileStreamFactory:getFileOutputStreamInstance_2( l_filePath, l_fileName )
        l_idOutData := AbDataOutputStream():jinit_AbDataOutputStream_1( l_fileOutputStream )
        RETURN l_idOutData



