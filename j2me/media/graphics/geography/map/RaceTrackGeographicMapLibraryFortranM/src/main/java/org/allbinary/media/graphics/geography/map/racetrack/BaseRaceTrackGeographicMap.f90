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
module BaseRaceTrackGeographicMap_m
  use JR_m
  use CommonStrings_m
  use LogUtil_m
  use AllBinaryTiledLayer_m
  use StringMaker_m
  use BasicGeographicMap_m
  use GeographicMapCellPositionBaseFactory_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeographicMapCellTypeFactory_m
  use BasicColor_m
  use GeographicMapCellPosition_m
  use GeographicMapCellType_m
  use Integer_m
  use RaceTrackGeographicMapInterface_m
  use RaceTrackInfo_m
  use RaceTrackData_m
  use BasicGeographicMapCellPositionFactory_m
  implicit none

  type, extends(BasicGeographicMap) :: BaseRaceTrackGeographicMap
    class(LogUtil), pointer :: f_logUtil => null()
    class(RaceTrackInfo), pointer :: f_raceTrackInfo => null()
    class(RaceTrackData), pointer :: f_raceTrackData => null()
    class(BasicGeographicMap), pointer :: f_miniGeographicMap => null()
  contains
    procedure :: jm_getRaceTrackInfo_0 => BaseRaceTrackGeographicMap_jm_getRaceTrackInfo_0
    procedure :: jm_setRaceTrackInfo_1 => BaseRaceTrackGeographicMap_jm_setRaceTrackInfo_1
    procedure :: jm_setMiniBasicGeographicMap_1 => BaseRaceTrackGeographicMap_jm_setMiniBasicGeographicMap_1
    procedure :: jm_getMiniBasicGeographicMap_0 => BaseRaceTrackGeographicMap_jm_getMiniBasicGeographicMap_0
    procedure :: jm_getRaceTrackData_0 => BaseRaceTrackGeographicMap_jm_getRaceTrackData_0
    procedure :: jm_setRaceTrackData_1 => BaseRaceTrackGeographicMap_jm_setRaceTrackData_1
    procedure :: jm_getId_0 => BaseRaceTrackGeographicMap_jm_getId_0
    procedure :: jm_getName_0 => BaseRaceTrackGeographicMap_jm_getName_0
    procedure :: jm_reset_0 => BaseRaceTrackGeographicMap_jm_reset_0
    procedure :: jm_getAllBinaryTiledLayer_0 => BaseRaceTrackGeographicMap_jm_getAllBinaryTiledLayer_0
    procedure :: jm_getCellTypeFromMapCellTypeInt_1 => BaseRaceTrackGeographicMap_jm_getCellTypeFromMapCellTypeInt_1
    procedure :: jm_getCellTypeAt_1 => BaseRaceTrackGeographicMap_jm_getCellTypeAt_1
    procedure :: jm_getForegroundBasicColor_0 => BaseRaceTrackGeographicMap_jm_getForegroundBasicColor_0
    procedure :: jm_getBackgroundBasicColor_0 => BaseRaceTrackGeographicMap_jm_getBackgroundBasicColor_0
  end type

  ! BaseRaceTrackGeographicMap used as a RaceTrackGeographicMapInterface
  type, extends(RaceTrackGeographicMapInterface) :: BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapInterface
    class(BaseRaceTrackGeographicMap), pointer :: jtarget => null()
  contains
    procedure :: jm_getRaceTrackInfo_0 => BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_65418088
    procedure :: jm_setRaceTrackInfo_1 => BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_9c1819fd
    procedure :: jm_getRaceTrackData_0 => BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_5c083c84
    procedure :: jm_setRaceTrackData_1 => BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_92ded5f9
  end type


