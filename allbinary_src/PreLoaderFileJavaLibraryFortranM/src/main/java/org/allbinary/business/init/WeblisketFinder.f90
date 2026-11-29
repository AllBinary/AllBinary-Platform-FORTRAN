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
module WeblisketFinder_m
  use JR_m
  use LogUtil_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AbFile_m
  use SubDirectory_m
  use StringUtil_m
  use CommonStrings_m
  use BasicArrayList_m
  use System_m
  implicit none

  type, extends(JObject) :: WeblisketFinder
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
    class(SubDirectory), pointer :: f_subDirectory => null()
  contains
    procedure :: jm_findAll_1 => WeblisketFinder_jm_findAll_1
    procedure :: jm_getInstallationPath_1 => WeblisketFinder_jm_getInstallationPath_1
  end type

  class(WeblisketFinder), pointer, save :: WeblisketFinder_jcell_instance => null()
  logical, save :: WeblisketFinder_jset_instance = .false.
  character(len=:), allocatable, save :: WeblisketFinder_jcell_KEY
  logical, save :: WeblisketFinder_jset_KEY = .false.

contains

  function WeblisketFinder_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WeblisketFinder), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WeblisketFinder)
      jresult => object
    end select
  end function

  function WeblisketFinder_jstatic_instance() result(jresult)
    class(WeblisketFinder), pointer :: jresult
    if (.not. WeblisketFinder_jset_instance) then
      WeblisketFinder_jset_instance = .true.
      WeblisketFinder_jcell_instance => WeblisketFinder_jnew_0()
    end if
    jresult => WeblisketFinder_jcell_instance
  end function

  subroutine WeblisketFinder_jsetstatic_instance(jvalue)
    class(WeblisketFinder), target, optional :: jvalue
    WeblisketFinder_jset_instance = .true.
    if (present(jvalue)) then
      WeblisketFinder_jcell_instance => jvalue
    else
      WeblisketFinder_jcell_instance => null()
    end if
  end subroutine

  function WeblisketFinder_jstatic_KEY() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketFinder_jset_KEY) then
      WeblisketFinder_jset_KEY = .true.
      WeblisketFinder_jcell_KEY = 'installerdata.dat'
    end if
    jresult = WeblisketFinder_jcell_KEY
  end function

  subroutine WeblisketFinder_jsetstatic_KEY(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketFinder_jset_KEY = .true.
    WeblisketFinder_jcell_KEY = jvalue
  end subroutine

  recursive function WeblisketFinder_jnew_0() result(this)
    class(WeblisketFinder), pointer :: this
    allocate(this)
    this%jclass = 'WeblisketFinder'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
    this%f_subDirectory => SubDirectory_jm_getInstance_0()
        continue
  end function

  recursive function WeblisketFinder_jm_getInstance_0() result(jresult)
    class(WeblisketFinder), pointer :: jresult
        jresult => WeblisketFinder_jstatic_instance()
        return
  end function

  recursive function WeblisketFinder_jm_findAll_1(this, j_path) result(jresult)
    class(WeblisketFinder), target :: this
    character(len=*), intent(in) :: j_path
    class(BasicArrayList), pointer :: jresult
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'findAll')
            jresult => this%f_subDirectory%jm_search_2(WeblisketFinder_jstatic_KEY(), AbFile_jm_createAbFile_1(j_path))
            return
  end function

  recursive function WeblisketFinder_jm_getInstallationPath_1(this, j_file) result(jresult)
    class(WeblisketFinder), target :: this
    class(AbFile), target, optional :: j_file
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_filePath
    integer(4) :: j_end
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_filePath = j_file%jm_getPath_0()
            j_end = JR_indexOf(j_filePath, WeblisketFinder_jstatic_KEY())
            if ((j_end < 0)) then
                jresult = null()
                return
            end if
            jresult = JR_substring(j_filePath, 0, j_end)
            return
  end function

  recursive subroutine WeblisketFinder_jm_main_1(j_args)
    type(JString) :: j_args(:)
    class(StringUtil), pointer :: j_stringUtil
    class(BasicArrayList), pointer :: j_vector
    class(WeblisketFinder), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringUtil => StringUtil_jm_getInstance_0()
        jtemp3 => WeblisketFinder_jm_getInstance_0()
        j_vector => jtemp3%jm_findAll_1(j_stringUtil%f_EMPTY_STRING)
        call JR_println(JR_intString(j_vector%jm_size_0()))
  end subroutine
end module WeblisketFinder_m

