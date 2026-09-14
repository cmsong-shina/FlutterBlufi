// Compile with the package's macOS OpenSSL XCFramework slice and BlufiSecurity.m/BlufiDH.m.
#import <Foundation/Foundation.h>
#import "BlufiSecurity.h"

int main(void) {
    @autoreleasepool {
        for (int iteration = 0; iteration < 32; iteration++) {
            BlufiDH *alice = [BlufiSecurity dhGenerateKeys];
            BlufiDH *bob = [BlufiSecurity dhGenerateKeys];
            NSCAssert(alice && bob, @"DH key generation failed");
            NSCAssert(alice.publicKey.length == 128, @"BLUFI public key must be 128 bytes");
            NSData *aliceSecret = [alice generateSecret:bob.publicKey];
            NSData *bobSecret = [bob generateSecret:alice.publicKey];
            NSCAssert(aliceSecret.length == 128, @"BLUFI secret must be 128 bytes");
            NSCAssert([aliceSecret isEqualToData:bobSecret], @"DH peers disagree");
            NSCAssert([alice generateSecret:[NSMutableData dataWithLength:128]] == nil,
                      @"Invalid public key must be rejected");
            NSData *key = [BlufiSecurity md5:aliceSecret];
            NSData *iv = [NSMutableData dataWithLength:16];
            NSData *message = [@"BLUFI provisioning" dataUsingEncoding:NSUTF8StringEncoding];
            NSData *encrypted = [BlufiSecurity aesEncrypt:message key:key iv:iv];
            NSCAssert([[BlufiSecurity aesDecrypt:encrypted key:key iv:iv] isEqualToData:message],
                      @"AES round trip failed");
            [alice releaseDH];
            [bob releaseDH];
        }
        NSLog(@"BLUFI security smoke tests passed");
    }
    return 0;
}
