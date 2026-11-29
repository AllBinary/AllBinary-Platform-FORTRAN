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
module InventoryDbInitInfo_m
  use JR_m
  use DbInitInfo_m
  implicit none

  type, extends(DbInitInfo) :: InventoryDbInitInfo
  end type

  character(len=:), allocatable, save :: InventoryDbInitInfo_jcell_INITFILE
  logical, save :: InventoryDbInitInfo_jset_INITFILE = .false.

contains

  function InventoryDbInitInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InventoryDbInitInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InventoryDbInitInfo)
      jresult => object
    end select
  end function

  function InventoryDbInitInfo_jstatic_INITFILE() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. InventoryDbInitInfo_jset_INITFILE) then
      InventoryDbInitInfo_jset_INITFILE = .true.
      InventoryDbInitInfo_jcell_INITFILE = 'inventorydbinitdata.dat'
    end if
    jresult = InventoryDbInitInfo_jcell_INITFILE
  end function

  subroutine InventoryDbInitInfo_jsetstatic_INITFILE(jvalue)
    character(len=*), intent(in) :: jvalue
    InventoryDbInitInfo_jset_INITFILE = .true.
    InventoryDbInitInfo_jcell_INITFILE = jvalue
  end subroutine

  recursive function InventoryDbInitInfo_jnew_0() result(this)
    class(InventoryDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'InventoryDbInitInfo'
        continue ! super()
  end function

  recursive function InventoryDbInitInfo_jnew_1(j_read) result(this)
    logical, value :: j_read
    class(InventoryDbInitInfo), pointer :: this
    allocate(this)
    this%jclass = 'InventoryDbInitInfo'
        continue ! super()
  end function
end module InventoryDbInitInfo_m

function InventoryDbInitInfo_jnew_0_jext() result(this)
  use InventoryDbInitInfo_m, only: JObject, InventoryDbInitInfo_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => InventoryDbInitInfo_jnew_0()
end function

function InventoryDbInitInfo_jnew_1_jext(p1) result(this)
  use InventoryDbInitInfo_m, only: JObject, InventoryDbInitInfo_jnew_1
  implicit none
      logical, value :: p1
  class(JObject), pointer :: this
  this => InventoryDbInitInfo_jnew_1(p1)
end function

