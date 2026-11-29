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
! package org.allbinary.game.behavior.topview
module TopViewCharacterBehavior_m
  use JR_m
  use Direction_m
  use AllBinaryLayer_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use BasicTopViewGeographicMapCellTypeFactory_m
  implicit none

  type, extends(JObject) :: TopViewCharacterBehavior
  contains
    procedure :: jm_terrainEvent_6 => TopViewCharacterBehavior_jm_terrainEvent_6
    procedure :: jm_terrainMove_4 => TopViewCharacterBehavior_jm_terrainMove_4
    procedure :: jm_hasSolidBlock_2 => TopViewCharacterBehavior_jm_hasSolidBlock_2
  end type


contains

  function TopViewCharacterBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TopViewCharacterBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TopViewCharacterBehavior)
      jresult => object
    end select
  end function

  function TopViewCharacterBehavior_jnew_0() result(this)
    class(TopViewCharacterBehavior), pointer :: this
    allocate(this)
    this%jclass = 'TopViewCharacterBehavior'
  end function

  recursive subroutine TopViewCharacterBehavior_jm_terrainEvent_6(this, j_layer, j_direction, j_x, j_y, j_geographicMapInterfaceArray, j_geographicMapCellPosition)
    class(TopViewCharacterBehavior), target :: this
    class(AllBinaryLayer), target, optional :: j_layer
    class(Direction), target, optional :: j_direction
    integer(4), value :: j_x
    integer(4), value :: j_y
    type(JRef) :: j_geographicMapInterfaceArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    continue
  end subroutine

  recursive subroutine TopViewCharacterBehavior_jm_terrainMove_4(this, j_layer, j_geographicMapInterfaceArray, j_x, j_y)
    class(TopViewCharacterBehavior), target :: this
    class(AllBinaryLayer), target, optional :: j_layer
    type(JRef) :: j_geographicMapInterfaceArray(:)
    integer(4), value :: j_x
    integer(4), value :: j_y
    continue
  end subroutine

  recursive function TopViewCharacterBehavior_jm_hasSolidBlock_2(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray) result(jresult)
    class(TopViewCharacterBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    logical :: jresult
    integer(4) :: j_size
    class(BasicTopViewGeographicMapCellTypeFactory), pointer :: j_basicTopViewGeographicMapCellTypeFactory
    integer(4) :: j_index
        j_size = size(j_geographicMapInterfaceArray, 1)
        continue
        j_index = 0
        do while ((j_index < j_size))
            associate (jstaticref1 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((j_index) + 1)%v))
            j_basicTopViewGeographicMapCellTypeFactory => BasicTopViewGeographicMapCellTypeFactory_jcast(jstaticref1%jm_getGeographicMapCellTypeFactory_0())
            end associate
            if (j_basicTopViewGeographicMapCellTypeFactory%f_BLOCK_CELL_TYPE%jm_isType_1(GeographicMapCellType_jcast(j_geographicMapCellTypeArray((j_index) + 1)%v))) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function
end module TopViewCharacterBehavior_m

