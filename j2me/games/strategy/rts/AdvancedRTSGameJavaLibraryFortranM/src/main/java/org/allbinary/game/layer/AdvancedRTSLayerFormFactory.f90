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
! package org.allbinary.game.layer
module AdvancedRTSLayerFormFactory_m
  use JR_m
  use RTSLayerFormFactory_m
  use ABCustomItem_m
  use CommonStrings_m
  use LogUtil_m
  use ScrollSelectionForm_m
  use ItemArraySingletonFactoryInterface_m
  use RTSScrollSelectionFormFactory_m
  use RTSLayer_m
  implicit none

  type, extends(RTSLayerFormFactory) :: AdvancedRTSLayerFormFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(ScrollSelectionForm), pointer :: f_scrollSelectionForm => null()
  contains
    procedure :: jm_getInstance_1 => AdvancedRTSLayerFormFactory_jm_getInstance_1
  end type


contains

  function AdvancedRTSLayerFormFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AdvancedRTSLayerFormFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AdvancedRTSLayerFormFactory)
      jresult => object
    end select
  end function

  recursive function AdvancedRTSLayerFormFactory_jnew_2(j_label, j_itemArrayFactoryInterface) result(this)
    character(len=*), intent(in) :: j_label
    class(ItemArraySingletonFactoryInterface), target, optional :: j_itemArrayFactoryInterface
    class(AdvancedRTSLayerFormFactory), pointer :: this
    class(ScrollSelectionForm), pointer :: j_scrollSelectionForm
    type(JRef), allocatable :: j_items(:)
    class(CommonStrings), pointer :: j_commonStrings
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AdvancedRTSLayerFormFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        j_scrollSelectionForm => ScrollSelectionForm_jm_getNullScrollSelectionForm_0()
        continue ! try
            j_items = j_itemArrayFactoryInterface%jm_getItems_0()
            j_scrollSelectionForm => RTSScrollSelectionFormFactory_jm_getInstance_2(j_label, j_items)
        this%f_scrollSelectionForm => j_scrollSelectionForm
  end function

  recursive function AdvancedRTSLayerFormFactory_jm_getInstance_1(this, j_rtsLayer) result(jresult)
    class(AdvancedRTSLayerFormFactory), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(ScrollSelectionForm), pointer :: jresult
        jresult => this%f_scrollSelectionForm
        return
  end function
end module AdvancedRTSLayerFormFactory_m

