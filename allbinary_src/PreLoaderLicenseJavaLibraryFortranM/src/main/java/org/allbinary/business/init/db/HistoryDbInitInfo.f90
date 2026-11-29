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
module HistoryDbInitInfo_m
  use JR_m
  use DbInitInfo_m
  implicit none

  type, extends(DbInitInfo) :: HistoryDbInitInfo
  end type

  character(len=:), allocatable, save :: HistoryDbInitInfo_jcell_INITFILE
  logical, save :: HistoryDbInitInfo_jset_INITFILE = .false.

contains

  function HistoryDbInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HistoryDbInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HistoryDbInitInfo)
      jresult => object
    end select
  end function

  function HistoryDbInitInfo_jstatic_INITFILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. HistoryDbInitInfo_jset_INITFILE) then
      HistoryDbInitInfo_jset_INITFILE = .true.
      HistoryDbInitInfo_jcell_INITFILE = 'historydbinitdata.dat'
    end if
    jresult = HistoryDbInitInfo_jcell_INITFILE
  end function

  subroutine HistoryDbInitInfo_jsetstatic_INITFILE(jvalue)
    character(len=*), intent(in) :: jvalue
    HistoryDbInitInfo_jset_INITFILE = .true.
    HistoryDbInitInfo_jcell_INITFILE = jvalue
  end subroutine

  recursive function HistoryDbInitInfo_jnew_0() result(this)
    class(HistoryDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'HistoryDbInitInfo'
        continue ! super()
  end function

  recursive function HistoryDbInitInfo_jnew_1(j_read) result(this)
    logical, value :: j_read
    class(HistoryDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'HistoryDbInitInfo'
        continue ! super()
  end function
end module HistoryDbInitInfo_m

function HistoryDbInitInfo_jnew_0_jext() result(this)
  use HistoryDbInitInfo_m, only: JObject, HistoryDbInitInfo_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => HistoryDbInitInfo_jnew_0()
end function

function HistoryDbInitInfo_jnew_1_jext(p1) result(this)
  use HistoryDbInitInfo_m, only: JObject, HistoryDbInitInfo_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => HistoryDbInitInfo_jnew_1(p1)
end function

