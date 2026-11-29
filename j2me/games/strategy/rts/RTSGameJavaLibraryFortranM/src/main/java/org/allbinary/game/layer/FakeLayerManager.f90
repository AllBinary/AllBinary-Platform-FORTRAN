! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
!  
! By agreeing to this license you and any business entity you represent are 
! legally bound to the AllBinary Open License Version 1 legal agreement. 
!  
! You may obtain the AllBinary Open License Version 1 legal agreement from 
! AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
!  
! Created By: Travis Berthelot  
! Generated Code Do Not Modify
! package org.allbinary.game.layer
module FakeLayerManager_m
  use JR_m
  use GameInfo_m
  use BasicColorFactory_m
  use BasicGeographicMap_m
  use GeographicMapCellType_m
  use GeographicMapCompositeInterface_m
  use AllBinaryGameLayerManager_m
  implicit none

  type, extends(AllBinaryGameLayerManager) :: FakeLayerManager
    type(JRef), allocatable :: f_geographicMapInterfaceArray(:)
    type(JRef), allocatable :: f_cachedGeographicMapCellTypes(:)
  contains
    procedure :: jm_getGeographicMapInterface_0 => FakeLayerManager_jm_getGeographicMapInterface_0
    procedure :: jm_setGeographicMapInterface_1 => FakeLayerManager_jm_setGeographicMapInterface_1
    procedure :: jm_geographicMapCellTypeArray_0 => FakeLayerManager_jm_geographicMapCellTypeArray_0
  end type

  ! FakeLayerManager used as a GeographicMapCompositeInterface
  type, extends(GeographicMapCompositeInterface) :: FakeLayerManager_jas_GeographicMapCompositeInterface
    class(FakeLayerManager), pointer :: jtarget => null()
  contains
    procedure :: jm_getGeographicMapInterface_0 => FakeLayerManager_jas_GeographicMapCompositeInterface_j_d8431978
    procedure :: jm_setGeographicMapInterface_1 => FakeLayerManager_jas_GeographicMapCompositeInterface_j_880fe285
    procedure :: jm_geographicMapCellTypeArray_0 => FakeLayerManager_jas_GeographicMapCompositeInterface_j_3587fbec
  end type


contains

  function FakeLayerManager_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FakeLayerManager), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FakeLayerManager)
      jresult => object
    class is (FakeLayerManager_jas_GeographicMapCompositeInterface)
      jresult => object%jtarget
    end select
  end function

  function FakeLayerManager_jas_GeographicMapCompositeInterface_jnew(object) result(jresult)
    class(FakeLayerManager), target :: object
    class(FakeLayerManager_jas_GeographicMapCompositeInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'FakeLayerManager'
    jresult%jtarget => object
  end function

  recursive function FakeLayerManager_jas_GeographicMapCompositeInterface_j_d8431978(this) result(jresult)
    class(FakeLayerManager_jas_GeographicMapCompositeInterface), target :: this
    type(JRef), allocatable :: jresult(:)
    jresult = this%jtarget%jm_getGeographicMapInterface_0()
  end function

  recursive subroutine FakeLayerManager_jas_GeographicMapCompositeInterface_j_880fe285(this, j_geographicMapInterface)
    class(FakeLayerManager_jas_GeographicMapCompositeInterface), target :: this
    type(JRef) :: j_geographicMapInterface(:)
    call this%jtarget%jm_setGeographicMapInterface_1(j_geographicMapInterface)
  end subroutine

  recursive function FakeLayerManager_jas_GeographicMapCompositeInterface_j_3587fbec(this) result(jresult)
    class(FakeLayerManager_jas_GeographicMapCompositeInterface), target :: this
    type(JRef), allocatable :: jresult(:)
    jresult = this%jtarget%jm_geographicMapCellTypeArray_0()
  end function

  recursive function FakeLayerManager_jnew_1(j_gameInfo) result(this)
    class(GameInfo), target, optional :: j_gameInfo
    class(FakeLayerManager), pointer :: this
    class(BasicColorFactory), pointer :: jtemp1
    class(BasicColorFactory), pointer :: jtemp2
    allocate(this)
    this%jclass = 'FakeLayerManager'
    this%f_geographicMapInterfaceArray = BasicGeographicMap_jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY()
    this%f_cachedGeographicMapCellTypes = GeographicMapCellType_jstatic_NULL_GEOGRAPHIC_MAP_CELL_3b478859()
        jtemp1 => BasicColorFactory_jm_getInstance_0()
        jtemp2 => BasicColorFactory_jm_getInstance_0()
        continue ! super()
  end function

  recursive function FakeLayerManager_jm_getGeographicMapInterface_0(this) result(jresult)
    class(FakeLayerManager), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_geographicMapInterfaceArray
        return
  end function

  recursive subroutine FakeLayerManager_jm_setGeographicMapInterface_1(this, j_geographicMapInterfaceArray)
    class(FakeLayerManager), target :: this
    type(JRef) :: j_geographicMapInterfaceArray(:)
        this%f_geographicMapInterfaceArray = j_geographicMapInterfaceArray
        this%f_cachedGeographicMapCellTypes = JR_newRefArray(size(this%f_geographicMapInterfaceArray, 1))
  end subroutine

  recursive function FakeLayerManager_jm_geographicMapCellTypeArray_0(this) result(jresult)
    class(FakeLayerManager), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_cachedGeographicMapCellTypes
        return
  end function
end module FakeLayerManager_m

