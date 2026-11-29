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
! package org.allbinary.media.graphics.geography.map
module MultiGeographicMapBehavior_m
  use JR_m
  use GeographicMapCellType_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  implicit none

  type, extends(JObject) :: MultiGeographicMapBehavior
  contains
    procedure :: jm_getCellTypeAt_3 => MultiGeographicMapBehavior_jm_getCellTypeAt_3
  end type


contains

  function MultiGeographicMapBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(MultiGeographicMapBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (MultiGeographicMapBehavior)
      jresult => object
    end select
  end function

  function MultiGeographicMapBehavior_jnew_0() result(this)
    class(MultiGeographicMapBehavior), pointer :: this
    allocate(this)
    this%jclass = 'MultiGeographicMapBehavior'
  end function

  recursive function MultiGeographicMapBehavior_jm_getCellTypeAt_3(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition) result(jresult)
    class(MultiGeographicMapBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    type(JRef), allocatable :: jresult(:)
    integer(4) :: j_size
    class(GeographicMapCellType), pointer :: j_cellType
    integer(4) :: j_index
    integer(4) :: jtemp1
        j_size = size(j_geographicMapInterfaceArray, 1)
        j_cellType => GeographicMapCellType_jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE()
        j_index = j_size
        do
            j_index = j_index - 1
        jtemp1 = j_index
            if (.not. ((jtemp1 >= 0))) exit
            associate (jstaticref1 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((j_index) + 1)%v))
            j_cellType => jstaticref1%jm_getCellTypeAt_1(j_geographicMapCellPosition)
            end associate
            j_geographicMapCellTypeArray((j_index) + 1)%v => j_cellType
        end do
        jresult = j_geographicMapCellTypeArray
        return
  end function
end module MultiGeographicMapBehavior_m

