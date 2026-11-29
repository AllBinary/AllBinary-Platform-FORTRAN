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
module RequestData_m
  use JR_m
  implicit none

  type, extends(JObject) :: RequestData
  end type

  character(len=:), allocatable, save :: RequestData_jcell_REQUEST
  logical, save :: RequestData_jset_REQUEST = .false.
  character(len=:), allocatable, save :: RequestData_jcell_PARAMETER
  logical, save :: RequestData_jset_PARAMETER = .false.
  character(len=:), allocatable, save :: RequestData_jcell_VIEWS
  logical, save :: RequestData_jset_VIEWS = .false.
  character(len=:), allocatable, save :: RequestData_jcell_VISITORS
  logical, save :: RequestData_jset_VISITORS = .false.

contains

  function RequestData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RequestData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RequestData)
      jresult => object
    end select
  end function

  function RequestData_jstatic_REQUEST() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. RequestData_jset_REQUEST) then
      RequestData_jset_REQUEST = .true.
      RequestData_jcell_REQUEST = 'REQUESTDATA_REQUEST'
    end if
    jresult = RequestData_jcell_REQUEST
  end function

  subroutine RequestData_jsetstatic_REQUEST(jvalue)
    character(len=*), intent(in) :: jvalue
    RequestData_jset_REQUEST = .true.
    RequestData_jcell_REQUEST = jvalue
  end subroutine

  function RequestData_jstatic_PARAMETER() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. RequestData_jset_PARAMETER) then
      RequestData_jset_PARAMETER = .true.
      RequestData_jcell_PARAMETER = 'REQUESTDATA_PARAMETER'
    end if
    jresult = RequestData_jcell_PARAMETER
  end function

  subroutine RequestData_jsetstatic_PARAMETER(jvalue)
    character(len=*), intent(in) :: jvalue
    RequestData_jset_PARAMETER = .true.
    RequestData_jcell_PARAMETER = jvalue
  end subroutine

  function RequestData_jstatic_VIEWS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. RequestData_jset_VIEWS) then
      RequestData_jset_VIEWS = .true.
      RequestData_jcell_VIEWS = 'REQUESTDATA_VIEWS'
    end if
    jresult = RequestData_jcell_VIEWS
  end function

  subroutine RequestData_jsetstatic_VIEWS(jvalue)
    character(len=*), intent(in) :: jvalue
    RequestData_jset_VIEWS = .true.
    RequestData_jcell_VIEWS = jvalue
  end subroutine

  function RequestData_jstatic_VISITORS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. RequestData_jset_VISITORS) then
      RequestData_jset_VISITORS = .true.
      RequestData_jcell_VISITORS = 'REQUESTDATA_VISITORS'
    end if
    jresult = RequestData_jcell_VISITORS
  end function

  subroutine RequestData_jsetstatic_VISITORS(jvalue)
    character(len=*), intent(in) :: jvalue
    RequestData_jset_VISITORS = .true.
    RequestData_jcell_VISITORS = jvalue
  end subroutine

  recursive function RequestData_jnew_0() result(this)
    class(RequestData), pointer :: this
    allocate(this)
    this%jclass = 'RequestData'
        continue
  end function
end module RequestData_m

