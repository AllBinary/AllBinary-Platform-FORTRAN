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
module GeographicMapTopViewLayerBehavior_m
  use JR_m
  use VelocityProperties_m
  use AllBinaryLayer_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use SimpleGeographicMapCellPositionFactory_m
  use BasicTopViewGeographicMapCellTypeFactory_m
  use BasicArrayList_m
  use TopViewGameLayerBehavior_m
  implicit none

  type, extends(TopViewGameLayerBehavior) :: GeographicMapTopViewLayerBehavior
  contains
    procedure :: jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_a80c067e => GeographicMapTopViewLayerBehavior_jm_getGeographicMapC_ee33be6f
    procedure :: jm_getGeographicMapCellPositionIfNotSolidBlockOrOffMap_5 => GeographicMapTopViewLayerBehavior_jm_getGeographicMapC_1df32ed9
    procedure :: jm_getGeographicMapCellPositionFromListIfNotSolidBlock_c5acd960 => GeographicMapTopViewLayerBehavior_jm_getGeographicMapC_0bd49151
    procedure :: jm_gravity_4 => GeographicMapTopViewLayerBehavior_jm_gravity_4
    procedure :: jm_left_4 => GeographicMapTopViewLayerBehavior_jm_left_4
    procedure :: jm_move_6 => GeographicMapTopViewLayerBehavior_jm_move_6
    procedure :: jm_moveAndLand_7 => GeographicMapTopViewLayerBehavior_jm_moveAndLand_7
    procedure :: jm_right_4 => GeographicMapTopViewLayerBehavior_jm_right_4
    procedure :: jm_hasSolidBlock_2 => GeographicMapTopViewLayerBehavior_jm_hasSolidBlock_2
    procedure :: jm_isOffMap_2 => GeographicMapTopViewLayerBehavior_jm_isOffMap_2
  end type


contains

  function GeographicMapTopViewLayerBehavior_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(GeographicMapTopViewLayerBehavior), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (GeographicMapTopViewLayerBehavior)
      jresult => object
    end select
  end function

  recursive function GeographicMapTopViewLayerBehavior_jnew_1(j_maxGravityActionIndex) result(this)
    integer(4), value :: j_maxGravityActionIndex
    class(GeographicMapTopViewLayerBehavior), pointer :: this
    allocate(this)
    this%jclass = 'GeographicMapTopViewLayerBehavior'
        continue ! super()
  end function

  recursive function GeographicMapTopViewLayerBehavior_jm_getGeographicMapC_ee33be6f(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer, j_x, j_y) result(jresult)
    class(GeographicMapTopViewLayerBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        return
  end function

  recursive function GeographicMapTopViewLayerBehavior_jm_getGeographicMapC_1df32ed9(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition, j_velocityProperties, j_layer) result(jresult)
    class(GeographicMapTopViewLayerBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        return
  end function

  recursive function GeographicMapTopViewLayerBehavior_jm_getGeographicMapC_0bd49151(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPositionList, j_velocityProperties, j_layer) result(jresult)
    class(GeographicMapTopViewLayerBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(BasicArrayList), target, optional :: j_geographicMapCellPositionList
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    class(GeographicMapCellPosition), pointer :: jresult
        jresult => SimpleGeographicMapCellPositionFactory_jstatic_NULL_GE_a45d4219()
        return
  end function

  recursive subroutine GeographicMapTopViewLayerBehavior_jm_gravity_4(this, j_velocityProperties, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition)
    class(GeographicMapTopViewLayerBehavior), target :: this
    class(VelocityProperties), target, optional :: j_velocityProperties
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    continue
  end subroutine

  recursive subroutine GeographicMapTopViewLayerBehavior_jm_left_4(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer)
    class(GeographicMapTopViewLayerBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    continue
  end subroutine

  recursive function GeographicMapTopViewLayerBehavior_jm_move_6(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer, j_x, j_y) result(jresult)
    class(GeographicMapTopViewLayerBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    logical :: jresult
        jresult = .false.
        return
  end function

  recursive subroutine GeographicMapTopViewLayerBehavior_jm_moveAndLand_7(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_geographicMapCellPosition, j_velocityProperties, j_layer, j_x, j_y)
    class(GeographicMapTopViewLayerBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    integer(4), value :: j_x
    integer(4), value :: j_y
    continue
  end subroutine

  recursive subroutine GeographicMapTopViewLayerBehavior_jm_right_4(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray, j_velocityProperties, j_layer)
    class(GeographicMapTopViewLayerBehavior), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
    type(JRef) :: j_geographicMapCellTypeArray(:)
    class(VelocityProperties), target, optional :: j_velocityProperties
    class(AllBinaryLayer), target, optional :: j_layer
    continue
  end subroutine

  recursive function GeographicMapTopViewLayerBehavior_jm_hasSolidBlock_2(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray) result(jresult)
    class(GeographicMapTopViewLayerBehavior), target :: this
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

  recursive function GeographicMapTopViewLayerBehavior_jm_isOffMap_2(this, j_geographicMapInterfaceArray, j_geographicMapCellTypeArray) result(jresult)
    class(GeographicMapTopViewLayerBehavior), target :: this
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
            associate (jstaticref2 => BasicGeographicMap_jcast(j_geographicMapInterfaceArray((j_index) + 1)%v))
            j_basicTopViewGeographicMapCellTypeFactory => BasicTopViewGeographicMapCellTypeFactory_jcast(jstaticref2%jm_getGeographicMapCellTypeFactory_0())
            end associate
            if (j_basicTopViewGeographicMapCellTypeFactory%f_OFF_MAP_CELL_TYPE%jm_isType_1(GeographicMapCellType_jcast(j_geographicMapCellTypeArray((j_index) + 1)%v))) then
                jresult = .true.
                return
            end if
            j_index = j_index + 1
        end do
        jresult = .false.
        return
  end function
end module GeographicMapTopViewLayerBehavior_m

function GeographicMapTopViewLayerBehavior_jnew_1_jext(p1) result(this)
  use GeographicMapTopViewLayerBehavior_m, only: JObject, GeographicMapTopViewLayerBehavior_jnew_1
  implicit none
      integer(4), value :: p1
  class(JObject), pointer :: this
  this => GeographicMapTopViewLayerBehavior_jnew_1(p1)
end function

