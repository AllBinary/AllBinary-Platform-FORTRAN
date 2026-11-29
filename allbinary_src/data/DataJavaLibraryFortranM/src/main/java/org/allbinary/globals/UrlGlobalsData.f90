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
! package org.allbinary.globals
module UrlGlobalsData_m
  use JR_m
  implicit none

  type, extends(JObject) :: UrlGlobalsData
  end type

  character(len=:), allocatable, save :: UrlGlobalsData_jcell_NAME
  logical, save :: UrlGlobalsData_jset_NAME = .false.
  character(len=:), allocatable, save :: UrlGlobalsData_jcell_WEBAPPPATH
  logical, save :: UrlGlobalsData_jset_WEBAPPPATH = .false.
  character(len=:), allocatable, save :: UrlGlobalsData_jcell_TESTINGMODE
  logical, save :: UrlGlobalsData_jset_TESTINGMODE = .false.
  character(len=:), allocatable, save :: UrlGlobalsData_jcell_TESTINGHTMLPATH
  logical, save :: UrlGlobalsData_jset_TESTINGHTMLPATH = .false.
  character(len=:), allocatable, save :: UrlGlobalsData_jcell_MAINPATH
  logical, save :: UrlGlobalsData_jset_MAINPATH = .false.

contains

  function UrlGlobalsData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UrlGlobalsData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UrlGlobalsData)
      jresult => object
    end select
  end function

  function UrlGlobalsData_jstatic_NAME() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UrlGlobalsData_jset_NAME) then
      UrlGlobalsData_jset_NAME = .true.
      UrlGlobalsData_jcell_NAME = 'URLGLOBALS_NAME'
    end if
    jresult = UrlGlobalsData_jcell_NAME
  end function

  subroutine UrlGlobalsData_jsetstatic_NAME(jvalue)
    character(len=*), intent(in) :: jvalue
    UrlGlobalsData_jset_NAME = .true.
    UrlGlobalsData_jcell_NAME = jvalue
  end subroutine

  function UrlGlobalsData_jstatic_WEBAPPPATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UrlGlobalsData_jset_WEBAPPPATH) then
      UrlGlobalsData_jset_WEBAPPPATH = .true.
      UrlGlobalsData_jcell_WEBAPPPATH = 'URLGLOBALS_WEBAPPPATH'
    end if
    jresult = UrlGlobalsData_jcell_WEBAPPPATH
  end function

  subroutine UrlGlobalsData_jsetstatic_WEBAPPPATH(jvalue)
    character(len=*), intent(in) :: jvalue
    UrlGlobalsData_jset_WEBAPPPATH = .true.
    UrlGlobalsData_jcell_WEBAPPPATH = jvalue
  end subroutine

  function UrlGlobalsData_jstatic_TESTINGMODE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UrlGlobalsData_jset_TESTINGMODE) then
      UrlGlobalsData_jset_TESTINGMODE = .true.
      UrlGlobalsData_jcell_TESTINGMODE = 'URLGLOBALS_TESTINGMODE'
    end if
    jresult = UrlGlobalsData_jcell_TESTINGMODE
  end function

  subroutine UrlGlobalsData_jsetstatic_TESTINGMODE(jvalue)
    character(len=*), intent(in) :: jvalue
    UrlGlobalsData_jset_TESTINGMODE = .true.
    UrlGlobalsData_jcell_TESTINGMODE = jvalue
  end subroutine

  function UrlGlobalsData_jstatic_TESTINGHTMLPATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UrlGlobalsData_jset_TESTINGHTMLPATH) then
      UrlGlobalsData_jset_TESTINGHTMLPATH = .true.
      UrlGlobalsData_jcell_TESTINGHTMLPATH = 'URLGLOBALS_TESTINGHTMLPATH'
    end if
    jresult = UrlGlobalsData_jcell_TESTINGHTMLPATH
  end function

  subroutine UrlGlobalsData_jsetstatic_TESTINGHTMLPATH(jvalue)
    character(len=*), intent(in) :: jvalue
    UrlGlobalsData_jset_TESTINGHTMLPATH = .true.
    UrlGlobalsData_jcell_TESTINGHTMLPATH = jvalue
  end subroutine

  function UrlGlobalsData_jstatic_MAINPATH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UrlGlobalsData_jset_MAINPATH) then
      UrlGlobalsData_jset_MAINPATH = .true.
      UrlGlobalsData_jcell_MAINPATH = 'URLGLOBALS_MAINPATH'
    end if
    jresult = UrlGlobalsData_jcell_MAINPATH
  end function

  subroutine UrlGlobalsData_jsetstatic_MAINPATH(jvalue)
    character(len=*), intent(in) :: jvalue
    UrlGlobalsData_jset_MAINPATH = .true.
    UrlGlobalsData_jcell_MAINPATH = jvalue
  end subroutine

  recursive function UrlGlobalsData_jnew_0() result(this)
    class(UrlGlobalsData), pointer :: this
    allocate(this)
    this%jclass = 'UrlGlobalsData'
        continue
  end function
end module UrlGlobalsData_m

