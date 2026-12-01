// Generated Code Do Not Modify
// package org.allbinary.logic.io.file
#include "hbclass.ch"

CREATE CLASS CommonDataFileStrings INHERIT JObject
   VAR f_XML
   VAR f__XML
   VAR f_JSON
   VAR f__JSON
   VAR f_XSL
   VAR f__XSL
   VAR f_JAVA
   VAR f__JAVA
   VAR f_KT
   VAR f__KT
   VAR f_TS
   VAR f__TS
   VAR f_JS
   VAR f__JS
   VAR f_CPP
   VAR f__CPP
   VAR f_H
   VAR f__H
   VAR f_PY
   VAR f__PY
   VAR f_GO
   VAR f__GO
   VAR f_CS
   VAR f__CS
   VAR f_ADB
   VAR f__ADB
   VAR f_ADS
   VAR f__ADS
   VAR f_ADA
   VAR f__ADA
   VAR f_RUST
   VAR f__RUST
   VAR f_C
   VAR f__C
   VAR f_CSHARP
   VAR f__CSHARP
   VAR f_ERL
   VAR f__ERL
   VAR f_HS
   VAR f__HS
   VAR f_HX
   VAR f__HX
   VAR f_LUA
   VAR f__LUA
   VAR f_PAS
   VAR f__PAS
   VAR f_ML
   VAR f__ML
   VAR f_PL
   VAR f__PL
   VAR f_RB
   VAR f__RB
   VAR f_ZIG
   VAR f__ZIG
   VAR f_PM
   VAR f__PM
   VAR f_KTS
   VAR f__KTS
   VAR f_CBL
   VAR f__CBL
   VAR f_COB
   VAR f__COB
   VAR f_F90
   VAR f__F90
   VAR f_F
   VAR f__F
   VAR f_DART
   VAR f__DART
   VAR f_EX
   VAR f__EX
   VAR f_EXS
   VAR f__EXS
   VAR f_M
   VAR f__M
   VAR f_SWIFT
   VAR f__SWIFT
   VAR f_ASM
   VAR f__ASM
   VAR f_S
   VAR f__S
   VAR f_NIM
   VAR f__NIM
   VAR f_VALA
   VAR f__VALA
   VAR f_LISP
   VAR f__LISP
   VAR f_RKT
   VAR f__RKT
   VAR f_SCM
   VAR f__SCM
   VAR f_AS
   VAR f__AS
   VAR f_OBX
   VAR f__OBX
   VAR f_SCALA
   VAR f__SCALA
   VAR f_GROOVY
   VAR f__GROOVY
   VAR f_JL
   VAR f__JL
   VAR f_TCL
   VAR f__TCL
   VAR f_WREN
   VAR f__WREN
   VAR f_JANET
   VAR f__JANET
   VAR f_GR
   VAR f__GR
   VAR f_ELM
   VAR f__ELM
   VAR f_KOTLIN
   VAR f_TYPESCRIPT
   VAR f_JAVASCRIPT
   VAR f_C_PLUS_PLUS
   VAR f_PYTHON
   VAR f_C_SHARP
   VAR f_RUST_NAME
   VAR f_RUBY
   VAR f_PERL
   VAR f_OBJECT_PASCAL
   VAR f_OCAML
   VAR f_HASKELL
   VAR f_HAXE
   VAR f_ERLANG
   VAR f_COBOL
   VAR f_FORTRAN
   VAR f_ELIXIR
   VAR f_OBJECTIVE_C
   VAR f_RACKET
   VAR f_SCHEME
   VAR f_ACTIONSCRIPT
   VAR f_OBERON_PLUS
   VAR f_JULIA
   VAR f_GRAIN
   VAR f_CPLUSPLUS
   VAR f_GOLANG
   VAR f_CSHARP_ALIAS
   VAR f_C23
   VAR f_PASCAL
   VAR f_OBJECT_PASCAL_ALIAS
   VAR f_OBJC
   VAR f_OBJECTIVE_C_ALIAS
   VAR f_ASSEMBLY
   VAR f_COMMON_LISP
   VAR f_OBERON
   VAR f_OBERON_PLUS_ALIAS
   VAR f_KT_SHORT_NAME
   VAR f_TS_SHORT_NAME
   VAR f_JS_SHORT_NAME
   VAR f_CPP_SHORT_NAME
   VAR f_PY_SHORT_NAME
   VAR f_GO_SHORT_NAME
   VAR f_CS_SHORT_NAME
   VAR f_ADA_SHORT_NAME
   VAR f_RUST_SHORT_NAME
   VAR f_LUA_SHORT_NAME
   VAR f_C_SHORT_NAME
   VAR f_ZIG_SHORT_NAME
   VAR f_RB_SHORT_NAME
   VAR f_PL_SHORT_NAME
   VAR f_PAS_SHORT_NAME
   VAR f_ML_SHORT_NAME
   VAR f_HS_SHORT_NAME
   VAR f_HX_SHORT_NAME
   VAR f_ERL_SHORT_NAME
   VAR f_CBL_SHORT_NAME
   VAR f_F90_SHORT_NAME
   VAR f_DART_SHORT_NAME
   VAR f_EX_SHORT_NAME
   VAR f_OBJC_SHORT_NAME
   VAR f_SWIFT_SHORT_NAME
   VAR f_ASM_SHORT_NAME
   VAR f_NIM_SHORT_NAME
   VAR f_VALA_SHORT_NAME
   VAR f_LISP_SHORT_NAME
   VAR f_RKT_SHORT_NAME
   VAR f_SCM_SHORT_NAME
   VAR f_AS_SHORT_NAME
   VAR f_OBX_SHORT_NAME
   VAR f_SCALA_SHORT_NAME
   VAR f_GROOVY_SHORT_NAME
   VAR f_JL_SHORT_NAME
   VAR f_TCL_SHORT_NAME
   VAR f_WREN_SHORT_NAME
   VAR f_JANET_SHORT_NAME
   VAR f_GR_SHORT_NAME
   VAR f_ELM_SHORT_NAME
   VAR f_UNCRYPTED_EXTENSION
   VAR f_ENCRYPTED_EXTENSION
   METHOD initFields_CommonDataFileStrings()
   METHOD jinit_CommonDataFileStrings_0()
