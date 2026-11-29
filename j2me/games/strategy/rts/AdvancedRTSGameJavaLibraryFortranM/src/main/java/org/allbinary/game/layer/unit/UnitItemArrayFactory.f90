! 
! AllBinary Open License Version 1 
! Copyright (c) 2006 AllBinary 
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
! package org.allbinary.game.layer.unit
module UnitItemArrayFactory_m
  use JR_m
  use Image_m
  use ImageItem_m
  use RTSGameStrings_m
  use LayerInterfaceFactoryImageItem_m
  use RTSLayerTextAnimation_m
  use BasicGameResources_m
  use FlagGameResources_m
  use ABCustomItem_m
  use GameFeatureImageCacheFactory_m
  use CommonSeps_m
  use Animation_m
  use BasicColor_m
  use BasicColorFactory_m
  use CustomItemUtil_m
  use ItemArraySingletonFactoryInterface_m
  use ImageCache_m
  use LayerInterfaceFactoryInterface_m
  implicit none

  type, extends(ItemArraySingletonFactoryInterface) :: UnitItemArrayFactory
    class(CommonSeps), pointer :: f_commonSeps => null()
    class(BasicColor), pointer :: f_basicColor => null()
    type(JRef), allocatable :: f_resources(:)
  contains
    procedure :: jm_createFlagItem_2 => UnitItemArrayFactory_jm_createFlagItem_2
    procedure :: jm_createNamedFlagItem_3 => UnitItemArrayFactory_jm_createNamedFlagItem_3
    procedure :: jm_getItems_0 => UnitItemArrayFactory_jm_getItems_0
    procedure :: jm_getResources_0 => UnitItemArrayFactory_jm_getResources_0
    procedure :: jm_indexOf_1 => UnitItemArrayFactory_jm_indexOf_1
  end type

  type(JRef), allocatable, save :: UnitItemArrayFactory_jcell_ITEMS(:)
  logical, save :: UnitItemArrayFactory_jset_ITEMS = .false.

contains

  function UnitItemArrayFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UnitItemArrayFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UnitItemArrayFactory)
      jresult => object
    end select
  end function

  function UnitItemArrayFactory_jstatic_ITEMS() result(jresult)
    type(JRef), allocatable :: jresult(:)
    class(CustomItemUtil), pointer :: jtemp2
    if (.not. UnitItemArrayFactory_jset_ITEMS) then
      UnitItemArrayFactory_jset_ITEMS = .true.
      jtemp2 => CustomItemUtil_jm_getInstance_0()
    UnitItemArrayFactory_jcell_ITEMS = jtemp2%f_CUSTOM_ITEM_ARRAY
    end if
    jresult = UnitItemArrayFactory_jcell_ITEMS
  end function

  subroutine UnitItemArrayFactory_jsetstatic_ITEMS(jvalue)
    type(JRef) :: jvalue(:)
    UnitItemArrayFactory_jset_ITEMS = .true.
    UnitItemArrayFactory_jcell_ITEMS = jvalue
  end subroutine

  recursive function UnitItemArrayFactory_jnew_1(j_resources) result(this)
    type(JRef) :: j_resources(:)
    class(UnitItemArrayFactory), pointer :: this
    class(BasicColorFactory), pointer :: jtemp1
    allocate(this)
    this%jclass = 'UnitItemArrayFactory'
    this%f_commonSeps => CommonSeps_jm_getInstance_0()
    jtemp1 => BasicColorFactory_jm_getInstance_0()
    this%f_basicColor => jtemp1%f_WHITE
    
        this%f_resources = j_resources
  end function

  recursive function UnitItemArrayFactory_jm_createFlagItem_2(this, j_flagResources, j_layerInterfaceFactoryInterface) result(jresult)
    class(UnitItemArrayFactory), target :: this
    class(FlagGameResources), target, optional :: j_flagResources
    class(LayerInterfaceFactoryInterface), target, optional :: j_layerInterfaceFactoryInterface
    class(ABCustomItem), pointer :: jresult
    character(len=:), allocatable :: j_name
    integer(4) :: j_index
        j_name = j_flagResources%f_NAME
        j_index = JR_indexOf(j_name, this%f_commonSeps%f_SPACE)
        if ((j_index >= 0)) then
            j_name = JR_substring(j_name, j_index)
        end if
        jresult => this%jm_createNamedFlagItem_3(j_flagResources, j_name, j_layerInterfaceFactoryInterface)
        return
  end function

  recursive function UnitItemArrayFactory_jm_createNamedFlagItem_3(this, j_flagResources, j_name, j_layerInterfaceFactoryInterface) result(jresult)
    class(UnitItemArrayFactory), target :: this
    class(FlagGameResources), target, optional :: j_flagResources
    character(len=*), intent(in) :: j_name
    class(LayerInterfaceFactoryInterface), target, optional :: j_layerInterfaceFactoryInterface
    class(ABCustomItem), pointer :: jresult
    class(ImageCache), pointer :: j_IMAGE_CACHE
    class(Image), pointer :: j_image
    class(ABCustomItem), pointer :: j_item
    class(RTSGameStrings), pointer :: jtemp3
        j_IMAGE_CACHE => GameFeatureImageCacheFactory_jm_getInstance_0()
        j_image => j_IMAGE_CACHE%jm_getWithKey_1(JR_boxString(j_flagResources%f_RESOURCE_ICON))
        jtemp3 => RTSGameStrings_jm_getInstance_0()
        j_item => LayerInterfaceFactoryImageItem_jnew_7(j_name, j_image, ImageItem_jstatic_LAYOUT_DEFAULT(), j_flagResources%f_NAME, this%f_basicColor, [JRef :: JRef(RTSLayerTextAnimation_jnew_2(jtemp3%f_DRAGGABLE, j_image))], j_layerInterfaceFactoryInterface)
        jresult => j_item
        return
  end function

  recursive function UnitItemArrayFactory_jm_getItems_0(this) result(jresult)
    class(UnitItemArrayFactory), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = UnitItemArrayFactory_jstatic_ITEMS()
        return
  end function

  recursive function UnitItemArrayFactory_jm_getResources_0(this) result(jresult)
    class(UnitItemArrayFactory), target :: this
    type(JRef), allocatable :: jresult(:)
        jresult = this%f_resources
        return
  end function

  recursive function UnitItemArrayFactory_jm_indexOf_1(this, j_basicGameResources) result(jresult)
    class(UnitItemArrayFactory), target :: this
    class(BasicGameResources), target, optional :: j_basicGameResources
    integer(4) :: jresult
    integer(4) :: j_index
        j_index = (size(this%f_resources, 1) - 1)
        do while ((j_index >= 0))
            if (JR_same(BasicGameResources_jcast(this%f_resources((j_index) + 1)%v), j_basicGameResources)) then
                jresult = j_index
                return
            end if
            j_index = j_index - 1
        end do
        jresult = (-1)
        return
  end function
end module UnitItemArrayFactory_m

