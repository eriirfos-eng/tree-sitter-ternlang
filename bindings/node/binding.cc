// binding.cc — Node.js native binding for tree-sitter-ternlang
// RFI-IRFOS | https://ternlang.com

#include "nan.h"

typedef struct TSLanguage TSLanguage;
extern "C" TSLanguage *tree_sitter_ternlang();

namespace {
  NAN_METHOD(New) {}
  void Init(v8::Local<v8::Object> exports) {
    exports->Set(
      Nan::New("name").ToLocalChecked(),
      Nan::New("ternlang").ToLocalChecked()
    );
    exports->Set(
      Nan::New("language").ToLocalChecked(),
      Nan::New<v8::External>((void *)tree_sitter_ternlang())
    );
  }
}

NODE_MODULE(tree_sitter_ternlang_binding, Init)
