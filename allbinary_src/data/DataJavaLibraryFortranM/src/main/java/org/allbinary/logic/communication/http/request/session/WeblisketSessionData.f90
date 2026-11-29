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
! package org.allbinary.logic.communication.http.request.session
module WeblisketSessionData_m
  use JR_m
  implicit none

  type, extends(JObject) :: WeblisketSessionData
  end type

  character(len=:), allocatable, save :: WeblisketSessionData_jcell_INVALIDATESESSION
  logical, save :: WeblisketSessionData_jset_INVALIDATESESSION = .false.
  character(len=:), allocatable, save :: WeblisketSessionData_jcell_ATTEMPTS
  logical, save :: WeblisketSessionData_jset_ATTEMPTS = .false.
  character(len=:), allocatable, save :: WeblisketSessionData_jcell_TIMEOUT
  logical, save :: WeblisketSessionData_jset_TIMEOUT = .false.
  character(len=:), allocatable, save :: WeblisketSessionData_jcell_REMOVABLEUSERNAME
  logical, save :: WeblisketSessionData_jset_REMOVABLEUSERNAME = .false.
  character(len=:), allocatable, save :: WeblisketSessionData_jcell_REMOVABLEPASSWORD
  logical, save :: WeblisketSessionData_jset_REMOVABLEPASSWORD = .false.
  character(len=:), allocatable, save :: WeblisketSessionData_jcell_REMOVABLENEWPASSWORD
  logical, save :: WeblisketSessionData_jset_REMOVABLENEWPASSWORD = .false.
  character(len=:), allocatable, save :: WeblisketSessionData_jcell_REMOVABLEREENTERNEWPASSWORD
  logical, save :: WeblisketSessionData_jset_REMOVABLEREENTERNEWPASSWORD = .false.
  character(len=:), allocatable, save :: WeblisketSessionData_jcell_AUTHENTICATED
  logical, save :: WeblisketSessionData_jset_AUTHENTICATED = .false.

