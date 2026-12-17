// Na razie szkielet - zwraca listę plików wideo
use std::fs;
use std::path::Path;

#[no_mangle]
pub extern "C" fn scan_videos(path: *const std::os::raw::c_char) -> *mut std::os::raw::c_char {
    // Tu będzie logika skanowania
    // Na razie zwracamy pustą listę
    std::ptr::null_mut()
}