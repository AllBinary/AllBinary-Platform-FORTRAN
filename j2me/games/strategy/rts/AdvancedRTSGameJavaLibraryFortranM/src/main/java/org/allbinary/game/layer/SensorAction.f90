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
module SensorAction_m
  use JR_m
  implicit none

  type, extends(JObject) :: SensorAction
    character(len=:), allocatable :: f_name
  end type


contains

  function SensorAction_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SensorAction), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SensorAction)
      jresult => object
    end select
  end function

  recursive function SensorAction_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(SensorAction), pointer :: this
    allocate(this)
    this%jclass = 'SensorAction'
    this%f_name = ''
    
        this%f_name = j_name
  end function
end module SensorAction_m

