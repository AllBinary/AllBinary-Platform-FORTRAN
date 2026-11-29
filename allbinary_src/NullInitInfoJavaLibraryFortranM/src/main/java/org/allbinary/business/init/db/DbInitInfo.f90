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
module DbInitInfo_m
  use JR_m
  use PreLogUtil_m
  use DbConnectionInfo_m
  implicit none

  type, extends(DbConnectionInfo) :: DbInitInfo
  contains
    procedure :: jm_getUrl_0 => DbInitInfo_jm_getUrl_0
    procedure :: jm_write_0 => DbInitInfo_jm_write_0
    procedure :: jm_load_0 => DbInitInfo_jm_load_0
    procedure :: jm_setHasRead_1 => DbInitInfo_jm_setHasRead_1
  end type


contains

  function DbInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DbInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DbInitInfo)
      jresult => object
    end select
  end function

  recursive function DbInitInfo_jnew_2(j_initFileName, j_read) result(this)
    character(len=*), intent(in) :: j_initFileName
    logical, value :: j_read
    class(DbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'DbInitInfo'
        continue ! super()
  end function

  recursive function DbInitInfo_jm_getUrl_0(this) result(jresult)
    class(DbInitInfo), target :: this
    character(len=:), allocatable :: jresult
    character(len=:), allocatable :: j_url
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_url = this%DbConnectionInfo%jm_getUrl_0()
        call PreLogUtil_jm_put_3(('Url: ' // j_url), this, 'getUrl')
        jresult = j_url
        return
  end function

  recursive subroutine DbInitInfo_jm_write_0(this)
    class(DbInitInfo), target :: this
    continue
  end subroutine

  recursive subroutine DbInitInfo_jm_load_0(this)
    class(DbInitInfo), target :: this
    continue
  end subroutine

  recursive subroutine DbInitInfo_jm_setHasRead_1(this, j_value)
    class(DbInitInfo), target :: this
    logical, value :: j_value
    continue
  end subroutine
end module DbInitInfo_m

function DbInitInfo_jnew_2_jext(p1, p2) result(this)
  use DbInitInfo_m, only: JObject, DbInitInfo_jnew_2
  implicit none
      character(len=*), intent(in) :: p1
      logical, value :: p2
  class(JObject), pointer :: this
  this => DbInitInfo_jnew_2(p1, p2)
end function

