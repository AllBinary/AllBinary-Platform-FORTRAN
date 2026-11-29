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
module TableMappingInterface_m
  use JR_m
  use HashMap_m
  use BasicArrayList_m
  implicit none

  type, extends(JObject) :: TableMappingInterface
  contains
    procedure :: jm_getKey_0 => TableMappingInterface_jm_getKey_0
    procedure :: jm_toVector_0 => TableMappingInterface_jm_toVector_0
    procedure :: jm_toHashMap_0 => TableMappingInterface_jm_toHashMap_0
  end type


contains

  function TableMappingInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TableMappingInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TableMappingInterface)
      jresult => object
    end select
  end function

  function TableMappingInterface_jnew_0() result(this)
    class(TableMappingInterface), pointer :: this
    allocate(this)
    this%jclass = 'TableMappingInterface'
  end function

  recursive function TableMappingInterface_jm_getKey_0(this) result(jresult)
    class(TableMappingInterface), target :: this
    class(JObject), pointer :: jresult
    error stop 'AbstractMethodError: TableMappingInterface.getKey'
  end function

  recursive function TableMappingInterface_jm_toVector_0(this) result(jresult)
    class(TableMappingInterface), target :: this
    class(BasicArrayList), pointer :: jresult
    error stop 'AbstractMethodError: TableMappingInterface.toVector'
  end function

  recursive function TableMappingInterface_jm_toHashMap_0(this) result(jresult)
    class(TableMappingInterface), target :: this
    class(HashMap), pointer :: jresult
    error stop 'AbstractMethodError: TableMappingInterface.toHashMap'
  end function
end module TableMappingInterface_m

