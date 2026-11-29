!
! AllBinary Open License Version 1
! Copyright (c) 2022 AllBinary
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
module AbXslHelper_m
  use JR_m
  use ByteArrayOutputStream_m
  use AbFile_m
  use AbPath_m
  use XslHelper_m
  use OutputStream_m
  implicit none

  type, extends(JObject) :: AbXslHelper
  contains
    procedure :: jm_translate_2 => AbXslHelper_jm_translate_2
    procedure :: jm_translate_2b => AbXslHelper_jm_translate_2b
    procedure :: jm_translate_2c => AbXslHelper_jm_translate_2c
  end type

  class(AbXslHelper), pointer, save :: AbXslHelper_jcell_instance => null()
  logical, save :: AbXslHelper_jset_instance = .false.

contains

  function AbXslHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbXslHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbXslHelper)
      jresult => object
    end select
  end function

  function AbXslHelper_jstatic_instance() result(jresult)
    class(AbXslHelper), pointer :: jresult
    if (.not. AbXslHelper_jset_instance) then
      AbXslHelper_jset_instance = .true.
      AbXslHelper_jcell_instance => AbXslHelper_jnew_0()
    end if
    jresult => AbXslHelper_jcell_instance
  end function

  subroutine AbXslHelper_jsetstatic_instance(jvalue)
    class(AbXslHelper), target, optional :: jvalue
    AbXslHelper_jset_instance = .true.
    if (present(jvalue)) then
      AbXslHelper_jcell_instance => jvalue
    else
      AbXslHelper_jcell_instance => null()
    end if
  end subroutine

  function AbXslHelper_jnew_0() result(this)
    class(AbXslHelper), pointer :: this
    allocate(this)
    this%jclass = 'AbXslHelper'
  end function

  recursive function AbXslHelper_jm_getInstance_0() result(jresult)
    class(AbXslHelper), pointer :: jresult
        jresult => AbXslHelper_jstatic_instance()
        return
  end function

  recursive function AbXslHelper_jm_translate_2(this, j_xslFile, j_xmlFile) result(jresult)
    class(AbXslHelper), target :: this
    class(AbFile), target, optional :: j_xslFile
    class(AbFile), target, optional :: j_xmlFile
    character(len=:), allocatable :: jresult
        jresult = this%jm_translate_2c(j_xslFile%jm_getAbsolutePath_0(), j_xmlFile%jm_getAbsolutePath_0())
        return
  end function

  recursive function AbXslHelper_jm_translate_2b(this, j_xslPath, j_xmlPath) result(jresult)
    class(AbXslHelper), target :: this
    class(AbPath), target, optional :: j_xslPath
    class(AbPath), target, optional :: j_xmlPath
    character(len=:), allocatable :: jresult
        jresult = this%jm_translate_2c(j_xslPath%jm_getPath_0(), j_xmlPath%jm_getPath_0())
        return
  end function

  recursive function AbXslHelper_jm_translate_2c(this, j_xsltFilePath, j_xmlFilePath) result(jresult)
    class(AbXslHelper), target :: this
    character(len=*), intent(in) :: j_xsltFilePath
    character(len=*), intent(in) :: j_xmlFilePath
    character(len=:), allocatable :: jresult
    class(ByteArrayOutputStream), pointer :: j_outputStream
    class(OutputStream), pointer :: jtemp1
    class(XslHelper), pointer :: jtemp2
        continue ! try
            j_outputStream => ByteArrayOutputStream_jnew_0()
            jtemp2 => XslHelper_jm_getInstance_0()
            jtemp1 => jtemp2%jm_translate_3(StreamSource_jnew_1(j_xsltFilePath), StreamSource_jnew_1(j_xmlFilePath), StreamResult_jnew_1(j_outputStream))
            jresult = jtemp1%jm_toString_0()
            return
  end function
end module AbXslHelper_m

