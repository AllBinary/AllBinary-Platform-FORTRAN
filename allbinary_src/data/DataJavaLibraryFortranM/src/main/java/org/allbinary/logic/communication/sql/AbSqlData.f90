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
! package org.allbinary.logic.communication.sql
module AbSqlData_m
  use JR_m
  implicit none

  type, extends(JObject) :: AbSqlData
  end type

  character(len=:), allocatable, save :: AbSqlData_jcell_ANYSINGLECHARACTERMATCH
  logical, save :: AbSqlData_jset_ANYSINGLECHARACTERMATCH = .false.
  character(len=:), allocatable, save :: AbSqlData_jcell_ANYMULTICHARACTERMATCH
  logical, save :: AbSqlData_jset_ANYMULTICHARACTERMATCH = .false.
  integer(4), save :: AbSqlData_jcell_MAXNUM
  logical, save :: AbSqlData_jset_MAXNUM = .false.
  integer(4), save :: AbSqlData_jcell_MINSTRING
  logical, save :: AbSqlData_jset_MINSTRING = .false.
  integer(4), save :: AbSqlData_jcell_MAXSTRING
  logical, save :: AbSqlData_jset_MAXSTRING = .false.
  integer(4), save :: AbSqlData_jcell_MAXBLOB
  logical, save :: AbSqlData_jset_MAXBLOB = .false.

contains

  function AbSqlData_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlData), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlData)
      jresult => object
    end select
  end function

  function AbSqlData_jstatic_ANYSINGLECHARACTERMATCH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AbSqlData_jset_ANYSINGLECHARACTERMATCH) then
      AbSqlData_jset_ANYSINGLECHARACTERMATCH = .true.
      AbSqlData_jcell_ANYSINGLECHARACTERMATCH = '_'
    end if
    jresult = AbSqlData_jcell_ANYSINGLECHARACTERMATCH
  end function

  subroutine AbSqlData_jsetstatic_ANYSINGLECHARACTERMATCH(jvalue)
    character(len=*), intent(in) :: jvalue
    AbSqlData_jset_ANYSINGLECHARACTERMATCH = .true.
    AbSqlData_jcell_ANYSINGLECHARACTERMATCH = jvalue
  end subroutine

  function AbSqlData_jstatic_ANYMULTICHARACTERMATCH() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. AbSqlData_jset_ANYMULTICHARACTERMATCH) then
      AbSqlData_jset_ANYMULTICHARACTERMATCH = .true.
      AbSqlData_jcell_ANYMULTICHARACTERMATCH = '%'
    end if
    jresult = AbSqlData_jcell_ANYMULTICHARACTERMATCH
  end function

  subroutine AbSqlData_jsetstatic_ANYMULTICHARACTERMATCH(jvalue)
    character(len=*), intent(in) :: jvalue
    AbSqlData_jset_ANYMULTICHARACTERMATCH = .true.
    AbSqlData_jcell_ANYMULTICHARACTERMATCH = jvalue
  end subroutine

  function AbSqlData_jstatic_MAXNUM() result(jresult)
    integer(4) :: jresult
    if (.not. AbSqlData_jset_MAXNUM) then
      AbSqlData_jset_MAXNUM = .true.
      AbSqlData_jcell_MAXNUM = 19
    end if
    jresult = AbSqlData_jcell_MAXNUM
  end function

  subroutine AbSqlData_jsetstatic_MAXNUM(jvalue)
    integer(4), value :: jvalue
    AbSqlData_jset_MAXNUM = .true.
    AbSqlData_jcell_MAXNUM = jvalue
  end subroutine

  function AbSqlData_jstatic_MINSTRING() result(jresult)
    integer(4) :: jresult
    if (.not. AbSqlData_jset_MINSTRING) then
      AbSqlData_jset_MINSTRING = .true.
      AbSqlData_jcell_MINSTRING = 1
    end if
    jresult = AbSqlData_jcell_MINSTRING
  end function

  subroutine AbSqlData_jsetstatic_MINSTRING(jvalue)
    integer(4), value :: jvalue
    AbSqlData_jset_MINSTRING = .true.
    AbSqlData_jcell_MINSTRING = jvalue
  end subroutine

  function AbSqlData_jstatic_MAXSTRING() result(jresult)
    integer(4) :: jresult
    if (.not. AbSqlData_jset_MAXSTRING) then
      AbSqlData_jset_MAXSTRING = .true.
      AbSqlData_jcell_MAXSTRING = 255
    end if
    jresult = AbSqlData_jcell_MAXSTRING
  end function

  subroutine AbSqlData_jsetstatic_MAXSTRING(jvalue)
    integer(4), value :: jvalue
    AbSqlData_jset_MAXSTRING = .true.
    AbSqlData_jcell_MAXSTRING = jvalue
  end subroutine

  function AbSqlData_jstatic_MAXBLOB() result(jresult)
    integer(4) :: jresult
    if (.not. AbSqlData_jset_MAXBLOB) then
      AbSqlData_jset_MAXBLOB = .true.
      AbSqlData_jcell_MAXBLOB = 32000
    end if
    jresult = AbSqlData_jcell_MAXBLOB
  end function

  subroutine AbSqlData_jsetstatic_MAXBLOB(jvalue)
    integer(4), value :: jvalue
    AbSqlData_jset_MAXBLOB = .true.
    AbSqlData_jcell_MAXBLOB = jvalue
  end subroutine

  recursive function AbSqlData_jnew_0() result(this)
    class(AbSqlData), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlData'
        continue
  end function
end module AbSqlData_m

