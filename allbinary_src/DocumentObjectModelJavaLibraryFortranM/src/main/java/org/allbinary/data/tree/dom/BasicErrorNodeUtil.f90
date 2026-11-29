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
! package org.allbinary.data.tree.dom
module BasicErrorNodeUtil_m
  use JR_m
  use ErrorData_m
  use Document_m
  use Node_m
  use ModDomHelper_m
  implicit none

  type, extends(JObject) :: BasicErrorNodeUtil
  end type


contains

  function BasicErrorNodeUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicErrorNodeUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicErrorNodeUtil)
      jresult => object
    end select
  end function

  recursive function BasicErrorNodeUtil_jnew_0() result(this)
    class(BasicErrorNodeUtil), pointer :: this
    allocate(this)
    this%jclass = 'BasicErrorNodeUtil'
        continue
  end function

  recursive function BasicErrorNodeUtil_jm_get_2(j_document, j_errorText) result(jresult)
    class(Document), target, optional :: j_document
    character(len=*), intent(in) :: j_errorText
    class(Node), pointer :: jresult
    class(Node), pointer :: j_node
    class(ErrorData), pointer :: jtemp1
    class(ErrorData), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jtemp1 => ErrorData_jm_getInstance_0()
            j_node => j_document%jm_createElement_1(jtemp1%f_NAME)
            jtemp2 => ErrorData_jm_getInstance_0()
            call j_node%jm_appendChild_1(ModDomHelper_jm_createNameValueNodes_3(j_document, jtemp2%f_TEXT, j_errorText))
            jresult => j_node
            return
  end function
end module BasicErrorNodeUtil_m

