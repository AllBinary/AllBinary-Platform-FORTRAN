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
! package org.allbinary.game.layer
module PlayerOwnedRTSLayers_m
  use JR_m
  use StringMaker_m
  use BasicArrayList_m
  use BasicArrayListD_m
  implicit none

  type, extends(JObject) :: PlayerOwnedRTSLayers
    class(BasicArrayList), pointer :: f_rtsLayerList => null()
  contains
    procedure :: jm_toString_0 => PlayerOwnedRTSLayers_jm_toString_0
  end type


contains

  function PlayerOwnedRTSLayers_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PlayerOwnedRTSLayers), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PlayerOwnedRTSLayers)
      jresult => object
    end select
  end function

  function PlayerOwnedRTSLayers_jnew_0() result(this)
    class(PlayerOwnedRTSLayers), pointer :: this
    allocate(this)
    this%jclass = 'PlayerOwnedRTSLayers'
    this%f_rtsLayerList => BasicArrayListD_jnew_0()
  end function

  recursive function PlayerOwnedRTSLayers_jm_toString_0(this) result(jresult)
    class(PlayerOwnedRTSLayers), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('All: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%f_rtsLayerList%jm_size_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module PlayerOwnedRTSLayers_m

