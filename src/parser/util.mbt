///|
priv trait ReadCString {
  fn read_cstring(Self, offset : Int32) -> String raise @utf8.Malformed
}

///|
impl ReadCString for Bytes with fn read_cstring(self, offset : Int32) -> String raise @utf8.Malformed {
  let mut i = offset
  while i < self.length() {
    if self[i] == 0 {
      break
    }
    i += 1
  }
  let str = @utf8.decode(self[offset:i])
  str
}
