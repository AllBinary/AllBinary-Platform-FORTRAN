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
! package org.allbinary.logic.communication.http.file.upload
module AbFileUpload_m
  use JR_m
  use IOException_m
  use FileItemFactory_m
  use FileItemIterator_m
  use FileUpload_m
  use FileUploadException_m
  use ServletRequestContext_m
  implicit none

  type, extends(FileUpload) :: AbFileUpload
  contains
    procedure :: jm_getItemIterator_1 => AbFileUpload_jm_getItemIterator_1
  end type


contains

  function AbFileUpload_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbFileUpload), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbFileUpload)
      jresult => object
    end select
  end function

  recursive function AbFileUpload_jnew_1(j_fileItemFactory) result(this)
    class(FileItemFactory), target, optional :: j_fileItemFactory
    class(AbFileUpload), pointer :: this
    allocate(this)
    this%jclass = 'AbFileUpload'
        continue ! super()
  end function

  recursive function AbFileUpload_jm_getItemIterator_1(this, j_request) result(jresult)
    class(AbFileUpload), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(FileItemIterator), pointer :: jresult
        jresult => this%FileUpload%jm_getItemIterator_1(ServletRequestContext_jnew_1(j_request))
        return
  end function
end module AbFileUpload_m

