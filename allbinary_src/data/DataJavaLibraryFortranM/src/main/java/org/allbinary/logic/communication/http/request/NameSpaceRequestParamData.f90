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
! package org.allbinary.logic.communication.http.request
module NameSpaceRequestParamData_m
  use JR_m
  implicit none

  type, extends(JObject) :: NameSpaceRequestParamData
  end type

  character(len=:), allocatable, save :: NameSpaceRequestParamData_jcell_NAME
  logical, save :: NameSpaceRequestParamData_jset_NAME = .false.
  character(len=:), allocatable, save :: NameSpaceRequestParamData_jcell_VALUE
  logical, save :: NameSpaceRequestParamData_jset_VALUE = .false.
  character(len=:), allocatable, save :: NameSpaceRequestParamData_jcell_PROPERTIES
  logical, save :: NameSpaceRequestParamData_jset_PROPERTIES = .false.
  character(len=:), allocatable, save :: NameSpaceRequestParamData_jcell_SEP
  logical, save :: NameSpaceRequestParamData_jset_SEP = .false.
  character(len=:), allocatable, save :: NameSpaceRequestParamData_jcell_PROPERTIESSEPARATOR
  logical, save :: NameSpaceRequestParamData_jset_PROPERTIESSEPARATOR = .false.
  character(len=:), allocatable, save :: NameSpaceRequestParamData_jcell_DOCUMENT
  logical, save :: NameSpaceRequestParamData_jset_DOCUMENT = .false.

contains

  function NameSpaceRequestParamData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(NameSpaceRequestParamData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (NameSpaceRequestParamData)
      jresult => object
    end select
  end function

  function NameSpaceRequestParamData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NameSpaceRequestParamData_jset_NAME) then
      NameSpaceRequestParamData_jset_NAME = .true.
      NameSpaceRequestParamData_jcell_NAME = 'NAMESPACE_REQUESTDATA_NAME'
    end if
    jresult = NameSpaceRequestParamData_jcell_NAME
  end function

  subroutine NameSpaceRequestParamData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    NameSpaceRequestParamData_jset_NAME = .true.
    NameSpaceRequestParamData_jcell_NAME = jvalue
  end subroutine

  function NameSpaceRequestParamData_jstatic_VALUE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NameSpaceRequestParamData_jset_VALUE) then
      NameSpaceRequestParamData_jset_VALUE = .true.
      NameSpaceRequestParamData_jcell_VALUE = 'INPUT_VALUE'
    end if
    jresult = NameSpaceRequestParamData_jcell_VALUE
  end function

  subroutine NameSpaceRequestParamData_jsetstatic_VALUE(jvalue)
    character(len=*), intent(in) :: jvalue
    NameSpaceRequestParamData_jset_VALUE = .true.
    NameSpaceRequestParamData_jcell_VALUE = jvalue
  end subroutine

  function NameSpaceRequestParamData_jstatic_PROPERTIES() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NameSpaceRequestParamData_jset_PROPERTIES) then
      NameSpaceRequestParamData_jset_PROPERTIES = .true.
      NameSpaceRequestParamData_jcell_PROPERTIES = '_PROPERTIES_'
    end if
    jresult = NameSpaceRequestParamData_jcell_PROPERTIES
  end function

  subroutine NameSpaceRequestParamData_jsetstatic_PROPERTIES(jvalue)
    character(len=*), intent(in) :: jvalue
    NameSpaceRequestParamData_jset_PROPERTIES = .true.
    NameSpaceRequestParamData_jcell_PROPERTIES = jvalue
  end subroutine

  function NameSpaceRequestParamData_jstatic_SEP() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NameSpaceRequestParamData_jset_SEP) then
      NameSpaceRequestParamData_jset_SEP = .true.
      NameSpaceRequestParamData_jcell_SEP = '_DOT_'
    end if
    jresult = NameSpaceRequestParamData_jcell_SEP
  end function

  subroutine NameSpaceRequestParamData_jsetstatic_SEP(jvalue)
    character(len=*), intent(in) :: jvalue
    NameSpaceRequestParamData_jset_SEP = .true.
    NameSpaceRequestParamData_jcell_SEP = jvalue
  end subroutine

  function NameSpaceRequestParamData_jstatic_PROPERTIESSEPARATOR() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NameSpaceRequestParamData_jset_PROPERTIESSEPARATOR) then
      NameSpaceRequestParamData_jset_PROPERTIESSEPARATOR = .true.
      NameSpaceRequestParamData_jcell_PROPERTIESSEPARATOR = '_PROPDOT_'
    end if
    jresult = NameSpaceRequestParamData_jcell_PROPERTIESSEPARATOR
  end function

  subroutine NameSpaceRequestParamData_jsetstatic_PROPERTIESSEPARATOR(jvalue)
    character(len=*), intent(in) :: jvalue
    NameSpaceRequestParamData_jset_PROPERTIESSEPARATOR = .true.
    NameSpaceRequestParamData_jcell_PROPERTIESSEPARATOR = jvalue
  end subroutine

  function NameSpaceRequestParamData_jstatic_DOCUMENT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. NameSpaceRequestParamData_jset_DOCUMENT) then
      NameSpaceRequestParamData_jset_DOCUMENT = .true.
      NameSpaceRequestParamData_jcell_DOCUMENT = 'NAMESPACE_REQUESTDATA_DOCUMENT'
    end if
    jresult = NameSpaceRequestParamData_jcell_DOCUMENT
  end function

  subroutine NameSpaceRequestParamData_jsetstatic_DOCUMENT(jvalue)
    character(len=*), intent(in) :: jvalue
    NameSpaceRequestParamData_jset_DOCUMENT = .true.
    NameSpaceRequestParamData_jcell_DOCUMENT = jvalue
  end subroutine

  recursive function NameSpaceRequestParamData_jnew_0() result(this)
    class(NameSpaceRequestParamData), pointer :: this
    allocate(this)
    this%jclass = 'NameSpaceRequestParamData'
        continue
  end function
end module NameSpaceRequestParamData_m

