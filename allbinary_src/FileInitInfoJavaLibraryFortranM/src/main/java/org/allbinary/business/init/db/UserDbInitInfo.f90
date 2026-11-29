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
module UserDbInitInfo_m
  use JR_m
  use DbInitInfo_m
  implicit none

  type, extends(DbInitInfo) :: UserDbInitInfo
  end type

  character(len=:), allocatable, save :: UserDbInitInfo_jcell_INITFILE
  logical, save :: UserDbInitInfo_jset_INITFILE = .false.

contains

  function UserDbInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UserDbInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UserDbInitInfo)
      jresult => object
    end select
  end function

  function UserDbInitInfo_jstatic_INITFILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. UserDbInitInfo_jset_INITFILE) then
      UserDbInitInfo_jset_INITFILE = .true.
      UserDbInitInfo_jcell_INITFILE = 'userdbinitdata.dat'
    end if
    jresult = UserDbInitInfo_jcell_INITFILE
  end function

  subroutine UserDbInitInfo_jsetstatic_INITFILE(jvalue)
    character(len=*), intent(in) :: jvalue
    UserDbInitInfo_jset_INITFILE = .true.
    UserDbInitInfo_jcell_INITFILE = jvalue
  end subroutine

  recursive function UserDbInitInfo_jnew_0() result(this)
    class(UserDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'UserDbInitInfo'
        continue ! super()
  end function

  recursive function UserDbInitInfo_jnew_1(j_read) result(this)
    logical, value :: j_read
    class(UserDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'UserDbInitInfo'
        continue ! super()
  end function
end module UserDbInitInfo_m

function UserDbInitInfo_jnew_0_jext() result(this)
  use UserDbInitInfo_m, only: JObject, UserDbInitInfo_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => UserDbInitInfo_jnew_0()
end function

function UserDbInitInfo_jnew_1_jext(p1) result(this)
  use UserDbInitInfo_m, only: JObject, UserDbInitInfo_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => UserDbInitInfo_jnew_1(p1)
end function

