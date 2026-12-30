// LAN edition: no HTTP backend or download commands.
#include "quakedef.h"
#include "libcurl.h"
void Curl_Run(void) {  }
qboolean Curl_Running(void) { return false; }
qboolean Curl_Begin_ToFile(const char *URL, double maxspeed, const char *name, int loadtype, qboolean forthismap) { return false; }
qboolean Curl_Begin_ToMemory(const char *URL, double maxspeed, unsigned char *buf, size_t bufsize, curl_callback_t callback, void *cbdata) { return false; }
qboolean Curl_Begin_ToMemory_POST(const char *URL, const char *extraheaders, double maxspeed, const char *post_content_type, const unsigned char *postbuf, size_t postbufsize, unsigned char *buf, size_t bufsize, curl_callback_t callback, void *cbdata) { return false; }
void Curl_Cancel_ToMemory(curl_callback_t callback, void* cbdata) {  }
void Curl_Init(void) {  }
void Curl_Init_Commands(void) {  }
void Curl_Shutdown(void) {  }
void Curl_CancelAll(void) {  }
void Curl_Clear_forthismap(void) {  }
qboolean Curl_Have_forthismap(void) { return false; }
void Curl_Register_predownload(void) {  }
void Curl_ClearRequirements(void) {  }
void Curl_RequireFile(const char *filename) {  }
void Curl_SendRequirements(void) {  }
Curl_downloadinfo_t *Curl_GetDownloadInfo(int *nDownloads, const char **additional_info, char *addinfo, size_t addinfolength) { if(nDownloads) *nDownloads=0; if(additional_info) *additional_info=NULL; return NULL; }

