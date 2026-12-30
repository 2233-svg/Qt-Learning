set(pdfBin "${PDF_ROOT}/Library/bin")
file(GLOB pdfLibraries "${pdfBin}/*.dll")
file(MAKE_DIRECTORY "${PDF_STAGE}/bin")
file(COPY ${pdfLibraries} "${pdfBin}/pdfinfo.exe" "${pdfBin}/pdftotext.exe" "${pdfBin}/pdftoppm.exe" "${pdfBin}/pdfimages.exe"
    DESTINATION "${PDF_STAGE}/bin")
file(COPY "${PDF_ROOT}/share/poppler" DESTINATION "${PDF_STAGE}/share")
file(COPY "${CMAKE_CURRENT_LIST_DIR}/pdf-runtime-notice.txt" DESTINATION "${PDF_STAGE}")
file(TOUCH "${PDF_STAGE}/.prepared")
