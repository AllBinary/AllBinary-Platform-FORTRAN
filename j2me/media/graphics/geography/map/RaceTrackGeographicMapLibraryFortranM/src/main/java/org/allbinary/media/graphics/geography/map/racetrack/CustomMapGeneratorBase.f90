! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
! package org.allbinary.media.graphics.geography.map.racetrack
module CustomMapGeneratorBase_m
  use JR_m
  use NullUtil_m
  implicit none

  type, extends(JObject) :: CustomMapGeneratorBase
  contains
    procedure :: jm_copyMapIntoCustomMap_0 => CustomMapGeneratorBase_jm_copyMapIntoCustomMap_0
    procedure :: jm_getCustomMapArray_0 => CustomMapGeneratorBase_jm_getCustomMapArray_0
    procedure :: jm_getCustomType_3 => CustomMapGeneratorBase_jm_getCustomType_3
  end type


contains

  function CustomMapGeneratorBase_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomMapGeneratorBase), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomMapGeneratorBase)
      jresult => object
    end select
  end function

  function CustomMapGeneratorBase_jnew_0() result(this)
    class(CustomMapGeneratorBase), pointer :: this
    allocate(this)
    this%jclass = 'CustomMapGeneratorBase'
  end function

  recursive subroutine CustomMapGeneratorBase_jm_copyMapIntoCustomMap_0(this)
    class(CustomMapGeneratorBase), target :: this
    continue
  end subroutine

  recursive function CustomMapGeneratorBase_jm_getCustomMapArray_0(this) result(jresult)
    class(CustomMapGeneratorBase), target :: this
    integer(4), allocatable :: jresult(:,:)
    class(NullUtil), pointer :: jtemp1
        jtemp1 => NullUtil_jm_getInstance_0()
        jresult = jtemp1%f_NULL_INT_ARRAY_ARRAY
        return
  end function

  recursive function CustomMapGeneratorBase_jm_getCustomType_3(this, j_column, j_row, j_currentType) result(jresult)
    class(CustomMapGeneratorBase), target :: this
    integer(4), value :: j_column
    integer(4), value :: j_row
    integer(4), value :: j_currentType
    integer(4) :: jresult
        jresult = (-1)
        return
  end function
end module CustomMapGeneratorBase_m

