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
module RaceTrackGeographicMap_m
  use JR_m
  use StringMaker_m
  use GeographicMapCellPosition_m
  use GeographicMapCellPositionBaseFactory_m
  use GeographicMapCellPositionFactoryInterface_m
  use GeographicMapCellTypeFactory_m
  use BaseRaceTrackGeographicMap_m
  use CustomMapGeneratorBase_m
  use BasicGeographicMapFactory_m
  use RaceTrackInfo_m
  use RaceTrackData_m
  use AllBinaryTiledLayerFactoryInterface_m
  use CustomMapGeneratorBaseFactory_m
  implicit none

  type, extends(BaseRaceTrackGeographicMap) :: RaceTrackGeographicMap
    class(CustomMapGeneratorBase), pointer :: f_customMapGenerator => null()
  contains
    procedure :: jm_getCustomMapGenerator_0 => RaceTrackGeographicMap_jm_getCustomMapGenerator_0
    procedure :: jm_isValid_1 => RaceTrackGeographicMap_jm_isValid_1
  end type


contains

  function RaceTrackGeographicMap_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RaceTrackGeographicMap), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RaceTrackGeographicMap)
      jresult => object
    end select
  end function

  recursive function RaceTrackGeographicMap_jnew_7(j_raceTrackInfo, j_raceTrackData, j_tiledLayerFactoryInterface, j_geographicMapCellPositionFactoryInterface, j_geographicMapCellPositionBaseFactory, j_geographicMapCellTypeFactory, j_customMapGeneratorBaseFactory) result(this)
    class(RaceTrackInfo), target, optional :: j_raceTrackInfo
    class(RaceTrackData), target, optional :: j_raceTrackData
    class(AllBinaryTiledLayerFactoryInterface), target, optional :: j_tiledLayerFactoryInterface
    class(GeographicMapCellPositionFactoryInterface), target, optional :: j_geographicMapCellPositionFactoryInterface
    class(GeographicMapCellPositionBaseFactory), target, optional :: j_geographicMapCellPositionBaseFactory
    class(GeographicMapCellTypeFactory), target, optional :: j_geographicMapCellTypeFactory
    class(CustomMapGeneratorBaseFactory), target, optional :: j_customMapGeneratorBaseFactory
    class(RaceTrackGeographicMap), pointer :: this
    class(BasicGeographicMapFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'RaceTrackGeographicMap'
    
        jtemp1 => BasicGeographicMapFactory_jnew_0()
        continue ! super()
        this%f_customMapGenerator => j_customMapGeneratorBaseFactory%jm_create_1(this)
  end function

  recursive function RaceTrackGeographicMap_jm_getCustomMapGenerator_0(this) result(jresult)
    class(RaceTrackGeographicMap), target :: this
    class(CustomMapGeneratorBase), pointer :: jresult
        jresult => this%f_customMapGenerator
        return
  end function

  recursive function RaceTrackGeographicMap_jm_isValid_1(this, j_geographicMapCellPosition) result(jresult)
    class(RaceTrackGeographicMap), target :: this
    class(GeographicMapCellPosition), target, optional :: j_geographicMapCellPosition
    logical :: jresult
    integer(4), allocatable :: j_customMapArray(:,:)
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_customMapArray = this%f_customMapGenerator%jm_getCustomMapArray_0()
        if ((j_geographicMapCellPosition%jm_getColumn_0() >= size(j_customMapArray((0) + 1, :), 1))) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Column: ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_geographicMapCellPosition%jm_getColumn_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' not in: ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(size(j_customMapArray((0) + 1, :), 1))
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
            if ((j_geographicMapCellPosition%jm_getColumn_0() == size(j_customMapArray((0) + 1, :), 1))) then
                jresult = .true.
                return
            else
                jresult = .false.
                return
            end if
        else if ((j_geographicMapCellPosition%jm_getRow_0() > size(j_customMapArray, 1))) then
            j_stringBuffer => StringMaker_jnew_0()
            jdiscardRef => j_stringBuffer%jm_append_1('Row: ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(j_geographicMapCellPosition%jm_getRow_0())
            jdiscardRef => j_stringBuffer%jm_append_1(' not in: ')
            jdiscardRef => j_stringBuffer%jm_appendint_1(size(j_customMapArray, 1))
            call this%f_logUtil%jm_putF_3(j_stringBuffer%jm_toString_0(), this, this%f_commonStrings%f_IS_VALID)
            if ((j_geographicMapCellPosition%jm_getRow_0() == size(j_customMapArray, 1))) then
                jresult = .true.
                return
            else
                jresult = .false.
                return
            end if
        end if
        jresult = .true.
        return
  end function
end module RaceTrackGeographicMap_m