contains

  function WeblisketSessionData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WeblisketSessionData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WeblisketSessionData)
      jresult => object
    end select
  end function

  function WeblisketSessionData_jstatic_INVALIDATESESSION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketSessionData_jset_INVALIDATESESSION) then
      WeblisketSessionData_jset_INVALIDATESESSION = .true.
      WeblisketSessionData_jcell_INVALIDATESESSION = 'SESSION_INVALIDATE_SESSION'
    end if
    jresult = WeblisketSessionData_jcell_INVALIDATESESSION
  end function

  subroutine WeblisketSessionData_jsetstatic_INVALIDATESESSION(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketSessionData_jset_INVALIDATESESSION = .true.
    WeblisketSessionData_jcell_INVALIDATESESSION = jvalue
  end subroutine

  function WeblisketSessionData_jstatic_ATTEMPTS() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketSessionData_jset_ATTEMPTS) then
      WeblisketSessionData_jset_ATTEMPTS = .true.
      WeblisketSessionData_jcell_ATTEMPTS = 'SESSION_ATTEMPTS'
    end if
    jresult = WeblisketSessionData_jcell_ATTEMPTS
  end function

  subroutine WeblisketSessionData_jsetstatic_ATTEMPTS(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketSessionData_jset_ATTEMPTS = .true.
    WeblisketSessionData_jcell_ATTEMPTS = jvalue
  end subroutine

  function WeblisketSessionData_jstatic_TIMEOUT() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketSessionData_jset_TIMEOUT) then
      WeblisketSessionData_jset_TIMEOUT = .true.
      WeblisketSessionData_jcell_TIMEOUT = 'SESSION_TIMEOUT'
    end if
    jresult = WeblisketSessionData_jcell_TIMEOUT
  end function

  subroutine WeblisketSessionData_jsetstatic_TIMEOUT(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketSessionData_jset_TIMEOUT = .true.
    WeblisketSessionData_jcell_TIMEOUT = jvalue
  end subroutine

  function WeblisketSessionData_jstatic_REMOVABLEUSERNAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketSessionData_jset_REMOVABLEUSERNAME) then
      WeblisketSessionData_jset_REMOVABLEUSERNAME = .true.
      WeblisketSessionData_jcell_REMOVABLEUSERNAME = 'SESSION_REMOVABLE_USER_NAME'
    end if
    jresult = WeblisketSessionData_jcell_REMOVABLEUSERNAME
  end function

  subroutine WeblisketSessionData_jsetstatic_REMOVABLEUSERNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketSessionData_jset_REMOVABLEUSERNAME = .true.
    WeblisketSessionData_jcell_REMOVABLEUSERNAME = jvalue
  end subroutine

  function WeblisketSessionData_jstatic_REMOVABLEPASSWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketSessionData_jset_REMOVABLEPASSWORD) then
      WeblisketSessionData_jset_REMOVABLEPASSWORD = .true.
      WeblisketSessionData_jcell_REMOVABLEPASSWORD = 'SESSION_REMOVABLE_PASSWORD'
    end if
    jresult = WeblisketSessionData_jcell_REMOVABLEPASSWORD
  end function

  subroutine WeblisketSessionData_jsetstatic_REMOVABLEPASSWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketSessionData_jset_REMOVABLEPASSWORD = .true.
    WeblisketSessionData_jcell_REMOVABLEPASSWORD = jvalue
  end subroutine

  function WeblisketSessionData_jstatic_REMOVABLENEWPASSWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketSessionData_jset_REMOVABLENEWPASSWORD) then
      WeblisketSessionData_jset_REMOVABLENEWPASSWORD = .true.
      WeblisketSessionData_jcell_REMOVABLENEWPASSWORD = 'SESSION_REMOVABLE_NEW_PASSWORD'
    end if
    jresult = WeblisketSessionData_jcell_REMOVABLENEWPASSWORD
  end function

  subroutine WeblisketSessionData_jsetstatic_REMOVABLENEWPASSWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketSessionData_jset_REMOVABLENEWPASSWORD = .true.
    WeblisketSessionData_jcell_REMOVABLENEWPASSWORD = jvalue
  end subroutine

  function WeblisketSessionData_jstatic_REMOVABLEREENTERNEWPASSWORD() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketSessionData_jset_REMOVABLEREENTERNEWPASSWORD) then
      WeblisketSessionData_jset_REMOVABLEREENTERNEWPASSWORD = .true.
      WeblisketSessionData_jcell_REMOVABLEREENTERNEWPASSWORD = 'SESSION_REMOVABLE_REENTER_NEW_PASSWORD'
    end if
    jresult = WeblisketSessionData_jcell_REMOVABLEREENTERNEWPASSWORD
  end function

  subroutine WeblisketSessionData_jsetstatic_REMOVABLEREENTERNEWPASSWORD(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketSessionData_jset_REMOVABLEREENTERNEWPASSWORD = .true.
    WeblisketSessionData_jcell_REMOVABLEREENTERNEWPASSWORD = jvalue
  end subroutine

  function WeblisketSessionData_jstatic_AUTHENTICATED() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. WeblisketSessionData_jset_AUTHENTICATED) then
      WeblisketSessionData_jset_AUTHENTICATED = .true.
      WeblisketSessionData_jcell_AUTHENTICATED = 'SESSION_AUTHENTICATED'
    end if
    jresult = WeblisketSessionData_jcell_AUTHENTICATED
  end function

  subroutine WeblisketSessionData_jsetstatic_AUTHENTICATED(jvalue)
    character(len=*), intent(in) :: jvalue
    WeblisketSessionData_jset_AUTHENTICATED = .true.
    WeblisketSessionData_jcell_AUTHENTICATED = jvalue
  end subroutine

  recursive function WeblisketSessionData_jnew_0() result(this)
    class(WeblisketSessionData), pointer :: this
    allocate(this)
    this%jclass = 'WeblisketSessionData'
        continue
  end function
end module WeblisketSessionData_m

