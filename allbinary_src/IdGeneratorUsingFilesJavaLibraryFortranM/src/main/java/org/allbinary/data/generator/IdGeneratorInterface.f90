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
! package org.allbinary.data.generator
module IdGeneratorInterface_m
  use JR_m
  use IOException_m
  implicit none

  type, extends(JObject) :: IdGeneratorInterface
  contains
    procedure :: jm_getNext_0 => IdGeneratorInterface_jm_getNext_0
  end type


contains

  function IdGeneratorInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IdGeneratorInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IdGeneratorInterface)
      jresult => object
    end select
  end function

  function IdGeneratorInterface_jnew_0() result(this)
    class(IdGeneratorInterface), pointer :: this
    allocate(this)
    this%jclass = 'IdGeneratorInterface'
  end function

  recursive function IdGeneratorInterface_jm_getNext_0(this) result(jresult)
    class(IdGeneratorInterface), target :: this
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: IdGeneratorInterface.getNext'
  end function
end module IdGeneratorInterface_m

