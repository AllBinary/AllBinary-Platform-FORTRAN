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
! package org.allbinary.business.init
module InitInfo_m
  use JR_m
  use HashMap_m
  use StdUtil_m
  use PreLogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbPath_m
  use BooleanUtil_m
  use StringUtil_m
  use InitInfoEntity_m
  use InitException_m
  implicit none

  type, extends(JObject) :: InitInfo
    character(len=:), allocatable :: f_TESTING_u7
    character(len=:), allocatable :: f_MAINPATH_u8
    character(len=:), allocatable :: f_TESTHTMLPATH_u12
    character(len=:), allocatable :: f_testing_u0
    class(AbPath), pointer :: f_mainPath_u1 => null()
    class(AbPath), pointer :: f_testHtmlPath_u2 => null()
    logical :: f_hasRead = .false.
  contains
    procedure :: jm_set_0 => InitInfo_jm_set_0
    procedure :: jm_set_1 => InitInfo_jm_set_1
    procedure :: jm_get_0 => InitInfo_jm_get_0
    procedure :: jm_setHasRead_1 => InitInfo_jm_setHasRead_1
    procedure :: jm_updateIfNeeded_0 => InitInfo_jm_updateIfNeeded_0
    procedure :: jm_isTesting_0 => InitInfo_jm_isTesting_0
    procedure :: jm_getTesting_0 => InitInfo_jm_getTesting_0
    procedure :: jm_getTestHtmlPath_0 => InitInfo_jm_getTestHtmlPath_0
    procedure :: jm_getMainPath_0 => InitInfo_jm_getMainPath_0
    procedure :: jm_setTesting_1 => InitInfo_jm_setTesting_1
    procedure :: jm_setTestHtmlPath_1 => InitInfo_jm_setTestHtmlPath_1
    procedure :: jm_setMainPath_1 => InitInfo_jm_setMainPath_1
    procedure :: jm_isMainPathValid_1 => InitInfo_jm_isMainPathValid_1
    procedure :: jm_isTestHtmlPathValid_1 => InitInfo_jm_isTestHtmlPathValid_1
    procedure :: jm_isTestingValid_1 => InitInfo_jm_isTestingValid_1
    procedure :: jm_toHashMap_0 => InitInfo_jm_toHashMap_0
  end type

  class(InitInfo), pointer, save :: InitInfo_jcell_instance => null()
  logical, save :: InitInfo_jset_instance = .false.

