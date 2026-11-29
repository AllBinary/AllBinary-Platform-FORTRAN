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
! package org.allbinary.media.graphics.geography.map.drop
module AnyRandomDropCellPositionGenerator_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use AllBinaryGameLayerManager_m
  use AllBinaryTiledLayer_m
  use MyRandomFactory_m
  use AllBinaryLayerManager_m
  use NullUtil_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellPosition_m
  use BasicGeographicMap_m
  use BaseDropCellPositionGenerator_m
  implicit none

  type, extends(BaseDropCellPositionGenerator) :: AnyRandomDropCellPositionGenerator
    class(BasicArrayList), pointer :: f_list => null()
    class(JObject), pointer :: f_geographicMapInterface => null()
  contains
    procedure :: jm_update_2 => AnyRandomDropCellPositionGenerator_jm_update_2
    procedure :: jm_processTick_1 => AnyRandomDropCellPositionGenerator_jm_processTick_1
  end type


contains

  function AnyRandomDropCellPositionGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AnyRandomDropCellPositionGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AnyRandomDropCellPositionGenerator)
      jresult => object
    end select
  end function

  function AnyRandomDropCellPositionGenerator_jnew_0() result(this)
    class(AnyRandomDropCellPositionGenerator), pointer :: this
    class(NullUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'AnyRandomDropCellPositionGenerator'
    this%f_list => BasicArrayListD_jnew_0()
    jtemp1 => NullUtil_jm_getInstance_0()
    this%f_geographicMapInterface => jtemp1%f_NULL_OBJECT
  end function

  recursive subroutine AnyRandomDropCellPositionGenerator_jm_update_2(this, j_allBinaryGameLayerManager, j_geographicMapInterface)
    class(AnyRandomDropCellPositionGenerator), target :: this
    class(AllBinaryGameLayerManager), target, optional :: j_allBinaryGameLayerManager
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(BasicGeographicMapCellPositionFactory), pointer :: j_basicGeographicMapCellPositionFactory
    class(MyRandomFactory), pointer :: j_randomFactory
    class(AllBinaryTiledLayer), pointer :: j_tiledLayer
    integer(4) :: j_total
    integer(4) :: j_randomColumn
    integer(4) :: j_randomRow
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index
    integer(4) :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_geographicMapInterface => j_geographicMapInterface
        j_basicGeographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        j_randomFactory => MyRandomFactory_jm_getInstance_0()
        j_tiledLayer => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
        j_total = (j_tiledLayer%jm_getColumns_0() * j_tiledLayer%jm_getRows_0())
        continue
        continue
        continue
        j_index = j_total
        do
            j_index = j_index - 1
        jtemp2 = j_index
            if (.not. ((jtemp2 >= 0))) exit
            j_randomColumn = j_randomFactory%jm_getAbsoluteNextInt_1(j_tiledLayer%jm_getColumns_0())
            j_randomRow = j_randomFactory%jm_getAbsoluteNextInt_1(j_tiledLayer%jm_getRows_0())
            j_geographicMapCellPosition => j_basicGeographicMapCellPositionFactory%jm_getAt_2(j_randomColumn, j_randomRow)
            if (this%jm_isDropAllowedAt_1(j_geographicMapCellPosition)) then
                jdiscardBoolean = this%f_list%jm_add_1(j_geographicMapCellPosition)
            end if
        end do
  end subroutine

  recursive subroutine AnyRandomDropCellPositionGenerator_jm_processTick_1(this, j_allBinaryLayerManager)
    class(AnyRandomDropCellPositionGenerator), target :: this
    class(AllBinaryLayerManager), target, optional :: j_allBinaryLayerManager
    continue
  end subroutine
end module AnyRandomDropCellPositionGenerator_m

function AnyRandomDropCellPositionGenerator_jnew_0_jext() result(this)
  use AnyRandomDropCellPositionGenerator_m, only: JObject, AnyRandomDropCellPositionGenerator_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => AnyRandomDropCellPositionGenerator_jnew_0()
end function