contains

  function BaseRaceTrackGeographicMap_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BaseRaceTrackGeographicMap), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BaseRaceTrackGeographicMap)
      jresult => object
    class is (BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapInterface)
      jresult => object%jtarget
    end select
  end function

  function BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_4d2de60d(object) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: object
    class(BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BaseRaceTrackGeographicMap'
    jresult%jtarget => object
  end function

  recursive function BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_65418088(this) result(jresult)
    class(BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapInterface), target :: this
    class(RaceTrackInfo), pointer :: jresult
    jresult => this%jtarget%jm_getRaceTrackInfo_0()
  end function

  recursive subroutine BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_9c1819fd(this, j_aRaceTrackInfo)
    class(BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapInterface), target :: this
    class(RaceTrackInfo), target, optional :: j_aRaceTrackInfo
    call this%jtarget%jm_setRaceTrackInfo_1(j_aRaceTrackInfo)
  end subroutine

  recursive function BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_5c083c84(this) result(jresult)
    class(BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapInterface), target :: this
    class(RaceTrackData), pointer :: jresult
    jresult => this%jtarget%jm_getRaceTrackData_0()
  end function

  recursive subroutine BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapI_92ded5f9(this, j_raceTrackData)
    class(BaseRaceTrackGeographicMap_jas_RaceTrackGeographicMapInterface), target :: this
    class(RaceTrackData), target, optional :: j_raceTrackData
    call this%jtarget%jm_setRaceTrackData_1(j_raceTrackData)
  end subroutine

  recursive function BaseRaceTrackGeographicMap_jnew_7(j_raceTrackInfo, j_raceTrackData, j_tiledLayer, j_miniGeographicMap, j_geographicMapCellPositionFactoryInterface, j_geographicMapCellPositionBaseFactory, j_geographicMapCellTypeFactory) result(this)
    class(RaceTrackInfo), target, optional :: j_raceTrackInfo
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(AllBinaryTiledLayer), target, optional :: j_tiledLayer
    class(BasicGeographicMap), target, optional :: j_miniGeographicMap
    class(GeographicMapCellPositionFactoryInterface), target, optional :: j_geographicMapCellPositionFactoryInterface
    class(GeographicMapCellPositionBaseFactory), target, optional :: j_geographicMapCellPositionBaseFactory
    class(GeographicMapCellTypeFactory), target, optional :: j_geographicMapCellTypeFactory
    class(BaseRaceTrackGeographicMap), pointer :: this
    class(AllBinaryTiledLayer), pointer :: j_miniTiledLayer
    character(len=:), allocatable :: j_error
    class(CommonStrings), pointer :: j_commonStrings
    class(BasicGeographicMapCellPositionFactory), pointer :: jtemp1
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(BasicGeographicMapCellPositionFactory), pointer :: jtemp7
    class(BasicGeographicMapCellPositionFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'BaseRaceTrackGeographicMap'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
        continue ! super()
        this%f_raceTrackInfo => j_raceTrackInfo
        this%f_raceTrackData => j_raceTrackData
        this%f_miniGeographicMap => j_miniGeographicMap
        j_miniTiledLayer => this%f_miniGeographicMap%jm_getAllBinaryTiledLayer_0()
        jtemp1 => this%jm_getGeographicMapCellPositionFactory_0()
        if ((j_miniTiledLayer%jm_getColumns_0() /= jtemp1%jm_getColumns_0())) then
            jtemp6 => StringMaker_jnew_0()
            jtemp5 => jtemp6%jm_append_1('RaceTrackMap has incorrect Mini Map columns: ')
            jtemp7 => this%jm_getGeographicMapCellPositionFactory_0()
            jtemp4 => jtemp5%jm_appendint_1(j_miniTiledLayer%jm_getColumns_0())
            jtemp3 => jtemp4%jm_append_1(' != ')
            jtemp2 => jtemp3%jm_appendint_1(jtemp7%jm_getColumns_0())
            j_error = jtemp2%jm_toString_0()
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_EXCEPTION, this, j_commonStrings%f_CONSTRUCTOR)
            error stop JR_toString(JR_newJObject('Exception'))
        end if
        jtemp8 => this%jm_getGeographicMapCellPositionFactory_0()
        if ((j_miniTiledLayer%jm_getRows_0() /= jtemp8%jm_getRows_0())) then
            j_error = 'RaceTrackMap has incorrect Mini Map rows'
            j_commonStrings => CommonStrings_jm_getInstance_0()
            call this%f_logUtil%jm_putF_3(j_commonStrings%f_EXCEPTION, this, j_commonStrings%f_CONSTRUCTOR)
            error stop JR_toString(JR_newJObject('Exception'))
        end if
  end function

  recursive function BaseRaceTrackGeographicMap_jm_getRaceTrackInfo_0(this) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    class(RaceTrackInfo), pointer :: jresult
        jresult => this%f_raceTrackInfo
        return
  end function

  recursive subroutine BaseRaceTrackGeographicMap_jm_setRaceTrackInfo_1(this, j_aRaceTrackInfo)
    class(BaseRaceTrackGeographicMap), target :: this
    class(RaceTrackInfo), target, optional :: j_aRaceTrackInfo
        this%f_raceTrackInfo => j_aRaceTrackInfo
  end subroutine

  recursive subroutine BaseRaceTrackGeographicMap_jm_setMiniBasicGeographicMap_1(this, j_miniBasicGeographicMap)
    class(BaseRaceTrackGeographicMap), target :: this
    class(BasicGeographicMap), target, optional :: j_miniBasicGeographicMap
        this%f_miniGeographicMap => j_miniBasicGeographicMap
  end subroutine

  recursive function BaseRaceTrackGeographicMap_jm_getMiniBasicGeographicMap_0(this) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    class(BasicGeographicMap), pointer :: jresult
        jresult => this%f_miniGeographicMap
        return
  end function

  recursive function BaseRaceTrackGeographicMap_jm_getRaceTrackData_0(this) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    class(RaceTrackData), pointer :: jresult
        jresult => this%f_raceTrackData
        return
  end function

  recursive subroutine BaseRaceTrackGeographicMap_jm_setRaceTrackData_1(this, j_raceTrackData)
    class(BaseRaceTrackGeographicMap), target :: this
    class(RaceTrackData), target, optional :: j_raceTrackData
        this%f_raceTrackData => j_raceTrackData
  end subroutine

  recursive function BaseRaceTrackGeographicMap_jm_getId_0(this) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    integer(4) :: jresult
        jresult = this%BasicGeographicMap%jm_getId_0()
        return
  end function

  recursive function BaseRaceTrackGeographicMap_jm_getName_0(this) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%BasicGeographicMap%jm_getName_0()
        return
  end function

  recursive subroutine BaseRaceTrackGeographicMap_jm_reset_0(this)
    class(BaseRaceTrackGeographicMap), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%BasicGeographicMap%jm_reset_0()
  end subroutine

  recursive function BaseRaceTrackGeographicMap_jm_getAllBinaryTiledLayer_0(this) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    class(AllBinaryTiledLayer), pointer :: jresult
        jresult => this%BasicGeographicMap%jm_getAllBinaryTiledLayer_0()
        return
  end function

  recursive function BaseRaceTrackGeographicMap_jm_getCellTypeFromMapCellTypeInt_1(this, j_cellTypeId) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    integer(4), value :: j_cellTypeId
    integer(4) :: jresult
        jresult = this%BasicGeographicMap%jm_getCellTypeFromMapCellTypeInt_1(j_cellTypeId)
        return
  end function

  recursive function BaseRaceTrackGeographicMap_jm_getCellTypeAt_1(this, j_cellPosition) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    class(GeographicMapCellPosition), target, optional :: j_cellPosition
    class(GeographicMapCellType), pointer :: jresult
        jresult => this%BasicGeographicMap%jm_getCellTypeAt_1(j_cellPosition)
        return
  end function

  recursive function BaseRaceTrackGeographicMap_jm_getForegroundBasicColor_0(this) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%BasicGeographicMap%jm_getForegroundBasicColor_0()
        return
  end function

  recursive function BaseRaceTrackGeographicMap_jm_getBackgroundBasicColor_0(this) result(jresult)
    class(BaseRaceTrackGeographicMap), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%BasicGeographicMap%jm_getBackgroundBasicColor_0()
        return
  end function
end module BaseRaceTrackGeographicMap_m

