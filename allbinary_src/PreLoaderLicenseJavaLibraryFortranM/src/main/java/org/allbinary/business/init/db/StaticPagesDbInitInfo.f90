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
module StaticPagesDbInitInfo_m
  use JR_m
  use DbInitInfo_m
  implicit none

  type, extends(DbInitInfo) :: StaticPagesDbInitInfo
  end type

  character(len=:), allocatable, save :: StaticPagesDbInitInfo_jcell_INITFILE
  logical, save :: StaticPagesDbInitInfo_jset_INITFILE = .false.

contains

  function StaticPagesDbInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPagesDbInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPagesDbInitInfo)
      jresult => object
    end select
  end function

  function StaticPagesDbInitInfo_jstatic_INITFILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. StaticPagesDbInitInfo_jset_INITFILE) then
      StaticPagesDbInitInfo_jset_INITFILE = .true.
      StaticPagesDbInitInfo_jcell_INITFILE = 'staticpagesbinitdata.dat'
    end if
    jresult = StaticPagesDbInitInfo_jcell_INITFILE
  end function

  subroutine StaticPagesDbInitInfo_jsetstatic_INITFILE(jvalue)
    character(len=*), intent(in) :: jvalue
    StaticPagesDbInitInfo_jset_INITFILE = .true.
    StaticPagesDbInitInfo_jcell_INITFILE = jvalue
  end subroutine

  recursive function StaticPagesDbInitInfo_jnew_0() result(this)
    class(StaticPagesDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'StaticPagesDbInitInfo'
        continue ! super()
  end function

  recursive function StaticPagesDbInitInfo_jnew_1(j_read) result(this)
    logical, value :: j_read
    class(StaticPagesDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'StaticPagesDbInitInfo'
        continue ! super()
  end function
end module StaticPagesDbInitInfo_m

function StaticPagesDbInitInfo_jnew_0_jext() result(this)
  use StaticPagesDbInitInfo_m, only: JObject, StaticPagesDbInitInfo_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => StaticPagesDbInitInfo_jnew_0()
end function

function StaticPagesDbInitInfo_jnew_1_jext(p1) result(this)
  use StaticPagesDbInitInfo_m, only: JObject, StaticPagesDbInitInfo_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => StaticPagesDbInitInfo_jnew_1(p1)
end function

