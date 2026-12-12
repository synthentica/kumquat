# Kumquat corpus

**231 of 238 conversions pass (97.1 %)**, judged by ffprobe, FFmpeg SSIM, sips, qpdf, veraPDF and LibreOffice. 1 more were skipped and are listed below with the reason.

Tools: ffmpeg yes, ffprobe yes, qpdf yes, sips yes, soffice yes, verapdf yes

| Category | Pass | Total |
| --- | ---: | ---: |
| archive | 7 | 8 |
| audio | 35 | 35 |
| heic | 11 | 12 |
| image | 51 | 53 |
| iphone-video | 18 | 18 |
| office | 41 | 41 |
| other | 1 | 1 |
| pdf | 34 | 34 |
| vfr | 3 | 3 |
| video | 30 | 33 |

## Not passing

| File | Target | Verdict | Why | ms |
| --- | --- | --- | --- | ---: |
| heic-iphone13pro-hdr-gainmap | avif | fail | not-offered |  |
| webm-av1 | mp4 | fail | error: webm-av1.webm: ffmpeg: IOServiceMatchingfailed for: AppleM2ScalerParavirtDriver | 871 |
| webm-av1 | gif | fail | error: webm-av1.webm: ffmpeg: [out#0/gif @ 0x600003a50540] Error writing trailer: Invalid argument | 138 |
| asf-wmv-msmpeg4-wma | mp4 | fail | asf-wmv-msmpeg4-wma.mp4: SSIM 0.847 < 0.90 | 652 |
| pptx-google-slides-export | key | skipped | no app on this Mac writes Keynote |  |
| rar3-unicode-names | extract | fail | error: rar3-unicode-names.rar: tar: tar: Error exit delayed from previous errors. | 27 |
| png-16bit-hdr-room | avif | fail | not-offered |  |
| psd-cmyk-spot-channels | png | fail | psd-cmyk-spot-channels.png: SSIM 0.424 < 0.95 | 110 |

## Every conversion

| File | Target | Verdict | ms | Notes |
| --- | --- | --- | ---: | --- |
| heic-iphone13pro-hdr-gainmap | jpeg | pass | 263 | SSIM 0.998 |
| heic-iphone13pro-hdr-gainmap | png | pass | 959 | SSIM 1.000 |
| heic-iphone13pro-hdr-gainmap | avif | fail |  |  |
| heic-iphone13pro-hdr-gainmap | tiff | pass | 223 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | jpeg | pass | 191 | SSIM 0.999 |
| heic-iphone11pro-livephoto-still | png | pass | 2590 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | tiff | pass | 1390 | SSIM 1.000 |
| heic-iphone11pro-livephoto-still | pdf | pass | 3650 | PDF/A not claimed |
| heic-iphone8-ios11 | jpeg | pass | 82 | SSIM 0.999 |
| heic-iphone8-ios11 | png | pass | 2381 | SSIM 1.000 |
| heic-visionpro-spatial-stereo | jpeg | pass | 253 | SSIM 0.999 |
| heic-visionpro-spatial-stereo | png | pass | 1044 | SSIM 1.000 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | mp4 | pass | 338 | SSIM 1.000 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | hevc | pass | 7885 | SSIM 0.995 |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | gif | pass | 60693 |  |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | mp3 | pass | 600 |  |
| mov-iphone12pro-hevc-hlg-dolbyvision-8.4 | m4a | pass | 32 |  |
| mov-iphone14pro-livephoto-video | mp4 | pass | 170 | SSIM 1.000 |
| mov-iphone14pro-livephoto-video | gif | pass | 4596 |  |
| mov-iphone14pro-livephoto-video | snapshot | pass | 279 |  |
| mov-iphoneX-h264-rotated-vfr | mp4 | pass | 151 | SSIM 1.000 |
| mov-iphoneX-h264-rotated-vfr | gif | pass | 6583 |  |
| mov-iphoneX-h264-rotated-vfr | m4a | pass | 386 |  |
| mp4-dolbyvision-profile8.1 | mov | pass | 68 | SSIM 1.000 |
| mp4-dolbyvision-profile8.1 | hevc | pass | 68 | SSIM 1.000 |
| mp4-dolbyvision-profile8.1 | gif | pass | 3200 |  |
| mp4-dolbyvision-profile5 | mov | pass | 63 | SSIM 1.000 |
| mp4-dolbyvision-profile5 | hevc | pass | 1116 | SSIM 0.991 |
| mp4-hevc-hdr10-pq | mov | pass | 56 | SSIM 1.000 |
| mp4-hevc-hdr10-pq | webm | pass | 6753 | SSIM 0.951 |
| mp4-obs-screen-recording-vfr | mov | pass | 395 | SSIM 1.000 |
| mp4-obs-screen-recording-vfr | gif | pass | 4889 |  |
| mp4-obs-screen-recording-vfr | m4a | pass | 104 |  |
| mkv-multi-audio-8-subtitles | mp4 | pass | 1605 | SSIM 1.000 |
| mkv-multi-audio-8-subtitles | mov | pass | 1616 | SSIM 1.000 |
| mkv-multi-audio-8-subtitles | m4a | pass | 1521 |  |
| webm-vp9-720p | mp4 | pass | 3020 | SSIM 0.951 |
| webm-vp9-720p | gif | pass | 2562 |  |
| webm-av1 | mp4 | fail | 871 |  |
| webm-av1 | gif | fail | 138 |  |
| webm-multitrack-3video-2audio | mp4 | pass | 3561 | SSIM 1.000 |
| avi-canon-mjpeg-pcm | mp4 | pass | 691 | SSIM 0.980 |
| avi-canon-mjpeg-pcm | gif | pass | 2224 |  |
| avi-canon-mjpeg-pcm | m4a | pass | 302 |  |
| avi-mpeg4-asp-ac3 | mp4 | pass | 599 | SSIM 0.980 |
| avi-mpeg4-asp-ac3 | m4a | pass | 201 |  |
| asf-wmv-msmpeg4-wma | mp4 | fail | 652 | SSIM 0.847 |
| asf-wmv-msmpeg4-wma | m4a | pass | 64 |  |
| asf-wmv-msmpeg4-wma | mp3 | pass | 67 |  |
| mkv-wmv2-vorbis | mp4 | pass | 604 | SSIM 0.954 |
| mkv-wmv2-vorbis | m4a | pass | 252 |  |
| mp4-h264-high10 | mov | pass | 67 | SSIM 1.000 |
| mp4-android-rotated-90 | mov | pass | 67 | SSIM 1.000 |
| mp4-android-rotated-90 | gif | pass | 3427 |  |
| mp4-hevc-no-audio | mov | pass | 46 | SSIM 1.000 |
| mp4-hevc-no-audio | gif | pass | 2890 |  |
| mp4-2video-2audio | mov | pass | 250 | SSIM 1.000 |
| mp4-2video-2audio | m4a | pass | 255 |  |
| mp3-id3-png-cover | m4a | pass | 33 |  |
| mp3-id3-png-cover | wav | pass | 36 |  |
| mp3-id3-png-cover | flac | pass | 35 |  |
| mp3-id3-png-cover | ogg | pass | 69 |  |
| flac-24bit-96khz | alac | pass | 172 |  |
| flac-24bit-96khz | wav | pass | 71 |  |
| flac-24bit-96khz | mp3 | pass | 124 |  |
| flac-24bit-96khz | m4a | pass | 131 |  |
| flac-6ch-5.1 | m4a | pass | 159 |  |
| flac-6ch-5.1 | alac | pass | 139 |  |
| flac-6ch-5.1 | wav | pass | 35 |  |
| flac-6ch-5.1 | mp3 | pass | 190 |  |
| flac-8ch-7.1 | m4a | pass | 101 |  |
| flac-8ch-7.1 | wav | pass | 31 |  |
| ogg-vorbis-mono | mp3 | pass | 52 |  |
| ogg-vorbis-mono | m4a | pass | 133 |  |
| ogg-vorbis-mono | wav | pass | 205 |  |
| opus-stereo | mp3 | pass | 63 |  |
| opus-stereo | m4a | pass | 182 |  |
| opus-stereo | wav | pass | 61 |  |
| wma-v2 | mp3 | pass | 52 |  |
| wma-v2 | m4a | pass | 61 |  |
| wma-v2 | wav | pass | 105 |  |
| caf-alac | m4a | pass | 36 |  |
| caf-alac | flac | pass | 36 |  |
| caf-alac | wav | pass | 35 |  |
| caf-alac | mp3 | pass | 33 |  |
| pdf-progit-501-pages | png | pass | 100658 |  |
| pdf-progit-501-pages | jpeg | pass | 16943 |  |
| pdf-progit-501-pages | txt | pass | 12340 |  |
| pdf-progit-501-pages | docx | pass | 21187 |  |
| pdf-password-libreoffice | png | pass | 116 |  |
| pdf-password-libreoffice | txt | pass | 91 |  |
| pdf-password-libreoffice | docx | pass | 101 |  |
| pdf-scanned-gutenberg-page | png | pass | 384 |  |
| pdf-scanned-gutenberg-page | jpeg | pass | 99 |  |
| pdf-scanned-gutenberg-page | txt | pass | 4422 |  |
| pdf-scanned-gutenberg-page | docx | pass | 4879 |  |
| pdf-scanned-rotated-4pages | png | pass | 1559 |  |
| pdf-scanned-rotated-4pages | txt | pass | 47413 |  |
| pdf-acroform-irs-1040 | png | pass | 460 |  |
| pdf-acroform-irs-1040 | txt | pass | 138 |  |
| pdf-xfa-dynamic-form | png | pass | 33 |  |
| pdf-xfa-dynamic-form | txt | pass | 32 |  |
| pdf-a1b-ghostscript | png | pass | 291 |  |
| pdf-a1b-ghostscript | txt | pass | 34 |  |
| pdf-a2b-verapdf-pass | png | pass | 171 |  |
| pptx-google-slides-export | pdf | pass | 222 | PDF/A not claimed |
| pptx-google-slides-export | png | pass | 304 |  |
| pptx-google-slides-export | key | skipped |  |  |
| pptx-powerpoint-charts-tables-groups | pdf | pass | 1097 | PDF/A not claimed |
| pptx-powerpoint-charts-tables-groups | png | pass | 3521 |  |
| pptx-powerpoint-charts-tables-groups | odp | pass | 8164 |  |
| xls-biff8-real-world | xlsx | pass | 254 |  |
| xls-biff8-real-world | pdf | pass | 499 | PDF/A not claimed |
| xls-biff8-real-world | csv | pass | 175 |  |
| xls-biff8-real-world | ods | pass | 114 |  |
| xlsx-formulas-merges-charts | pdf | pass | 52 | PDF/A not claimed |
| xlsx-formulas-merges-charts | csv | pass | 244 |  |
| xlsx-formulas-merges-charts | ods | pass | 308 |  |
| xlsx-50000-merged-cells | pdf | pass | 818 | PDF/A not claimed |
| xlsx-50000-merged-cells | csv | pass | 766 |  |
| docx-images-in-tables | pdf | pass | 386 | PDF/A not claimed |
| docx-images-in-tables | odt | pass | 2183 |  |
| docx-images-in-tables | txt | pass | 165 |  |
| docx-images-in-tables | html | pass | 32 |  |
| docx-chartex | pdf | pass | 49 | PDF/A not claimed |
| docx-chartex | odt | pass | 1914 |  |
| docx-truncated-zip | pdf | pass | 74 |  |
| docx-truncated-zip | txt | pass | 166 |  |
| odt-text-document | pdf | pass | 199 | PDF/A not claimed |
| odt-text-document | docx | pass | 41 |  |
| odt-text-document | txt | pass | 39 |  |
| ods-table-with-title | xlsx | pass | 51 |  |
| ods-table-with-title | pdf | pass | 37 | PDF/A not claimed |
| ods-table-with-title | csv | pass | 120 |  |
| odp-presentation | pptx | pass | 2348 |  |
| odp-presentation | pdf | pass | 2504 | PDF/A not claimed |
| odp-presentation | png | pass | 2702 |  |
| keynote-2013-iwa | pdf | pass | 2378 | PDF/A not claimed |
| keynote-2013-iwa | pptx | pass | 2060 |  |
| keynote-2013-iwa | jpeg | pass | 2390 |  |
| keynote-2018-zipped-bundle | pdf | pass | 2335 | PDF/A not claimed |
| keynote-2018-zipped-bundle | pptx | pass | 2765 |  |
| pages-2013-iwa | pdf | pass | 3054 | PDF/A not claimed |
| pages-2013-iwa | docx | pass | 2748 |  |
| numbers-2013-iwa | pdf | pass | 2532 | PDF/A not claimed |
| numbers-2013-iwa | xlsx | pass | 2393 |  |
| numbers-2013-iwa | csv | pass | 2358 |  |
| zip-nested-office-docs | extract | pass | 49 |  |
| targz-zlib-source | extract | pass | 31 | no checker for . |
| 7z-umlaut-solid | extract | pass | 97 |  |
| 7z-encrypted | extract | pass | 106 |  |
| 7z-data-corrupted | extract | pass | 106 |  |
| rar3-unicode-names | extract | fail | 27 |  |
| rar5-encrypted | extract | pass | 32 |  |
| jpeg-cmyk-adobe | png | pass | 135 | SSIM 1.000 |
| jpeg-cmyk-adobe | pdf | pass | 34 | PDF/A not claimed |
| jpeg-cmyk-adobe | heic | pass | 119 | SSIM 0.996 |
| jpeg-cmyk-adobe | webp | pass | 155 | SSIM 0.990 |
| jpeg-cmyk-small | png | pass | 29 | SSIM 1.000 |
| png-16bit-hdr-room | tiff | pass | 51 | SSIM 1.000 |
| png-16bit-hdr-room | jpeg | pass | 36 | SSIM 0.993 |
| png-16bit-hdr-room | heic | pass | 72 | SSIM 0.995 |
| png-16bit-hdr-room | avif | fail |  |  |
| gif-animated-42-frames | webp | pass | 486 | SSIM 0.969 |
| gif-animated-42-frames | png | pass | 34 | SSIM 1.000 |
| gif-animated-42-frames | heic | pass | 52 | SSIM 0.969 |
| webp-animated-42-frames | gif | pass | 29 | SSIM 1.000 |
| webp-animated-42-frames | png | pass | 37 | SSIM 1.000 |
| avif-10bit-hdr-p3 | jpeg | pass | 1102 | SSIM 0.997 |
| avif-10bit-hdr-p3 | png | pass | 5898 | SSIM 1.000 |
| avif-10bit-hdr-p3 | heic | pass | 874 | SSIM 0.999 |
| avif-10bit-hdr-p3 | tiff | pass | 602 | SSIM 1.000 |
| avif-sequence-animated | gif | pass | 329 |  |
| avif-sequence-animated | png | pass | 111 |  |
| tiff-multipage | pdf | pass | 34 | PDF/A not claimed |
| tiff-multipage | png | pass | 33 | SSIM 1.000 |
| tiff-multipage | jpeg | pass | 34 | SSIM 1.000 |
| tiff-ifd-loop | pdf | pass | 33 |  |
| tiff-ifd-loop | png | pass | 33 |  |
| svg-inkscape-filters | png | pass | 15348 | SSIM not measured |
| svg-inkscape-filters | pdf | pass | 17231 | PDF/A not claimed |
| svg-inkscape-filters | jpeg | pass | 13140 | SSIM not measured |
| svg-inkscape-i18n-text | png | pass | 352 | SSIM 0.997 |
| svg-inkscape-i18n-text | pdf | pass | 191 | PDF/A not claimed |
| psd-layer-effects | png | pass | 52 | SSIM 1.000 |
| psd-layer-effects | jpeg | pass | 34 | SSIM 0.998 |
| psd-layer-effects | tiff | pass | 37 | SSIM 1.000 |
| psd-layer-effects | pdf | pass | 32 | PDF/A not claimed |
| psd-cmyk-spot-channels | png | fail | 110 | SSIM 0.424 |
| psd-cmyk-spot-channels | jpeg | pass | 167 | SSIM 1.000 |
| psd-cmyk-spot-channels | tiff | pass | 33 | SSIM 1.000 |
| heic-samsung-200mp-gainmap | jpeg | pass | 94383 | SSIM 0.998 |
| heic-samsung-200mp-gainmap | png | pass | 79949 | SSIM 1.000 |
| heic-samsung-200mp-gainmap | tiff | pass | 72977 | SSIM 1.000 |
| jpeg-exif-orientation-6 | png | pass | 265 | SSIM 1.000 |
| jpeg-exif-orientation-6 | heic | pass | 202 | SSIM 0.997 |
| jpeg-exif-orientation-6 | webp | pass | 483 | SSIM 0.996 |
| jpeg-exif-orientation-6 | pdf | pass | 206 | PDF/A not claimed |
| gif-decompression-bomb | png | pass | 110 |  |
| gif-decompression-bomb | jpeg | pass | 106 |  |
| gen-pdf-500-pages | png | pass | 74608 |  |
| gen-pdf-500-pages | jpeg | pass | 13818 |  |
| gen-pdf-password | png | pass | 38 |  |
| gen-pdf-password | txt | pass | 175 |  |
| gen-zip-truncated | extract | pass | 205 |  |
| gen-name-image | png | pass | 64 | SSIM 1.000 |
| gen-name-image | heic | pass | 62 | SSIM 0.996 |
| gen-name-image | webp | pass | 135 | SSIM 0.990 |
| gen-name-image | tiff | pass | 31 | SSIM 1.000 |
| gen-name-image | gif | pass | 38 | SSIM 0.999 |
| gen-name-image | bmp | pass | 171 | SSIM 1.000 |
| gen-name-image | pdf | pass | 39 | PDF/A not claimed |
| gen-name-video | mp4 | pass | 1147 | SSIM 1.000 |
| gen-name-video | mov | pass | 881 | SSIM 1.000 |
| gen-name-video | webm | pass | 29724 | SSIM 0.980 |
| gen-name-video | avi | pass | 4458 | SSIM 0.947 |
| gen-name-video | wmv | pass | 4809 | SSIM 0.986 |
| gen-name-video | gif | pass | 16669 |  |
| gen-name-video | mp3 | pass | 865 |  |
| gen-name-video | m4a | pass | 1013 |  |
| gen-name-pdf | png | pass | 83228 |  |
| gen-name-pdf | jpeg | pass | 17985 |  |
| gen-name-pdf | docx | pass | 20952 |  |
| gen-name-pdf | txt | pass | 7813 |  |
| gen-name-pdf | markdown | pass | 9283 |  |
| gen-name-pdf | rtf | pass | 11739 |  |
| gen-name-pdf | html | pass | 22077 |  |
| gen-name-pdf | epub | pass | 18429 |  |
| gen-name-pdf | pptx | pass | 35207 |  |
| gen-name-pdf | xlsx | pass | 9546 |  |
| gen-name-audio | m4a | pass | 293 |  |
| gen-name-audio | wav | pass | 30 |  |
| gen-name-audio | aiff | pass | 52 |  |
| gen-name-audio | flac | pass | 24 |  |
| gen-name-audio | ogg | pass | 155 |  |
| gen-name-audio | opus | pass | 195 |  |
| gen-name-audio | wma | pass | 248 |  |
| gen-name-audio | alac | pass | 29 |  |
| gen-icloud-stub | png | pass |  |  |
