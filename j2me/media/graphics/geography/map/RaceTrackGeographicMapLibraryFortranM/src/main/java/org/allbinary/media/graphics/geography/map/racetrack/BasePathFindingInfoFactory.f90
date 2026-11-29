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
! package org.allbinary.media.graphics.geography.map.racetrack
module BasePathFindingInfoFactory_m
  use JR_m
  use LogUtil_m
  use AllBinaryTiledLayer_m
  use NullUtil_m
  use StringMaker_m
  use BasicGeographicMap_m
  use GeographicMapCellPosition_m
  use GeographicMapCellTypeFactory_m
  use PathFindingInfo_m
  use PathFindingNode_m
  use GeographicMapCellPositionFactoryInitVisitorInterface_m
  use CommonSeps_m
  use RaceTrackRoadsGeographicMapCellHistoryFactory_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeographicMapCellHistory_m
  use BasicGeographicMapCellPositionFactory_m
  implicit none

  type, extends(JObject) :: BasePathFindingInfoFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_init_3 => BasePathFindingInfoFactory_jm_init_3
    procedure :: jm_addStartPathFindingNode_2 => BasePathFindingInfoFactory_jm_addStartPathFindingNode_2
    procedure :: jm_addEndPathFindingNode_2 => BasePathFindingInfoFactory_jm_addEndPathFindingNode_2
    procedure :: jm_getInstancePathFindingInfo_2 => BasePathFindingInfoFactory_jm_getInstancePathFindingInfo_2
  end type


