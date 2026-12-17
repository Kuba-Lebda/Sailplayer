use std::ffi::{CStr, CString};
use std::os::raw::c_char;
use std::path::Path;
use std::fs;

// Struktura trzymająca info o pliku wideo
pub struct VideoFile {
    pub path: String,
    pub name: String,
    pub duration: f64,
    pub width: u32,
    pub height: u32,
}

// Funkcja skanująca katalog z wideo
#[no_mangle]
pub extern "C" fn scan_videos(path: *const c_char) -> *mut c_char {
    unsafe {
        if path.is_null() {
            return CString::new("[]").unwrap().into_raw();
        }
        
        let c_str = CStr::from_ptr(path);
        let dir_path = match c_str.to_str() {
            Ok(s) => s,
            Err(_) => return CString::new("[]").unwrap().into_raw(),
        };
        
        let mut videos = Vec::new();
        let video_extensions = ["mp4", "mkv", "avi", "mov", "webm"];
        
        if let Ok(entries) = fs::read_dir(dir_path) {
            for entry in entries {
                if let Ok(entry) = entry {
                    let file_path = entry.path();
                    if file_path.is_file() {
                        if let Some(ext) = file_path.extension() {
                            if video_extensions.contains(&ext.to_str().unwrap_or("")) {
                                videos.push(VideoFile {
                                    path: file_path.to_string_lossy().to_string(),
                                    name: file_path.file_name()
                                        .unwrap_or_default()
                                        .to_string_lossy()
                                        .to_string(),
                                    duration: 0.0,
                                    width: 0,
                                    height: 0,
                                });
                            }
                        }
                    }
                }
            }
        }
        
        // Zwracamy JSON z listą plików
        let json = format!("[{}]", videos.iter()
            .map(|v| format!("{{\"path\":\"{}\",\"name\":\"{}\"}}", v.path, v.name))
            .collect::<Vec<_>>()
            .join(","));
        
        CString::new(json).unwrap().into_raw()
    }
}

// Funkcja zwalniająca pamięć
#[no_mangle]
pub extern "C" fn free_string(s: *mut c_char) {
    if !s.is_null() {
        unsafe {
            let _ = CString::from_raw(s);
        }
    }
}