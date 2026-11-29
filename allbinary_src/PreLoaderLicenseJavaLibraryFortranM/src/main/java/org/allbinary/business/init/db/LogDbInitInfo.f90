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
! package org.allbinary.business.init.db
module LogDbInitInfo_m
  use JR_m
  use DbInitInfo_m
  implicit none

  type, extends(DbInitInfo) :: LogDbInitInfo
  end type

  character(len=:), allocatable, save :: LogDbInitInfo_jcell_INITFILE
  logical, save :: LogDbInitInfo_jset_INITFILE = .false.

contains

  function LogDbInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogDbInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogDbInitInfo)
      jresult => object
    end select
  end function

  function LogDbInitInfo_jstatic_INITFILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LogDbInitInfo_jset_INITFILE) then
      LogDbInitInfo_jset_INITFILE = .true.
      LogDbInitInfo_jcell_INITFILE = 'logdbinitdata.dat'
    end if
    jresult = LogDbInitInfo_jcell_INITFILE
  end function

  subroutine LogDbInitInfo_jsetstatic_INITFILE(jvalue)
    character(len=*), intent(in) :: jvalue
    LogDbInitInfo_jset_INITFILE = .true.
    LogDbInitInfo_jcell_INITFILE = jvalue
  end subroutine

  recursive function LogDbInitInfo_jnew_0() result(this)
    class(LogDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'LogDbInitInfo'
        continue ! super()
  end function

  recursive function LogDbInitInfo_jnew_1(j_read) result(this)
    logical, value :: j_read
    class(LogDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'LogDbInitInfo'
        continue ! super()
  end function
end module LogDbInitInfo_m

function LogDbInitInfo_jnew_0_jext() result(this)
  use LogDbInitInfo_m, only: JObject, LogDbInitInfo_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => LogDbInitInfo_jnew_0()
end function

function LogDbInitInfo_jnew_1_jext(p1) result(this)
  use LogDbInitInfo_m, only: JObject, LogDbInitInfo_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => LogDbInitInfo_jnew_1(p1)
end function

