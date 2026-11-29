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
module TransformInfoHttpSearch_m
  use JR_m
  use FREEBLISKET_PATH_GLOBALS_m
  use URLGLOBALS_m
  use SearchRequest_m
  use AbPath_m
  use AbPathData_m
  use StringMaker_m
  use StringUtil_m
  use TransformInfoHttp_m
  use StoreFrontInterface_m
  implicit none

  type, extends(TransformInfoHttp) :: TransformInfoHttpSearch
  contains
    procedure :: jm_getPath_0 => TransformInfoHttpSearch_jm_getPath_0
    procedure :: jm_getTemplateFilePath_0 => TransformInfoHttpSearch_jm_getTemplateFilePath_0
    procedure :: jm_getObjectConfigFilePath_0 => TransformInfoHttpSearch_jm_getObjectConfigFilePath_0
    procedure :: jm_getDataFilePath_0 => TransformInfoHttpSearch_jm_getDataFilePath_0
  end type


contains

  function TransformInfoHttpSearch_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TransformInfoHttpSearch), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TransformInfoHttpSearch)
      jresult => object
    end select
  end function

  recursive function TransformInfoHttpSearch_jnew_1(j_searchRequest) result(this)
    class(SearchRequest), target, optional :: j_searchRequest
    class(TransformInfoHttpSearch), pointer :: this
    character(len=:), allocatable :: j_dataFileName
    class(StoreFrontInterface), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    class(StoreFrontInterface), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'TransformInfoHttpSearch'
        continue ! super()
        jtemp1 => j_searchRequest%jm_getStoreFront_0()
        if (.true.) then
            jtemp3 => j_searchRequest%jm_getStoreFront_0()
            call this%jm_setStoreName_1(jtemp3%jm_getName_0())
        else
            jtemp2 => StringUtil_jm_getInstance_0()
            call this%jm_setStoreName_1(jtemp2%f_EMPTY_STRING)
        end if
        j_dataFileName = j_searchRequest%jm_getXslFile_0()
        call this%jm_setTemplateFile_1(j_dataFileName)
  end function

  recursive function TransformInfoHttpSearch_jm_getPath_0(this) result(jresult)
    class(TransformInfoHttpSearch), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(FREEBLISKET_PATH_GLOBALS), pointer :: jtemp4
    class(AbPathData), pointer :: jtemp5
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
        jtemp4 => FREEBLISKET_PATH_GLOBALS_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp4%f_XSLPATH)
        jdiscardRef => j_stringBuffer%jm_append_1(this%jm_getStoreName_0())
        jtemp5 => AbPathData_jm_getInstance_0()
        jdiscardRef => j_stringBuffer%jm_append_1(jtemp5%f_SEPARATOR)
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function

  recursive function TransformInfoHttpSearch_jm_getTemplateFilePath_0(this) result(jresult)
    class(TransformInfoHttpSearch), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getTemplateFile_0())
        return
  end function

  recursive function TransformInfoHttpSearch_jm_getObjectConfigFilePath_0(this) result(jresult)
    class(TransformInfoHttpSearch), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getObjectConfigFile_0())
        return
  end function

  recursive function TransformInfoHttpSearch_jm_getDataFilePath_0(this) result(jresult)
    class(TransformInfoHttpSearch), target :: this
    class(AbPath), pointer :: jresult
        jresult => AbPath_jnew_2(this%jm_getPath_0(), this%jm_getDataFile_0())
        return
  end function
end module TransformInfoHttpSearch_m

