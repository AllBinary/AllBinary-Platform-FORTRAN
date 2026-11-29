! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer.item
module LayerInterfaceFactoryImageItem_m
  use JR_m
  use Graphics_m
  use Image_m
  use ABCustomImageItem_m
  use Animation_m
  use BasicColor_m
  use LayerInterfaceFactoryInterface_m
  implicit none

  type, extends(ABCustomImageItem) :: LayerInterfaceFactoryImageItem
    type(JRef), allocatable :: f_animationArray(:)
    class(LayerInterfaceFactoryInterface), pointer :: f_layerInterfaceFactoryInterface => null()
  contains
    procedure :: jm_getLayerInterfaceFactoryInterface_0 => LayerInterfaceFactoryImageItem_jm_getLayerInterfaceFac_89e51215
    procedure :: jm_paintXY_3 => LayerInterfaceFactoryImageItem_jm_paintXY_3
  end type


contains

  function LayerInterfaceFactoryImageItem_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LayerInterfaceFactoryImageItem), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LayerInterfaceFactoryImageItem)
      jresult => object
    end select
  end function

  recursive function LayerInterfaceFactoryImageItem_jnew_7(j_label, j_img, j_layout, j_altText, j_basicColor, j_animationArray, j_layerInterfaceFactoryInterface) result(this)
    character(len=*), intent(in) :: j_label
    class(Image), target, optional :: j_img
    integer(4), value :: j_layout
    character(len=*), intent(in) :: j_altText
    class(BasicColor), target, optional :: j_basicColor
    type(JRef) :: j_animationArray(:)
    class(LayerInterfaceFactoryInterface), target, optional :: j_layerInterfaceFactoryInterface
    class(LayerInterfaceFactoryImageItem), pointer :: this
    allocate(this)
    this%jclass = 'LayerInterfaceFactoryImageItem'
    
    
        continue ! super()
        this%f_animationArray = j_animationArray
        this%f_layerInterfaceFactoryInterface => j_layerInterfaceFactoryInterface
  end function

  recursive function LayerInterfaceFactoryImageItem_jm_getLayerInterfaceFac_89e51215(this) result(jresult)
    class(LayerInterfaceFactoryImageItem), target :: this
    class(LayerInterfaceFactoryInterface), pointer :: jresult
        jresult => this%f_layerInterfaceFactoryInterface
        return
  end function

  recursive subroutine LayerInterfaceFactoryImageItem_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(LayerInterfaceFactoryImageItem), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4) :: j_index
    integer(4) :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ABCustomImageItem%jm_paintXY_3(j_graphics, j_x, j_y)
        j_index = size(this%f_animationArray, 1)
        do
            j_index = j_index - 1
        jtemp1 = j_index
            if (.not. ((jtemp1 >= 0))) exit
            associate (jstaticref1 => Animation_jcast(this%f_animationArray((j_index) + 1)%v))
            call jstaticref1%jm_paintXY_3(j_graphics, j_x, j_y)
            end associate
        end do
  end subroutine
end module LayerInterfaceFactoryImageItem_m

