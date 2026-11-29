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
! package org.allbinary.media.graphics.geography.pathfinding
module StaticPathGenerator_m
  use JR_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use CommonStrings_m
  use LogUtil_m
  use PreLogUtil_m
  use CellPosition_m
  use StringMaker_m
  use SmallIntegerSingletonFactory_m
  use StringUtil_m
  use BasicGeographicMap_m
  use BasicGeographicMapCellPositionFactory_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use PathData_m
  use BasicArrayListUtil_m
  use Integer_m
  use PathGeneratorInterface_m
  use PathCacheFactory_m
  use PathFindingInfo_m
  use AllBinaryTiledLayer_m
  implicit none

  type, extends(PathGeneratorInterface) :: StaticPathGenerator
    class(LogUtil), pointer :: f_logUtil => null()
    class(BasicArrayListUtil), pointer :: f_basicArrayListUtil => null()
  contains
    procedure :: jm_init_2 => StaticPathGenerator_jm_init_2
    procedure :: jm_getGeographicMapCellPositionListFromBasicGeographic_de1f43b1 => StaticPathGenerator_jm_getGeographicMapCellPositionLis_e8157632
    procedure :: jm_createList_4 => StaticPathGenerator_jm_createList_4
  end type


contains

  function StaticPathGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StaticPathGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StaticPathGenerator)
      jresult => object
    end select
  end function

  recursive function StaticPathGenerator_jnew_0() result(this)
    class(StaticPathGenerator), pointer :: this
    class(CommonStrings), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StaticPathGenerator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_basicArrayListUtil => BasicArrayListUtil_jm_getInstance_0()
        jtemp1 => CommonStrings_jm_getInstance_0()
        call PreLogUtil_jm_put_3('Using Static Path Finding', this, jtemp1%f_CONSTRUCTOR)
  end function

  recursive subroutine StaticPathGenerator_jm_init_2(this, j_geographicMapInterface, j_totalPaths)
    class(StaticPathGenerator), target :: this
    class(JObject), target, optional :: j_geographicMapInterface
    integer(4), value :: j_totalPaths
    continue
  end subroutine

  recursive function StaticPathGenerator_jm_getGeographicMapCellPositionLis_e8157632(this, j_geographicMapCellPositionFactory, j_pathList) result(jresult)
    class(StaticPathGenerator), target :: this
    class(BasicGeographicMapCellPositionFactory), target, optional :: j_geographicMapCellPositionFactory
    class(BasicArrayList), target, optional :: j_pathList
    class(BasicArrayList), pointer :: jresult
    class(BasicArrayList), pointer :: j_list
    integer(4) :: j_size
    class(CellPosition), pointer :: j_basicGeographicMapCellPosition
    class(GeographicMapCellPosition), pointer :: j_geographicMapCellPosition
    integer(4) :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_list => BasicArrayListD_jnew_0()
        j_size = j_pathList%jm_size_0()
        continue
        continue
        j_index = 0
        do while ((j_index < j_size))
            j_basicGeographicMapCellPosition => CellPosition_jcast(j_pathList%jm_get_1(j_index))
            j_geographicMapCellPosition => j_geographicMapCellPositionFactory%jm_getAt_2(j_basicGeographicMapCellPosition%jm_getColumn_0(), j_basicGeographicMapCellPosition%jm_getRow_0())
            jdiscardBoolean = j_list%jm_add_1(j_geographicMapCellPosition)
            j_index = j_index + 1
        end do
        jresult => j_list
        return
  end function

  recursive function StaticPathGenerator_jm_createList_4(this, j_geographicMapInterface, j_geographicMapCellHistory, j_pathFindingInfo, j_totalPaths) result(jresult)
    class(StaticPathGenerator), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4), value :: j_totalPaths
    class(BasicArrayList), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(PathCacheFactory), pointer :: j_pathCacheFactory
    integer(4) :: j_mapIdInteger
    class(BasicArrayList), pointer :: j_list
    class(SmallIntegerSingletonFactory), pointer :: j_smallIntegerSingletonFactory
    class(BasicGeographicMapCellPositionFactory), pointer :: j_geographicMapCellPositionFactory
    integer(4) :: j_id
    class(BasicArrayList), pointer :: j_basicList
    integer(4) :: j_size
    class(BasicArrayList), pointer :: j_pathList
    integer(4) :: j_index
    class(AllBinaryTiledLayer), pointer :: jtemp2
    class(PathData), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! try
            j_pathCacheFactory => PathCacheFactory_jm_getInstance_0()
            jtemp2 => j_geographicMapInterface%jm_getAllBinaryTiledLayer_0()
            j_mapIdInteger = jtemp2%jm_getDataId_0()
            j_list => j_pathCacheFactory%jm_getOrCreate_1(j_mapIdInteger)
            if (JR_same(j_list, this%f_basicArrayListUtil%jm_getImmutableInstance_0())) then
                j_list => BasicArrayListD_jnew_0()
                j_smallIntegerSingletonFactory => SmallIntegerSingletonFactory_jm_getInstance_0()
                j_geographicMapCellPositionFactory => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
                jtemp3 => PathData_jm_getInstance_0()
                j_id = (jtemp3%f_OFFSET + int(j_mapIdInteger, 4))
                j_basicList => j_pathCacheFactory%jm_getOrCreate_1(j_smallIntegerSingletonFactory%jm_getAt_1(j_id))
                j_size = j_basicList%jm_size_0()
                continue
                j_index = 0
                do while ((j_index < j_size))
                    j_pathList => this%jm_getGeographicMapCellPositionListFromBasicGeographic_de1f43b1(j_geographicMapCellPositionFactory, BasicArrayList_jcast(j_basicList%jm_get_1(j_index)))
                    jdiscardBoolean = j_list%jm_add_1(j_pathList)
                    j_index = j_index + 1
                end do
                call j_pathCacheFactory%jm_add_2(j_mapIdInteger, j_list)
                call j_pathCacheFactory%jm_remove_1(j_smallIntegerSingletonFactory%jm_getAt_1(j_id))
            end if
            jtemp7 => StringUtil_jm_getInstance_0()
            jtemp6 => StringMaker_jnew_0()
            jtemp5 => jtemp6%jm_append_1('Using Cached Path(s): ')
            jtemp4 => jtemp5%jm_append_1(jtemp7%jm_toString_1(j_list))
            call this%f_logUtil%jm_putF_3(jtemp4%jm_toString_0(), this, j_commonStrings%f_GET_INSTANCE)
            jresult => j_list
            return
  end function
end module StaticPathGenerator_m

