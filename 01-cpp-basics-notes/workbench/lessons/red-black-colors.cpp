#include "lesson_trace.hpp"  // 把观察值送到右侧。

int main()
{
    const bool atRoot = true;
    bool parentRed = true, uncleRed = true, grandparentRed = false;
    lesson::step("红父与红叔", {{"父红", lesson::yes(parentRed)}, {"叔红", lesson::yes(uncleRed)},
        {"祖父红", lesson::yes(grandparentRed)}});
    if (parentRed && uncleRed) {
        parentRed = false;
        uncleRed = false;
        grandparentRed = !atRoot;
    }
    lesson::step("变色后", {{"父红", lesson::yes(parentRed)}, {"叔红", lesson::yes(uncleRed)},
        {"祖父红", lesson::yes(grandparentRed)}});
}
