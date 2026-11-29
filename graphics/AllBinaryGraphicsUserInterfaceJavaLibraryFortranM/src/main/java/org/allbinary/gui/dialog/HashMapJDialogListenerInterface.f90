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
! package org.allbinary.gui.dialog
module HashMapJDialogListenerInterface_m
  use JR_m
  use HashMap_m
  implicit none

  type, extends(JObject) :: HashMapJDialogListenerInterface
  contains
    procedure :: jm_onHashMap_1 => HashMapJDialogListenerInterface_jm_onHashMap_1
  end type


contains

  function HashMapJDialogListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HashMapJDialogListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HashMapJDialogListenerInterface)
      jresult => object
    end select
  end function

  function HashMapJDialogListenerInterface_jnew_0() result(this)
    class(HashMapJDialogListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'HashMapJDialogListenerInterface'
  end function

  recursive subroutine HashMapJDialogListenerInterface_jm_onHashMap_1(this, j_hashMap)
    class(HashMapJDialogListenerInterface), target :: this
    class(HashMap), target, optional :: j_hashMap
    error stop 'AbstractMethodError: HashMapJDialogListenerInterface.onHashMap'
  end subroutine
end module HashMapJDialogListenerInterface_m