contains

  function BasePathFindingInfoFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasePathFindingInfoFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasePathFindingInfoFactory)
      jresult => object
    end select
  end function

  function BasePathFindingInfoFactory_jnew_0() result(this)
    class(BasePathFindingInfoFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasePathFindingInfoFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
  end function

  recursive subroutine BasePathFindingInfoFactory_jm_init_3(this, j_geographicMapInterface, j_pathFindingInfo, j_mapArray)
    class(BasePathFindingInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4) :: j_mapArray(:,:)
    class(GeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    integer(4) :: j_row
    integer(4) :: j_column
    integer(4) :: j_cellTypeId
    integer(4) :: j_geographicCellType
    class(GeographicMapCellTypeFactory), pointer :: j_geographicMapCellTypeFactory
    class(CommonSeps), pointer :: j_commonSeps
    class(GeographicMapCellPositionFactoryInterface), pointer :: jtemp1
    class(GeographicMapCellHistory), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(BasicGeographicMapCellPositionFactory), pointer :: jtemp15
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        
  type, extends(GeographicMapCellPositionFactoryInitVisitorInterface) :: RaceTrackGeographicMapCellPositionFactoryInitVisitor
    integer(4) :: f_startLineId = 0
    integer(4) :: f_finishLineId = 0
    class(BasePathFindingInfoFactory), pointer :: f_pathFindingInfoFactory => null()
    class(BasicGeographicMap), pointer :: f_geographicMapInterface => null()
    class(PathFindingInfo), pointer :: f_pathFindingInfo => null()
    integer(4), allocatable :: f_mapArray(:,:)
  contains
    procedure :: jm_visit_2 => RaceTrackGeographicMapCellPositionFactoryInitVisitor_jm_visit_2
  end type


contains

  function RaceTrackGeographicMapCellPositionFactoryInitVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackGeographicMapCellPositionFactoryInitVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackGeographicMapCellPositionFactoryInitVisitor)
      jresult => object
    end select
  end function

  recursive function RaceTrackGeographicMapCellPositionFactoryInitVisitor_jnew_4(j_pathFindingInfoFactory, j_geographicMapInterface, j_pathFindingInfo, j_mapArray) result(this)
    class(BasePathFindingInfoFactory), target, optional :: j_pathFindingInfoFactory
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    integer(4) :: j_mapArray(:,:)
    class(RaceTrackGeographicMapCellPositionFactoryInitVisitor), pointer :: this
    class(GeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    allocate(this)
    this%jclass = 'BasePathFindingInfoFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
                this%f_pathFindingInfoFactory => j_pathFindingInfoFactory
                this%f_geographicMapInterface => j_geographicMapInterface
                this%f_pathFindingInfo => j_pathFindingInfo
                this%f_mapArray = j_mapArray
                j_raceTrackGeographicMapCellTypeFactory => j_geographicMapInterface%jm_getGeographicMapCellTypeFactory_0()
                this%f_startLineId = j_raceTrackGeographicMapCellTypeFactory%jm_getStartType_0()
                this%f_finishLineId = j_raceTrackGeographicMapCellTypeFactory%jm_getEndType_0()
  end function

  recursive subroutine RaceTrackGeographicMapCellPositionFactoryInitVisitor_jm_visit_2(this, j_tiledLayer, j_cellPosition)
    class(RaceTrackGeographicMapCellPositionFactoryInitVisitor), target :: this
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    integer(4) :: j_row
    integer(4) :: j_column
    integer(4) :: j_cellTypeId
    integer(4) :: j_geographicCellType
    class(GeographicMapCellTypeFactory), pointer :: j_raceTrackGeographicMapCellTypeFactory
    class(GeographicMapCellTypeFactory), pointer :: j_geographicMapCellTypeFactory
    class(CommonSeps), pointer :: j_commonSeps
    class(GeographicMapCellPositionFactoryInterface), pointer :: jtemp1
    class(GeographicMapCellHistory), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
    class(StringMaker), pointer :: jtemp14
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
                j_row = j_cellPosition%jm_getRow_0()
                j_column = j_cellPosition%jm_getColumn_0()
                continue ! try
                    j_cellTypeId = this%f_mapArray((j_row) + 1, (j_column) + 1)
                    j_geographicCellType = this%f_geographicMapInterface%jm_getCellTypeFromMapCellTypeInt_1(j_cellTypeId)
                    if ((j_geographicCellType == this%f_startLineId)) then
                        call this%f_pathFindingInfoFactory%jm_addStartPathFindingNode_2(this%f_pathFindingInfo, j_cellPosition)
                    end if
                    if ((j_geographicCellType == this%f_finishLineId)) then
                        if ((j_geographicCellType == this%f_startLineId)) then
                            jtemp1 => this%f_geographicMapInterface%jm_getGeographicMapCellPositionFactoryInterface_0()
                            call this%f_pathFindingInfoFactory%jm_addEndPathFindingNode_2(this%f_pathFindingInfo, jtemp1%jm_getInstance_7(this%f_geographicMapInterface, j_cellPosition%jm_getColumn_0(), j_cellPosition%jm_getRow_0(), j_tiledLayer%jm_getColumns_0(), j_tiledLayer%jm_getRows_0(), j_tiledLayer%jm_getCellWidth_0(), j_tiledLayer%jm_getCellHeight_0()))
                        else
                            call this%f_pathFindingInfoFactory%jm_addEndPathFindingNode_2(this%f_pathFindingInfo, j_cellPosition)
                        end if
                    end if
                    j_raceTrackGeographicMapCellTypeFactory => this%f_geographicMapInterface%jm_getGeographicMapCellTypeFactory_0()
                    j_geographicMapCellTypeFactory => GeographicMapCellTypeFactory_jm_getInstance_0()
                    if (j_raceTrackGeographicMapCellTypeFactory%jm_isPath_1(j_geographicMapCellTypeFactory%jm_get_1(j_geographicCellType))) then
                        jtemp2 => RaceTrackRoadsGeographicMapCellHistoryFactory_jm_getInstance_0()
                        call jtemp2%jm_track_1(j_cellPosition)
                    else
                        continue
                    end if
  end subroutine

        jtemp15 => j_geographicMapInterface%jm_getGeographicMapCellPositionFactory_0()
        call jtemp15%jm_visit_1(RaceTrackGeographicMapCellPositionFactoryInitVisitor_jnew_4(this, j_geographicMapInterface, j_pathFindingInfo, j_mapArray))
  end subroutine

  recursive subroutine BasePathFindingInfoFactory_jm_addStartPathFindingNode_2(this, j_pathFindingInfo, j_startGeographicMapCellPosition)
    class(BasePathFindingInfoFactory), target :: this
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    class(GeographicMapCellPosition), target, optional :: j_startGeographicMapCellPosition
    class(NullUtil), pointer :: jtemp16
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp16 => NullUtil_jm_getInstance_0()
        call j_pathFindingInfo%jm_addStartPathFindingNode_1(PathFindingNode_jnew_2(jtemp16%f_NULL_OBJECT, j_startGeographicMapCellPosition))
  end subroutine

  recursive subroutine BasePathFindingInfoFactory_jm_addEndPathFindingNode_2(this, j_pathFindingInfo, j_endGeographicMapCellPosition)
    class(BasePathFindingInfoFactory), target :: this
    class(PathFindingInfo), target, optional :: j_pathFindingInfo
    class(GeographicMapCellPosition), target, optional :: j_endGeographicMapCellPosition
    class(NullUtil), pointer :: jtemp17
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp17 => NullUtil_jm_getInstance_0()
        call j_pathFindingInfo%jm_addEndPathFindingNode_1(PathFindingNode_jnew_2(jtemp17%f_NULL_OBJECT, j_endGeographicMapCellPosition))
  end subroutine

  recursive function BasePathFindingInfoFactory_jm_getInstancePathFindingInfo_2(this, j_geographicMapInterface, j_graphArray) result(jresult)
    class(BasePathFindingInfoFactory), target :: this
    class(BasicGeographicMap), target, optional :: j_geographicMapInterface
    integer(4) :: j_graphArray(:,:)
    class(PathFindingInfo), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module BasePathFindingInfoFactory_m

