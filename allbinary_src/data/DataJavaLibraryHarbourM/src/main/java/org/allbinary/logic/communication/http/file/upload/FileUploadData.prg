// Generated Code Do Not Modify
// package org.allbinary.logic.communication.http.file.upload
#include "hbclass.ch"

CREATE CLASS FileUploadData INHERIT JObject
   VAR f_FILE
   VAR f_UPLOAD_TO_FILE_PATH
   VAR f_FILE_DATA
   METHOD initFields_FileUploadData()
   METHOD jinit_FileUploadData_0()
ENDCLASS

CREATE CLASS FileUploadData_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION FileUploadData_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := FileUploadData_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS FileUploadData_jstatics
    ::f_instance := FileUploadData():jinit_FileUploadData_0()
   RETURN Self

METHOD initFields_FileUploadData() CLASS FileUploadData
   FileUploadData_jcls()
    ::f_FILE := e"download_file_permissions.xml"
    ::f_UPLOAD_TO_FILE_PATH := e"FILE_UPLOAD_UPLOAD_TO_FILE_PATH"
    ::f_FILE_DATA := e"FILE_UPLOAD_FILE_DATA"
   RETURN Self

METHOD jinit_FileUploadData_0() CLASS FileUploadData
   ::JObject:jinit_JObject_0()
   ::initFields_FileUploadData()
   RETURN Self

    
METHOD getInstance_0() CLASS FileUploadData_jstatics
        RETURN FileUploadData_jcls():f_instance