contains

  function InitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitInfo)
      jresult => object
    end select
  end function

  function InitInfo_jstatic_instance() result(jresult)
    class(InitInfo), pointer :: jresult
    if (.not. InitInfo_jset_instance) then
      InitInfo_jset_instance = .true.
      InitInfo_jcell_instance => InitInfo_jnew_0()
    end if
    jresult => InitInfo_jcell_instance
  end function

  subroutine InitInfo_jsetstatic_instance(jvalue)
    class(InitInfo), target, optional :: jvalue
    InitInfo_jset_instance = .true.
    if (present(jvalue)) then
      InitInfo_jcell_instance => jvalue
    else
      InitInfo_jcell_instance => null()
    end if
  end subroutine

  recursive function InitInfo_jnew_0() result(this)
    class(InitInfo), pointer :: this
    allocate(this)
    this%jclass = 'InitInfo'
    this%f_TESTING_u7 = ''
    this%f_MAINPATH_u8 = ''
    this%f_TESTHTMLPATH_u12 = ''
    this%f_testing_u0 = ''
    this%f_TESTING_u7 = 'TESTING'
    this%f_MAINPATH_u8 = 'MAINPATH'
    this%f_TESTHTMLPATH_u12 = 'TESTHTMLPATH'
    this%f_testing_u0 = null()
    this%f_mainPath_u1 => null()
    this%f_testHtmlPath_u2 => null()
    this%f_hasRead = .false.
        continue
  end function

  recursive function InitInfo_jm_getInstance_0() result(jresult)
    class(InitInfo), pointer :: jresult
        jresult => InitInfo_jstatic_instance()
        return
  end function

  recursive subroutine InitInfo_jm_set_0(this)
    class(InitInfo), target :: this
    class(InitInfoEntity), pointer :: j_initInfoEntity
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_initInfoEntity => InitInfoEntity_jnew_0()
            associate (jstatic_N71918 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71918%jm_contains_1(jtemp1%f_PRELOADER)) then
                call PreLogUtil_jm_put_3('created entity', 'InitInfo', 'set()')
            end if
            end associate
            if ((.not. j_initInfoEntity%jm_is_0())) then
                associate (jstatic_N72168 => LogConfigTypes_jstatic_LOGGING())
                jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72168%jm_contains_1(jtemp3%f_PRELOADER)) then
                    call PreLogUtil_jm_put_3('adding', 'InitInfo', 'set()')
                end if
                end associate
                call j_initInfoEntity%jm_add_0()
            else
                associate (jstatic_N72044 => LogConfigTypes_jstatic_LOGGING())
                jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
                if (jstatic_N72044%jm_contains_1(jtemp2%f_PRELOADER)) then
                    call PreLogUtil_jm_put_3('update', 'InitInfo', 'set()')
                end if
                end associate
                call j_initInfoEntity%jm_update_0()
            end if
            this%f_hasRead = .false.
  end subroutine

  recursive subroutine InitInfo_jm_set_1(this, j_hashMap)
    class(InitInfo), target :: this
    class(HashMap), target, optional :: j_hashMap
    class(StringUtil), pointer :: jtemp5
    class(StringUtil), pointer :: jtemp6
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            this%f_testing_u0 = JR_toString(j_hashMap%jm_get_1(this%f_TESTING_u7))
            jtemp5 => StringUtil_jm_getInstance_0()
            this%f_mainPath_u1 => AbPath_jnew_2(JR_toString(j_hashMap%jm_get_1(this%f_MAINPATH_u8)), jtemp5%f_EMPTY_STRING)
            jtemp6 => StringUtil_jm_getInstance_0()
            this%f_testHtmlPath_u2 => AbPath_jnew_2(JR_toString(j_hashMap%jm_get_1(this%f_TESTHTMLPATH_u12)), jtemp6%f_EMPTY_STRING)
  end subroutine

  recursive subroutine InitInfo_jm_get_0(this)
    class(InitInfo), target :: this
    class(InitInfoEntity), pointer :: j_initInfoEntity
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            this%f_testing_u0 = null()
            this%f_mainPath_u1 => null()
            this%f_testHtmlPath_u2 => null()
            j_initInfoEntity => InitInfoEntity_jnew_0()
            jdiscardBoolean = j_initInfoEntity%jm_get_0()
  end subroutine

  recursive subroutine InitInfo_jm_setHasRead_1(this, j_value)
    class(InitInfo), target :: this
    logical, value :: j_value
        this%f_hasRead = j_value
  end subroutine

  recursive subroutine InitInfo_jm_updateIfNeeded_0(this)
    class(InitInfo), target :: this
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if ((.not. this%f_hasRead)) then
                this%f_hasRead = .true.
                call this%jm_get_0()
            end if
  end subroutine

  recursive function InitInfo_jm_isTesting_0(this) result(jresult)
    class(InitInfo), target :: this
    logical :: jresult
    class(BooleanUtil), pointer :: jtemp10
    class(LogConfigTypeFactory), pointer :: jtemp11
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%jm_updateIfNeeded_0()
            jtemp10 => BooleanUtil_jm_getInstance_0()
            jresult = jtemp10%jm_getFromString_1(this%f_testing_u0)
            return
  end function

  recursive function InitInfo_jm_getTesting_0(this) result(jresult)
    class(InitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        jresult = this%f_testing_u0
        return
  end function

  recursive function InitInfo_jm_getTestHtmlPath_0(this) result(jresult)
    class(InitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        if (associated(this%f_testHtmlPath_u2)) then
            jresult = this%f_testHtmlPath_u2%jm_toString_0()
            return
        else
            jresult = null()
            return
        end if
  end function

  recursive function InitInfo_jm_getMainPath_0(this) result(jresult)
    class(InitInfo), target :: this
    character(len=:), allocatable :: jresult
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_updateIfNeeded_0()
        if (associated(this%f_mainPath_u1)) then
            jresult = this%f_mainPath_u1%jm_toString_0()
            return
        else
            jresult = null()
            return
        end if
  end function

  recursive subroutine InitInfo_jm_setTesting_1(this, j_value)
    class(InitInfo), target :: this
    character(len=*), intent(in) :: j_value
        this%f_testing_u0 = j_value
  end subroutine

  recursive subroutine InitInfo_jm_setTestHtmlPath_1(this, j_value)
    class(InitInfo), target :: this
    class(AbPath), target, optional :: j_value
        this%f_testHtmlPath_u2 => j_value
  end subroutine

  recursive subroutine InitInfo_jm_setMainPath_1(this, j_value)
    class(InitInfo), target :: this
    class(AbPath), target, optional :: j_value
        this%f_mainPath_u1 => j_value
  end subroutine

  recursive function InitInfo_jm_isMainPathValid_1(this, j_abPath) result(jresult)
    class(InitInfo), target :: this
    class(AbPath), target, optional :: j_abPath
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function InitInfo_jm_isTestHtmlPathValid_1(this, j_abPath) result(jresult)
    class(InitInfo), target :: this
    class(AbPath), target, optional :: j_abPath
    logical :: jresult
        jresult = .true.
        return
  end function

  recursive function InitInfo_jm_isTestingValid_1(this, j_testing) result(jresult)
    class(InitInfo), target :: this
    character(len=*), intent(in) :: j_testing
    logical :: jresult
    class(BooleanUtil), pointer :: jtemp12
        jtemp12 => BooleanUtil_jm_getInstance_0()
        jresult = jtemp12%jm_isStringBoolean_1(j_testing)
        return
  end function

  recursive function InitInfo_jm_toHashMap_0(this) result(jresult)
    class(InitInfo), target :: this
    class(HashMap), pointer :: jresult
    class(HashMap), pointer :: j_hashMap
    class(StdUtil), pointer :: jtemp13
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp13 => StdUtil_jm_getInstance_0()
        j_hashMap => jtemp13%jm_createHashMap_0()
        jdiscardRef => j_hashMap%jm_put_2(this%f_TESTING_u7, this%jm_getTesting_0())
        jdiscardRef => j_hashMap%jm_put_2(this%f_MAINPATH_u8, this%jm_getMainPath_0())
        jdiscardRef => j_hashMap%jm_put_2(this%f_TESTHTMLPATH_u12, this%jm_getTestHtmlPath_0())
        jresult => j_hashMap
        return
  end function
end module InitInfo_m

