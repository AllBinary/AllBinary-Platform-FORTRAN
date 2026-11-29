!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!  
! Generated Code Do Not Modify
! package org.allbinary.logic.visual.transform.info
module TransformInfoHttpContext_m
  use JR_m
  use HashMap_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use LogUtil_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use TransformInfoHttp_m
  implicit none

  type, extends(TransformInfoHttp) :: TransformInfoHttpContext
  contains
    procedure :: jm_getPath_0 => TransformInfoHttpContext_jm_getPath_0
    procedure :: jm_getTemplateFilePath_0 => TransformInfoHttpContext_jm_getTemplateFilePath_0
    procedure :: jm_getObjectConfigFilePath_0 => TransformInfoHttpContext_jm_getObjectConfigFilePath_0
    procedure :: jm_getDataFilePath_0 => TransformInfoHttpContext_jm_getDataFilePath_0
  end type


contains

  function TransformInfoHttpContext_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpContext), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpContext)
      jresult => object
    end select
  end function

  recursive function TransformInfoHttpContext_jnew_3(j_databaseHashMap, j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_databaseHashMap
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttpContext), pointer :: this
    class(StringMaker), pointer :: j_stringBuffer
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttpContext'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N70102 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70102%jm_contains_1(jtemp1%f_VIEW)) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Database HashMap: ')
            jdiscardRef => j_stringBuffer%jm_append_1(j_databaseHashMap%jm_toString_0())
            jdiscardRef => j_stringBuffer%jm_append_1(JR_unescape('\nProperties HashMap: '))
            jdiscardRef => j_stringBuffer%jm_append_1(j_propertiesHashMap%jm_toString_0())
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        jtemp2 => StringUtil_jm_getInstance_0()
        call this%jm_setStoreName_1(jtemp2%f_EMPTY_STRING)
  end function

  recursive function TransformInfoHttpContext_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(TransformInfoHttpContext), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(StringUtil), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttpContext'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue ! super()
        associate (jstatic_N70556 => LogConfigTypes_jstatic_LOGGING())
        jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70556%jm_contains_1(jtemp3%f_VIEW)) then
            call this%f_logUtil%jm_putF_3(('Properties HashMap: ' // j_propertiesHashMap%jm_toString_0()), this, this%f_commonStrings%f_CONSTRUCTOR)
        end if
        end associate
        jtemp4 => StringUtil_jm_getInstance_0()
        call this%jm_setStoreName_1(jtemp4%f_EMPTY_STRING)
  end function

  recursive function TransformInfoHttpContext_jm_getPath_0(this) result(jresult)
    class(TransformInfoHttpContext), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp5
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp6
    class(AbPathData), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1(URLGLOBALS_jm_getMainPath_0())
        jtemp5 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_XSLPATH)
        jtemp6 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp6%f_INSTALLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getStoreName_0())
        jtemp7 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp7%f_SEPARATOR)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function TransformInfoHttpContext_jm_getTemplateFilePath_0(this) result(jresult)
    class(TransformInfoHttpContext), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getTemplateFile_0())
        return
  end function

  recursive function TransformInfoHttpContext_jm_getObjectConfigFilePath_0(this) result(jresult)
    class(TransformInfoHttpContext), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getObjectConfigFile_0())
        return
  end function

  recursive function TransformInfoHttpContext_jm_getDataFilePath_0(this) result(jresult)
    class(TransformInfoHttpContext), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getDataFile_0())
        return
  end function
end module TransformInfoHttpContext_m

