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
! package org.allbinary.game.ai.path
module BasicAIProcessor_m
  use JR_m
  use BasicArrayList_m
  use Direction_m
  use DirectionFactory_m
  use AllBinaryLayerManager_m
  use AngleInfo_m
  use GeographicMapCellHistory_m
  use GeographicMapCellPosition_m
  use GeographicMapDirectionUtil_m
  use GeographicMapCellPathHistoryInfo_m
  use BasicDirectionAIHelper_m
  implicit none

  type, extends(JObject) :: BasicAIProcessor
    character(len=:), allocatable :: f_name
    class(GeographicMapCellHistory), pointer :: f_geographicMapCellHistory => null()
    class(BasicArrayList), pointer :: f_geographicMapCellPositionBasicArrayList => null()
    class(GeographicMapCellPathHistoryInfo), pointer :: f_geographicMapCellPathHistoryInfo => null()
    class(BasicDirectionAIHelper), pointer :: f_basicAI => null()
    class(GeographicMapDirectionUtil), pointer :: f_geographicMapDirectionUtil => null()
  contains
    procedure :: jm_setNewPath_2 => BasicAIProcessor_jm_setNewPath_2
    procedure :: jm_init_0 => BasicAIProcessor_jm_init_0
    procedure :: jm_goTowardNextChosenOnPathPosition_1 => BasicAIProcessor_jm_goTowardNextChosenOnPathPosition_1
    procedure :: jm_update_0 => BasicAIProcessor_jm_update_0
    procedure :: jm_processAI_2 => BasicAIProcessor_jm_processAI_2
    procedure :: jm_getName_0 => BasicAIProcessor_jm_getName_0
    procedure :: jm_setName_1 => BasicAIProcessor_jm_setName_1
    procedure :: jm_getGeographicMapCellPathHistoryInfo_0 => BasicAIProcessor_jm_getGeographicMapCellPathHistoryInfo_0
    procedure :: jm_setGeographicMapCellPathHistoryInfo_1 => BasicAIProcessor_jm_setGeographicMapCellPathHistoryInfo_1
    procedure :: jm_getGeographicMapCellHistory_0 => BasicAIProcessor_jm_getGeographicMapCellHistory_0
    procedure :: jm_setGeographicMapCellHistory_1 => BasicAIProcessor_jm_setGeographicMapCellHistory_1
  end type


