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
module SimpleTransform_m
  use JR_m
  use StringBufferInputStream_m
  use DomDocumentHelper_m
  use XmlDocumentHelper_m
  use AbFileLocalInputStream_m
  use AbFile_m
  use AbPath_m
  use Document_m
  use XslHelper_m
  implicit none

  type, extends(JObject) :: SimpleTransform
    class(AbPath), pointer :: f_xsltFilePath => null()
    class(AbPath), pointer :: f_dataFilePath => null()
  contains
    procedure :: jm_transform_0 => SimpleTransform_jm_transform_0
  end type


contains

  function SimpleTransform_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(SimpleTransform), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (SimpleTransform)
      jresult => object
    end select
  end function

  recursive function SimpleTransform_jnew_2(j_xsltFilePath, j_dataFilePath) result(this)
    class(AbPath), target, optional :: j_xsltFilePath
    class(AbPath), target, optional :: j_dataFilePath
    class(SimpleTransform), pointer :: this
    allocate(this)
    this%jclass = 'SimpleTransform'
    
    
        this%f_xsltFilePath => j_xsltFilePath
        this%f_dataFilePath => j_dataFilePath
  end function

  recursive function SimpleTransform_jm_transform_0(this) result(jresult)
    class(SimpleTransform), target :: this
    character(len=:), allocatable :: jresult
    class(AbFileLocalInputStream), pointer :: j_inputStream
    class(Document), pointer :: j_document
    character(len=:), allocatable :: j_result
    class(XslHelper), pointer :: jtemp1
        j_inputStream => AbFileLocalInputStream_jnew_1(AbFile_jm_createAbFileFromAbPath_1(this%f_xsltFilePath))
        j_document => DomDocumentHelper_jm_create_1(AbFileLocalInputStream_jnew_1(AbFile_jm_createAbFileFromAbPath_1(this%f_dataFilePath)))
        jtemp1 => XslHelper_jm_getInstance_0()
        j_result = jtemp1%jm_translate_2(StreamSource_jnew_1(j_inputStream), StreamSource_jnew_1(StringBufferInputStream_jnew_1(XmlDocumentHelper_jm_toString_1(j_document))))
        jresult = j_result
        return
  end function
end module SimpleTransform_m

