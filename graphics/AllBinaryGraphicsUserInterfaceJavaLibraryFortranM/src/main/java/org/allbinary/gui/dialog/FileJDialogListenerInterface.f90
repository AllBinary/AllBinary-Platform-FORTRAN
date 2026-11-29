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
module FileJDialogListenerInterface_m
  use JR_m
  use File_m
  implicit none

  type, extends(JObject) :: FileJDialogListenerInterface
  contains
    procedure :: jm_onFiles_1 => FileJDialogListenerInterface_jm_onFiles_1
  end type


contains

  function FileJDialogListenerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileJDialogListenerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileJDialogListenerInterface)
      jresult => object
    end select
  end function

  function FileJDialogListenerInterface_jnew_0() result(this)
    class(FileJDialogListenerInterface), pointer :: this
    allocate(this)
    this%jclass = 'FileJDialogListenerInterface'
  end function

  recursive subroutine FileJDialogListenerInterface_jm_onFiles_1(this, j_files)
    class(FileJDialogListenerInterface), target :: this
    type(JRef) :: j_files(:)
    error stop 'AbstractMethodError: FileJDialogListenerInterface.onFiles'
  end subroutine
end module FileJDialogListenerInterface_m