contains

  function BasicAIProcessor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicAIProcessor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicAIProcessor)
      jresult => object
    end select
  end function

  recursive function BasicAIProcessor_jnew_6(j_name, j_geographicMapCellHistory, j_geographicMapCellPathHistoryInfo, j_chosenPathList, j_angleInfo, j_seed) result(this)
    character(len=*), intent(in) :: j_name
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(GeographicMapCellPathHistoryInfo), target, optional :: j_geographicMapCellPathHistoryInfo
    class(BasicArrayList), target, optional :: j_chosenPathList
    class(AngleInfo), target, optional :: j_angleInfo
    integer(4), value :: j_seed
    class(BasicAIProcessor), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BasicAIProcessor'
    this%f_name = ''
    
    
    
    
    
    this%f_geographicMapDirectionUtil => GeographicMapDirectionUtil_jm_getInstance_0()
        this%f_name = j_name
        this%f_geographicMapCellHistory => j_geographicMapCellHistory
        this%f_geographicMapCellPositionBasicArrayList => j_chosenPathList
        this%f_geographicMapCellPathHistoryInfo => j_geographicMapCellPathHistoryInfo
        call this%jm_setName_1(j_name)
        call this%jm_setNewPath_2(j_geographicMapCellHistory, j_chosenPathList)
        this%f_basicAI => BasicDirectionAIHelper_jnew_2(this%jm_getName_0(), j_angleInfo)
  end function

  recursive subroutine BasicAIProcessor_jm_setNewPath_2(this, j_geographicMapCellHistory, j_chosenPathList)
    class(BasicAIProcessor), target :: this
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
    class(BasicArrayList), target, optional :: j_chosenPathList
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%jm_setGeographicMapCellHistory_1(j_geographicMapCellHistory)
        this%f_geographicMapCellPositionBasicArrayList => j_chosenPathList
        call this%jm_init_0()
  end subroutine

  recursive subroutine BasicAIProcessor_jm_init_0(this)
    class(BasicAIProcessor), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        this%f_geographicMapCellPathHistoryInfo => GeographicMapCellPathHistoryInfo_jnew_0()
        call this%f_geographicMapCellPathHistoryInfo%jm_setPreviousOnPathGeographicMapCellPosition_1(GeographicMapCellPosition_jcast(this%f_geographicMapCellPositionBasicArrayList%jm_get_1((this%f_geographicMapCellPositionBasicArrayList%jm_size_0() - 1))))
        call this%f_geographicMapCellPathHistoryInfo%jm_setNextOnPathGeographicMapCellPosition_1(GeographicMapCellPosition_jcast(this%f_geographicMapCellPositionBasicArrayList%jm_get_1((this%f_geographicMapCellPositionBasicArrayList%jm_size_0() - 1))))
        call this%jm_update_0()
  end subroutine

  recursive function BasicAIProcessor_jm_goTowardNextChosenOnPathPosition_1(this, j_currentGeographicMapCellPosition) result(jresult)
    class(BasicAIProcessor), target :: this
    class(GeographicMapCellPosition), target, optional :: j_currentGeographicMapCellPosition
    integer(4) :: jresult
    integer(4) :: j_keyDirection
    class(GeographicMapCellPosition), pointer :: j_goToGeographicMapCellPosition
    class(Direction), pointer :: j_geographicMapDirectionData
    class(DirectionFactory), pointer :: jtemp1
        j_keyDirection = (-1)
        j_goToGeographicMapCellPosition => this%f_geographicMapCellPathHistoryInfo%jm_getNextChosenOnPathGeographicMapCellPosition_0()
        j_geographicMapDirectionData => this%f_geographicMapDirectionUtil%jm_getDirectionFromCellPositionToAdjacentCellPosition_2(j_currentGeographicMapCellPosition, j_goToGeographicMapCellPosition)
        jtemp1 => DirectionFactory_jm_getInstance_0()
        if (JR_same(j_geographicMapDirectionData, jtemp1%f_NOT_BORDERED_WITH)) then
            j_geographicMapDirectionData => this%f_geographicMapDirectionUtil%jm_getDirectionFromCellPositionToCellPosition_2(j_currentGeographicMapCellPosition, j_goToGeographicMapCellPosition)
        end if
        j_keyDirection = this%f_basicAI%jm_getAIKeyPressedFromDirection_1(j_geographicMapDirectionData)
        jresult = j_keyDirection
        return
  end function

  recursive subroutine BasicAIProcessor_jm_update_0(this)
    class(BasicAIProcessor), target :: this
    class(GeographicMapCellHistory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp2 => this%jm_getGeographicMapCellHistory_0()
        call this%f_geographicMapCellPathHistoryInfo%jm_setNextUnvisitedOnPathGeographicMapCellPosition_1(jtemp2%jm_getFirstUnvisited_0())
        call this%f_geographicMapCellPathHistoryInfo%jm_setNextChosenOnPathGeographicMapCellPosition_1(this%f_geographicMapCellPathHistoryInfo%jm_getNextUnvisitedOnPathGeographicMapCellPosition_0())
  end subroutine

  recursive function BasicAIProcessor_jm_processAI_2(this, j_myManager, j_currentGeographicMapCellPosition) result(jresult)
    class(BasicAIProcessor), target :: this
    class(AllBinaryLayerManager), target, optional :: j_myManager
    class(GeographicMapCellPosition), target, optional :: j_currentGeographicMapCellPosition
    integer(4) :: jresult
    integer(4) :: j_keyDirection
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_keyDirection = (-1)
        if (this%f_geographicMapCellPositionBasicArrayList%jm_contains_1(j_currentGeographicMapCellPosition)) then
            call this%jm_update_0()
            j_keyDirection = this%jm_goTowardNextChosenOnPathPosition_1(j_currentGeographicMapCellPosition)
            call this%f_geographicMapCellPathHistoryInfo%jm_setPreviousOnPathGeographicMapCellPosition_1(j_currentGeographicMapCellPosition)
        else
            j_keyDirection = this%jm_goTowardNextChosenOnPathPosition_1(j_currentGeographicMapCellPosition)
        end if
        jresult = j_keyDirection
        return
  end function

  recursive function BasicAIProcessor_jm_getName_0(this) result(jresult)
    class(BasicAIProcessor), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_name
        return
  end function

  recursive subroutine BasicAIProcessor_jm_setName_1(this, j_name)
    class(BasicAIProcessor), target :: this
    character(len=*), intent(in) :: j_name
        this%f_name = j_name
  end subroutine

  recursive function BasicAIProcessor_jm_getGeographicMapCellPathHistoryInfo_0(this) result(jresult)
    class(BasicAIProcessor), target :: this
    class(GeographicMapCellPathHistoryInfo), pointer :: jresult
        jresult => this%f_geographicMapCellPathHistoryInfo
        return
  end function

  recursive subroutine BasicAIProcessor_jm_setGeographicMapCellPathHistoryInfo_1(this, j_geographicMapCellPathHistoryInfo)
    class(BasicAIProcessor), target :: this
    class(GeographicMapCellPathHistoryInfo), target, optional :: j_geographicMapCellPathHistoryInfo
        this%f_geographicMapCellPathHistoryInfo => j_geographicMapCellPathHistoryInfo
  end subroutine

  recursive function BasicAIProcessor_jm_getGeographicMapCellHistory_0(this) result(jresult)
    class(BasicAIProcessor), target :: this
    class(GeographicMapCellHistory), pointer :: jresult
        jresult => this%f_geographicMapCellHistory
        return
  end function

  recursive subroutine BasicAIProcessor_jm_setGeographicMapCellHistory_1(this, j_geographicMapCellHistory)
    class(BasicAIProcessor), target :: this
    class(GeographicMapCellHistory), target, optional :: j_geographicMapCellHistory
        this%f_geographicMapCellHistory => j_geographicMapCellHistory
  end subroutine
end module BasicAIProcessor_m

