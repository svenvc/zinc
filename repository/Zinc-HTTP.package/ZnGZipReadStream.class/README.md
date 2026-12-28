I am ZnGZipReadStream, a GZipReadStream that reads its source to the end.

GZipReadStream stops after the compressed data, so it can miss that a chunked body was cut before its last chunk.
It also fails on a whole body when its first buffer ends inside the checksum.

Part of Zinc HTTP Components.