ENDCLASS

CREATE CLASS CommonDataFileStrings_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommonDataFileStrings_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommonDataFileStrings_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommonDataFileStrings_jstatics
    ::f_instance := CommonDataFileStrings():jinit_CommonDataFileStrings_0()
   RETURN Self

METHOD initFields_CommonDataFileStrings() CLASS CommonDataFileStrings
   CommonDataFileStrings_jcls()
    ::f_XML := e"xml"
    ::f__XML := e".xml"
    ::f_JSON := e"json"
    ::f__JSON := e".json"
    ::f_XSL := e"xsl"
    ::f__XSL := e".xsl"
    ::f_JAVA := e"java"
    ::f__JAVA := e".java"
    ::f_KT := e"kt"
    ::f__KT := e".kt"
    ::f_TS := e"ts"
    ::f__TS := e".ts"
    ::f_JS := e"js"
    ::f__JS := e".js"
    ::f_CPP := e"cpp"
    ::f__CPP := e".cpp"
    ::f_H := e"h"
    ::f__H := e".h"
    ::f_PY := e"py"
    ::f__PY := e".py"
    ::f_GO := e"go"
    ::f__GO := e".go"
    ::f_CS := e"cs"
    ::f__CS := e".cs"
    ::f_ADB := e"adb"
    ::f__ADB := e".adb"
    ::f_ADS := e"ads"
    ::f__ADS := e".ads"
    ::f_ADA := e"ada"
    ::f__ADA := e".ada"
    ::f_RUST := e"rs"
    ::f__RUST := e".rs"
    ::f_C := e"c"
    ::f__C := e".c"
    ::f_CSHARP := e"cs"
    ::f__CSHARP := e".cs"
    ::f_ERL := e"erl"
    ::f__ERL := e".erl"
    ::f_HS := e"hs"
    ::f__HS := e".hs"
    ::f_HX := e"hx"
    ::f__HX := e".hx"
    ::f_LUA := e"lua"
    ::f__LUA := e".lua"
    ::f_PAS := e"pas"
    ::f__PAS := e".pas"
    ::f_ML := e"ml"
    ::f__ML := e".ml"
    ::f_PL := e"pl"
    ::f__PL := e".pl"
    ::f_RB := e"rb"
    ::f__RB := e".rb"
    ::f_ZIG := e"zig"
    ::f__ZIG := e".zig"
    ::f_PM := e"pm"
    ::f__PM := e".pm"
    ::f_KTS := e"kts"
    ::f__KTS := e".kts"
    ::f_CBL := e"cbl"
    ::f__CBL := e".cbl"
    ::f_COB := e"cob"
    ::f__COB := e".cob"
    ::f_F90 := e"f90"
    ::f__F90 := e".f90"
    ::f_F := e"f"
    ::f__F := e".f"
    ::f_DART := e"dart"
    ::f__DART := e".dart"
    ::f_EX := e"ex"
    ::f__EX := e".ex"
    ::f_EXS := e"exs"
    ::f__EXS := e".exs"
    ::f_M := e"m"
    ::f__M := e".m"
    ::f_SWIFT := e"swift"
    ::f__SWIFT := e".swift"
    ::f_ASM := e"asm"
    ::f__ASM := e".asm"
    ::f_S := e"s"
    ::f__S := e".s"
    ::f_NIM := e"nim"
    ::f__NIM := e".nim"
    ::f_VALA := e"vala"
    ::f__VALA := e".vala"
    ::f_LISP := e"lisp"
    ::f__LISP := e".lisp"
    ::f_RKT := e"rkt"
    ::f__RKT := e".rkt"
    ::f_SCM := e"scm"
    ::f__SCM := e".scm"
    ::f_AS := e"as"
    ::f__AS := e".as"
    ::f_OBX := e"obx"
    ::f__OBX := e".obx"
    ::f_SCALA := e"scala"
    ::f__SCALA := e".scala"
    ::f_GROOVY := e"groovy"
    ::f__GROOVY := e".groovy"
    ::f_JL := e"jl"
    ::f__JL := e".jl"
    ::f_TCL := e"tcl"
    ::f__TCL := e".tcl"
    ::f_WREN := e"wren"
    ::f__WREN := e".wren"
    ::f_JANET := e"janet"
    ::f__JANET := e".janet"
    ::f_GR := e"gr"
    ::f__GR := e".gr"
    ::f_ELM := e"elm"
    ::f__ELM := e".elm"
    ::f_KOTLIN := e"kotlin"
    ::f_TYPESCRIPT := e"typescript"
    ::f_JAVASCRIPT := e"javascript"
    ::f_C_PLUS_PLUS := e"c++"
    ::f_PYTHON := e"python"
    ::f_C_SHARP := e"c#"
    ::f_RUST_NAME := e"rust"
    ::f_RUBY := e"ruby"
    ::f_PERL := e"perl"
    ::f_OBJECT_PASCAL := e"objectpascal"
    ::f_OCAML := e"ocaml"
    ::f_HASKELL := e"haskell"
    ::f_HAXE := e"haxe"
    ::f_ERLANG := e"erlang"
    ::f_COBOL := e"cobol"
    ::f_FORTRAN := e"fortran"
    ::f_ELIXIR := e"elixir"
    ::f_OBJECTIVE_C := e"objective-c"
    ::f_RACKET := e"racket"
    ::f_SCHEME := e"scheme"
    ::f_ACTIONSCRIPT := e"actionscript"
    ::f_OBERON_PLUS := e"oberon+"
    ::f_JULIA := e"julia"
    ::f_GRAIN := e"grain"
    ::f_CPLUSPLUS := e"cplusplus"
    ::f_GOLANG := e"golang"
    ::f_CSHARP_ALIAS := e"csharp"
    ::f_C23 := e"c23"
    ::f_PASCAL := e"pascal"
    ::f_OBJECT_PASCAL_ALIAS := e"object pascal"
    ::f_OBJC := e"objc"
    ::f_OBJECTIVE_C_ALIAS := e"objectivec"
    ::f_ASSEMBLY := e"assembly"
    ::f_COMMON_LISP := e"common lisp"
    ::f_OBERON := e"oberon"
    ::f_OBERON_PLUS_ALIAS := e"oberonplus"
    ::f_KT_SHORT_NAME := e"Kt"
    ::f_TS_SHORT_NAME := e"Ts"
    ::f_JS_SHORT_NAME := e"Js"
    ::f_CPP_SHORT_NAME := e"Cpp"
    ::f_PY_SHORT_NAME := e"Py"
    ::f_GO_SHORT_NAME := e"Go"
    ::f_CS_SHORT_NAME := e"Cs"
    ::f_ADA_SHORT_NAME := e"Ada"
    ::f_RUST_SHORT_NAME := e"Rust"
    ::f_LUA_SHORT_NAME := e"Lua"
    ::f_C_SHORT_NAME := e"C"
    ::f_ZIG_SHORT_NAME := e"Zig"
    ::f_RB_SHORT_NAME := e"Rb"
    ::f_PL_SHORT_NAME := e"Pl"
    ::f_PAS_SHORT_NAME := e"Pas"
    ::f_ML_SHORT_NAME := e"Ml"
    ::f_HS_SHORT_NAME := e"Hs"
    ::f_HX_SHORT_NAME := e"Hx"
    ::f_ERL_SHORT_NAME := e"Erl"
    ::f_CBL_SHORT_NAME := e"Cbl"
    ::f_F90_SHORT_NAME := e"F90"
    ::f_DART_SHORT_NAME := e"Dart"
    ::f_EX_SHORT_NAME := e"Ex"
    ::f_OBJC_SHORT_NAME := e"ObjC"
    ::f_SWIFT_SHORT_NAME := e"Swift"
    ::f_ASM_SHORT_NAME := e"Asm"
    ::f_NIM_SHORT_NAME := e"Nim"
    ::f_VALA_SHORT_NAME := e"Vala"
    ::f_LISP_SHORT_NAME := e"Lisp"
    ::f_RKT_SHORT_NAME := e"Rkt"
    ::f_SCM_SHORT_NAME := e"Scm"
    ::f_AS_SHORT_NAME := e"As"
    ::f_OBX_SHORT_NAME := e"Obx"
    ::f_SCALA_SHORT_NAME := e"Scala"
    ::f_GROOVY_SHORT_NAME := e"Groovy"
    ::f_JL_SHORT_NAME := e"Jl"
    ::f_TCL_SHORT_NAME := e"Tcl"
    ::f_WREN_SHORT_NAME := e"Wren"
    ::f_JANET_SHORT_NAME := e"Janet"
    ::f_GR_SHORT_NAME := e"Gr"
    ::f_ELM_SHORT_NAME := e"Elm"
    ::f_UNCRYPTED_EXTENSION := Self:f_XML
    ::f_ENCRYPTED_EXTENSION := e"abd"
   RETURN Self

METHOD jinit_CommonDataFileStrings_0() CLASS CommonDataFileStrings
   ::JObject:jinit_JObject_0()
   ::initFields_CommonDataFileStrings()
   RETURN Self

    
METHOD getInstance_0() CLASS CommonDataFileStrings_jstatics
        RETURN CommonDataFileStrings_jcls():f_instance



