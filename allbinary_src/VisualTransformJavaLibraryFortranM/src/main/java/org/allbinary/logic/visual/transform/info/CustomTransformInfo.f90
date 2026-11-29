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
! package org.allbinary.logic.visual.transform.info
module CustomTransformInfo_m
  use JR_m
  use TransformInfo_m
  use TransformInfoInterface_m
  implicit none

  type, extends(TransformInfo) :: CustomTransformInfo
  end type

  ! CustomTransformInfo used as a TransformInfoInterface
  type, extends(TransformInfoInterface) :: CustomTransformInfo_jas_TransformInfoInterface
    class(CustomTransformInfo), pointer :: jtarget => null()
  end type


contains

  function CustomTransformInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CustomTransformInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CustomTransformInfo)
      jresult => object
    class is (CustomTransformInfo_jas_TransformInfoInterface)
      jresult => object%jtarget
    end select
  end function

  function CustomTransformInfo_jas_TransformInfoInterface_jnew(object) result(jresult)
    class(CustomTransformInfo), target :: object
    class(CustomTransformInfo_jas_TransformInfoInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'CustomTransformInfo'
    jresult%jtarget => object
  end function

  recursive function CustomTransformInfo_jnew_8(j_outputTypeName, j_inputOutputTypeName, j_inputOutputTypeFile, j_name, j_objectFileName, j_objectConfigFileName, j_templateFileName, j_dataFileName) result(this)
    character(len=*), intent(in) :: j_outputTypeName
    character(len=*), intent(in) :: j_inputOutputTypeName
    character(len=*), intent(in) :: j_inputOutputTypeFile
    character(len=*), intent(in) :: j_name
    character(len=*), intent(in) :: j_objectFileName
    character(len=*), intent(in) :: j_objectConfigFileName
    character(len=*), intent(in) :: j_templateFileName
    character(len=*), intent(in) :: j_dataFileName
    class(CustomTransformInfo), pointer :: this
    allocate(this)
    this%jclass = 'CustomTransformInfo'
        continue
  end function
end module CustomTransformInfo_m

function CustomTransformInfo_jnew_8_jext(p1, p2, p3, p4, p5, p6, p7, p8) result(this)
  use CustomTransformInfo_m, only: JObject, CustomTransformInfo_jnew_8
  implicit none
      character(len=*), intent(in) :: p1
      character(len=*), intent(in) :: p2
      character(len=*), intent(in) :: p3
      character(len=*), intent(in) :: p4
      character(len=*), intent(in) :: p5
      character(len=*), intent(in) :: p6
      character(len=*), intent(in) :: p7
      character(len=*), intent(in) :: p8
  class(JObject), pointer :: this
  this => CustomTransformInfo_jnew_8(p1, p2, p3, p4, p5, p6, p7, p8)
end function

