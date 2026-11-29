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
! package org.allbinary.logic.visual.transform
module BasicTransformerInterface_m
  use JR_m
  use InputStream_m
  use CompositeTransformInfoInterface_m
  implicit none

  type, extends(CompositeTransformInfoInterface) :: BasicTransformerInterface
  contains
    procedure :: jm_setInputStream_1 => BasicTransformerInterface_jm_setInputStream_1
    procedure :: jm_setURIResolver_1 => BasicTransformerInterface_jm_setURIResolver_1
    procedure :: jm_getStreamSource_0 => BasicTransformerInterface_jm_getStreamSource_0
    procedure :: jm_getInputStream_0 => BasicTransformerInterface_jm_getInputStream_0
    procedure :: jm_getURIResolver_0 => BasicTransformerInterface_jm_getURIResolver_0
    procedure :: jm_translate_1 => BasicTransformerInterface_jm_translate_1
  end type


contains

  function BasicTransformerInterface_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicTransformerInterface), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicTransformerInterface)
      jresult => object
    end select
  end function

  function BasicTransformerInterface_jnew_0() result(this)
    class(BasicTransformerInterface), pointer :: this
    allocate(this)
    this%jclass = 'BasicTransformerInterface'
  end function

  recursive subroutine BasicTransformerInterface_jm_setInputStream_1(this, j_inputStream)
    class(BasicTransformerInterface), target :: this
    class(InputStream), target, optional :: j_inputStream
    error stop 'AbstractMethodError: BasicTransformerInterface.setInputStream'
  end subroutine

  recursive subroutine BasicTransformerInterface_jm_setURIResolver_1(this, j_uriResolver)
    class(BasicTransformerInterface), target :: this
    class(URIResolver), target, optional :: j_uriResolver
    error stop 'AbstractMethodError: BasicTransformerInterface.setURIResolver'
  end subroutine

  recursive function BasicTransformerInterface_jm_getStreamSource_0(this) result(jresult)
    class(BasicTransformerInterface), target :: this
    class(StreamSource), pointer :: jresult
    error stop 'AbstractMethodError: BasicTransformerInterface.getStreamSource'
  end function

  recursive function BasicTransformerInterface_jm_getInputStream_0(this) result(jresult)
    class(BasicTransformerInterface), target :: this
    class(InputStream), pointer :: jresult
    error stop 'AbstractMethodError: BasicTransformerInterface.getInputStream'
  end function

  recursive function BasicTransformerInterface_jm_getURIResolver_0(this) result(jresult)
    class(BasicTransformerInterface), target :: this
    class(URIResolver), pointer :: jresult
    error stop 'AbstractMethodError: BasicTransformerInterface.getURIResolver'
  end function

  recursive function BasicTransformerInterface_jm_translate_1(this, j_xmlDocumentStr) result(jresult)
    class(BasicTransformerInterface), target :: this
    character(len=*), intent(in) :: j_xmlDocumentStr
    character(len=:), allocatable :: jresult
    error stop 'AbstractMethodError: BasicTransformerInterface.translate'
  end function
end module BasicTransformerInterface_m

