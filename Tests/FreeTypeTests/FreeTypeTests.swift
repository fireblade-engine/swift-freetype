import Testing
import FreeType

@Test func testFreeTypeInitialization() {
    var library: FT_Library?
    let error = FT_Init_FreeType(&library)
    #expect(error == 0)
    #expect(library != nil)
    if error == 0 {
        FT_Done_FreeType(library)
    }
}
