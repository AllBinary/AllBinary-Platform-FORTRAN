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
! package org.allbinary.data.tables
module BasicDataTableInterface_m
  use JR_m
  implicit none

  type, extends(JObject) :: BasicDataTableInterface
  contains
    procedure :: jm_createTable_0 => BasicDataTableInterface_jm_createTable_0
    procedure :: jm_dropTable_0 => BasicDataTableInterface_jm_dropTable_0
  end type


contains

  function BasicDataTableInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicDataTableInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicDataTableInterface)
      jresult => object
    end select
  end function

  function BasicDataTableInterface_jnew_0() result(this)
    class(BasicDataTableInterface), pointer :: this
    allocate(this)
    this%jclass = 'BasicDataTableInterface'
  end function

  recursive function BasicDataTableInterface_jm_createTable_0(this) result(jresult)
    class(BasicDataTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicDataTableInterface.createTable'
  end function

  recursive function BasicDataTableInterface_jm_dropTable_0(this) result(jresult)
    class(BasicDataTableInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicDataTableInterface.dropTable'
  end function
end module BasicDataTableInterface_m

