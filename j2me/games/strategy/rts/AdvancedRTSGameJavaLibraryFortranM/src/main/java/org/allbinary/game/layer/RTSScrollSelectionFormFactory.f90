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
module RTSScrollSelectionFormFactory_m
  use JR_m
  use ABCustomItem_m
  use PointFactory_m
  use Rectangle_m
  use BasicColorFactory_m
  use DisplayInfoSingleton_m
  use FormTypeFactory_m
  use MultipleScrollSelectionHorizontalForm_m
  use ScrollSelectionForm_m
  use CommonButtons_m
  use TouchButtonLocationHelper_m
  implicit none

  type, extends(JObject) :: RTSScrollSelectionFormFactory
  end type


contains

  function RTSScrollSelectionFormFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSScrollSelectionFormFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSScrollSelectionFormFactory)
      jresult => object
    end select
  end function

  function RTSScrollSelectionFormFactory_jnew_0() result(this)
    class(RTSScrollSelectionFormFactory), pointer :: this
    allocate(this)
    this%jclass = 'RTSScrollSelectionFormFactory'
  end function

  recursive function RTSScrollSelectionFormFactory_jm_getInstance_2(j_formLabel, j_items) result(jresult)
    character(len=*), intent(in) :: j_formLabel
    type(JRef) :: j_items(:)
    class(ScrollSelectionForm), pointer :: jresult
    class(BasicColorFactory), pointer :: j_basicColorFactory
    class(TouchButtonLocationHelper), pointer :: j_touchButtonLocationHelper
    class(DisplayInfoSingleton), pointer :: j_displayInfo
    integer(4) :: j_menuX
    integer(4) :: j_width
    class(Rectangle), pointer :: j_menuRectangle
    class(CommonButtons), pointer :: jtemp1
    class(PointFactory), pointer :: jtemp2
    class(CommonButtons), pointer :: jtemp3
    class(FormTypeFactory), pointer :: jtemp4
        j_basicColorFactory => BasicColorFactory_jm_getInstance_0()
        j_touchButtonLocationHelper => TouchButtonLocationHelper_jnew_0()
        j_displayInfo => DisplayInfoSingleton_jm_getInstance_0()
        jtemp1 => CommonButtons_jm_getInstance_0()
        j_menuX = (jtemp1%f_STANDARD_BUTTON_SIZE + j_touchButtonLocationHelper%jm_getColumnsRemainderHalf_0())
        j_width = (j_displayInfo%jm_getLastWidth_0() - ((j_menuX * 2)))
        jtemp2 => PointFactory_jm_getInstance_0()
        jtemp3 => CommonButtons_jm_getInstance_0()
        j_menuRectangle => Rectangle_jnew_3(jtemp2%jm_createXY_2(j_menuX, 16), j_width, jtemp3%f_STANDARD_BUTTON_SIZE)
        jtemp4 => FormTypeFactory_jm_getInstance_0()
        jresult => MultipleScrollSelectionHorizontalForm_jm_createForm_7(j_formLabel, j_items, j_menuRectangle, jtemp4%f_HORIZONTAL_FORM, 0, j_basicColorFactory%f_BLACK, j_basicColorFactory%f_WHITE)
        return
  end function
end module RTSScrollSelectionFormFactory_m

