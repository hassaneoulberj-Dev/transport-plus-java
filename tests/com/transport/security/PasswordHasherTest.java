package com.transport.security;

/** Tests autonomes (sans JUnit) : exécuter avec scripts/test.sh ou scripts/test.ps1. */
public final class PasswordHasherTest {
    private static int failures = 0;

    public static void main(String[] args) {
        String hash = PasswordHasher.hash("DemoClient2026!");
        check("le hachage est reconnu", PasswordHasher.isHashed(hash));
        check("le hachage tient dans la colonne users.password", hash.length() <= 255);
        check("le bon mot de passe est accepté", PasswordHasher.verify("DemoClient2026!", hash));
        check("un mauvais mot de passe est refusé", !PasswordHasher.verify("mauvais", hash));
        check("deux hachages du même mot de passe diffèrent (sel)",
                !hash.equals(PasswordHasher.hash("DemoClient2026!")));
        check("un hachage récent ne demande pas de migration", !PasswordHasher.needsRehash(hash));
        check("une valeur en clair est acceptée pour migration", PasswordHasher.verify("abc", "abc"));
        check("une valeur en clair demande une migration", PasswordHasher.needsRehash("abc"));
        check("une valeur corrompue est refusée", !PasswordHasher.verify("x", "pbkdf2_sha256$1$@@$@@"));
        check("null est refusé", !PasswordHasher.verify(null, hash));

        if (failures > 0) {
            System.err.println(failures + " test(s) en échec");
            System.exit(1);
        }
        System.out.println("PasswordHasherTest : tous les tests réussis");
    }

    private static void check(String name, boolean ok) {
        System.out.println((ok ? "[OK]    " : "[ECHEC] ") + name);
        if (!ok) failures++;
    }
}
