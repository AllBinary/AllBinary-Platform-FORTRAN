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
! package org.allbinary.data.tree.dom.document
module DomDocumentFileHelper_m
  use JR_m
  use AbDataOutputStream_m
  use AbFileInputStream_m
  use DataOutputStreamFactory_m
  use StreamUtil_m
  use AbFile_m
  use Document_m
  use DomDocumentHelper_m
  implicit none

  type, extends(JObject) :: DomDocumentFileHelper
  end type


contains

  function DomDocumentFileHelper_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DomDocumentFileHelper), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DomDocumentFileHelper)
      jresult => object
    end select
  end function

  recursive function DomDocumentFileHelper_jnew_0() result(this)
    class(DomDocumentFileHelper), pointer :: this
    allocate(this)
    this%jclass = 'DomDocumentFileHelper'
        continue
  end function

  recursive function DomDocumentFileHelper_jm_createDocument_1(j_xmlFile) result(jresult)
    class(AbFile), target, optional :: j_xmlFile
    class(Document), pointer :: jresult
        continue ! try
            jresult => DomDocumentHelper_jm_create_1(AbFileInputStream_jm_createFromAbFile_1(j_xmlFile))
            return
  end function

  recursive subroutine DomDocumentFileHelper_jm_save_2(j_file, j_document)
    class(AbFile), target, optional :: j_file
    class(Document), target, optional :: j_document
    class(AbDataOutputStream), pointer :: j_dataOutputStream
    class(TransformerFactory), pointer :: j_copyTransformerFactory
    class(Transformer), pointer :: j_copyTransformer
    class(DOMSource), pointer :: j_domSource
    class(StreamResult), pointer :: j_streamResult
    class(StreamUtil), pointer :: jtemp1
    class(DataOutputStreamFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_dataOutputStream => null()
        continue ! try
            j_copyTransformerFactory => TransformerFactory_jm_newInstance_0()
            j_copyTransformer => j_copyTransformerFactory%jm_newTransformer_0()
            j_domSource => DOMSource_jnew_1(j_document)
            if (j_file%jm_isFile_0()) then
                jdiscardBoolean = j_file%jm_delete_0()
            end if
            jdiscardBoolean = j_file%jm_createNewFile_0()
            jtemp2 => DataOutputStreamFactory_jm_getInstance_0()
            j_dataOutputStream => jtemp2%jm_getInstanceForAbFile_1(j_file)
            j_streamResult => StreamResult_jnew_1(j_dataOutputStream)
            call j_copyTransformer%jm_transform_2(j_domSource, j_streamResult)
            call j_dataOutputStream%jm_flush_0()
            jtemp1 => StreamUtil_jm_getInstance_0()
            jdiscardBoolean = jtemp1%jm_close_1(j_dataOutputStream)
  end subroutine
end module DomDocumentFileHelper_m

