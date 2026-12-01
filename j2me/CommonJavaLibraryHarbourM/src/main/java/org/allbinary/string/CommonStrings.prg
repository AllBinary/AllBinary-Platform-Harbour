// Generated Code Do Not Modify
// package org.allbinary.string
#include "hbclass.ch"

CREATE CLASS CommonStrings INHERIT JObject
   VAR f_EMPTY
   VAR f_CREATE_IMAGE
   VAR f_PLEASE_WAIT
   VAR f_PLEASE_WAIT_FOR_SERVER
   VAR f_PERIODS
   VAR f_LOADING
   VAR f_CONSTRUCTOR
   VAR f_START
   VAR f_END
   VAR f_EXCEPTION
   VAR f_EXCEPTION_LABEL
   VAR f_CLEANUP
   VAR f_INIT
   VAR f_CLOSE
   VAR f_UP
   VAR f_DOWN
   VAR f_LEFT
   VAR f_RIGHT
   VAR f_DIRECTION_NAME
   VAR f_CREATE
   VAR f_REMOVE
   VAR f_UPDATE
   VAR f_DELETE_6
   VAR f_delete_0
   VAR f_LOAD
   VAR f_SAVE
   VAR f_ADD
   VAR f_DROP
   VAR f_INSERT
   VAR f_VISIT
   VAR f_START_METHOD_NAME
   VAR f_END_METHOD_NAME
   VAR f_GET
   VAR f_PROCESS
   VAR f_GET_INSTANCE
   VAR f_GET_LIST
   VAR f_RUN
   VAR f_START_RUNNABLE
   VAR f_RUNNING
   VAR f_END_RUNNABLE
   VAR f_DISABLE
   VAR f_ENABLE
   VAR f_SUCCESS
   VAR f_FAILURE
   VAR f_NOT_IMPLEMENTED
   VAR f_UNKNOWN
   VAR f_ON_EVENT
   VAR f_IS_VALID
   VAR f_TOSTRING
   VAR f_ADD_LISTENER
   VAR f_REMOVE_LISTENER
   VAR f_SIZE
   METHOD initFields_CommonStrings()
   METHOD jinit_CommonStrings_0()
ENDCLASS

CREATE CLASS CommonStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommonStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommonStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommonStrings_jstatics
    ::f_instance := CommonStrings():jinit_CommonStrings_0()
   RETURN Self

METHOD initFields_CommonStrings() CLASS CommonStrings
   CommonStrings_jcls()
    ::f_EMPTY := e"Empty"
    ::f_CREATE_IMAGE := e"createImage"
    ::f_PLEASE_WAIT := e"Please Wait"
    ::f_PLEASE_WAIT_FOR_SERVER := e"Please Wait Getting Data From Server..."
    ::f_PERIODS := e"..."
    ::f_LOADING := e"Loading..."
    ::f_CONSTRUCTOR := e"Constructor"
    ::f_START := e"Start"
    ::f_END := e"End"
    ::f_EXCEPTION := e"Exception"
    ::f_EXCEPTION_LABEL := e"Exception: "
    ::f_CLEANUP := e"cleanup"
    ::f_INIT := e"init"
    ::f_CLOSE := e"close"
    ::f_UP := e"up"
    ::f_DOWN := e"down"
    ::f_LEFT := e"left"
    ::f_RIGHT := e"right"
    ::f_DIRECTION_NAME := { Self:f_DOWN, Self:f_LEFT, Self:f_RIGHT, Self:f_UP }
    ::f_CREATE := e"Create"
    ::f_REMOVE := e"Remove"
    ::f_UPDATE := e"Update"
    ::f_DELETE_6 := e"Delete"
    ::f_delete_0 := e"delete"
    ::f_LOAD := e"load"
    ::f_SAVE := e"save"
    ::f_ADD := e"Add"
    ::f_DROP := e"Drop"
    ::f_INSERT := e"Insert"
    ::f_VISIT := e"visit"
    ::f_START_METHOD_NAME := Self:f_START
    ::f_END_METHOD_NAME := e"end"
    ::f_GET := e"get"
    ::f_PROCESS := e"process"
    ::f_GET_INSTANCE := e"getInstance"
    ::f_GET_LIST := e"getList"
    ::f_RUN := e"run"
    ::f_START_RUNNABLE := e"Start Runnable"
    ::f_RUNNING := e"Running"
    ::f_END_RUNNABLE := e"End Runnable"
    ::f_DISABLE := e"disable"
    ::f_ENABLE := e"enable"
    ::f_SUCCESS := e"Command Success"
    ::f_FAILURE := e"Command Failed"
    ::f_NOT_IMPLEMENTED := e"Not Implemented"
    ::f_UNKNOWN := e"Unknown"
    ::f_ON_EVENT := e"onEvent"
    ::f_IS_VALID := e"isValid"
    ::f_TOSTRING := e"toString"
    ::f_ADD_LISTENER := e"addListener"
    ::f_REMOVE_LISTENER := e"removeListener"
    ::f_SIZE := e"size"
   RETURN Self

METHOD jinit_CommonStrings_0() CLASS CommonStrings
   ::JObject:jinit_JObject_0()
   ::initFields_CommonStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS CommonStrings_jstatics
        RETURN CommonStrings_jcls():f_instance



