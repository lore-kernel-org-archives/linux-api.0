Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128640;
	b=2FzsrVfcKJJrPBv3x5WZNneN3dRze1QBk2RAd8z8PFjfzlHZ7S8c6+YrZsGFLmbXF1ox
	 O03DP5f9jMGsylJntRRfb00TKrDKY8i04gJYU3Qtpp8NGOQTyunLTwyQ0g8gqyMlucVLf
	 u8bFd0UzyAtIpGrBMUnid2f7+yYJN9Cp4SgYjjZ7zJjIjEhyatWdi/fVlCTzNyTrDuT1m
	 sHnqg99A9fr3ciS4BiajjLisSiafPH5RGwvxItVScJ6byqjYSiSOaVeZus1p1UT1b8agS
	 36xc8h5yJi+tHD7l9hiOVY5qCg9Vo7svqXysJUHCeUdEHybGhz1tbLLW/YnBCUo6evw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128640;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=e5KiNtROTje3dOt4XhZDJEri6DW2jtg0dLShSWGIXto=;
	b=a699khvhOHgbA03ZFxNEB3p2i6i8GR+aM91DkVtBRnuQmW9+K98PxwAfNfUMwyt1CI27
	 ieA4cDoYFMaxgGbQujlGOsBBIzBFAJj7L17mjI/au/XKqtBQE0AEZ7Wo3+VwSiJBD0hWh
	 k4Gvej1qPxqkmIjwuc633/O1X7hi5XV+iWiCaTkUPg09IlEsm1g8eN0Qk9Iqi3FeBCp2A
	 cnHWPEtkZ6waJTdJOUu23U3Hj+sEcbGiTgbR/uHP9JPv9DAgZhP29AGGsbXRDxvtI17pj
	 ceR1xPp4gyL2ycEwBpRSev8tCrTd+NZD9xT+Mm2CmaXr1tcPOEYB3mo3wQKCojaenkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE0ueC4l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E1B1606A327;
	Tue,  1 Dec 2026 12:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VE0ueC4l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 328031F00893;
	Tue,  1 Dec 2026 12:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128639;
	bh=e5KiNtROTje3dOt4XhZDJEri6DW2jtg0dLShSWGIXto=;
	h=Date:From:To:Cc:Subject;
	b=VE0ueC4lq2/PePU+rqxAKZrps6uytqplSnGTOel6EEicahyNoVX9PZQE1AmtvDyHY
	 h5kuEadWnnOI3JJnil5j47eadTsunWMWIMryHiKU4X6dLvRhsSl76jetNv+2vgSFAD
	 R/U7oE8eHbz+E0mVy/hpUsgTXGDtEczSsSM15b4w4cPVTuVegDRgNwoA0DFaHVnm6o
	 GD1qF3rSdMyakHnRlPkR2fgK8je9cOGe+xCOOLorIVyzz5bRAz2TISrtF6q02pO3mG
	 qXmLc5tmfSZDcscK7KRSpIC7CyKTCYxBmdQjAzf/SJ6lpF1oX1dBhLsv0q5dlozBLJ
	 gjbk0fLcCTg+A==
Date: Tue, 1 Dec 2026 13:37:15 +0100
From: Alejandro Colomar <alx@kernel.org>
To: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org
Cc: Alejandro Colomar <alx@kernel.org>, linux-api@vger.kernel.org, 
	linux-man@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>
Subject: [RFC v1] include/uapi/linux/sched.h: Add UNSHARE_* flags for
 consistency
Message-ID: <331f241755a20df4801e3545514c1dbdaaf908ba.1796128105.git.alx@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="yhbde733jrddheza"
Content-Disposition: inline


--yhbde733jrddheza
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx@kernel.org>
To: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org
Cc: Alejandro Colomar <alx@kernel.org>, linux-api@vger.kernel.org, 
	linux-man@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>
Subject: [RFC v1] include/uapi/linux/sched.h: Add UNSHARE_* flags for
 consistency
Message-ID: <331f241755a20df4801e3545514c1dbdaaf908ba.1796128105.git.alx@kernel.org>
MIME-Version: 1.0

These are just aliases for the same bits from CLONE_* flags (except for
UNSHARE_EMPTY_MNTNS), but they make unshare(2) read consistently, and
make it easier to document.

User-space doesn't need to worry about implementation-details concerning
bits shared between system calls.

Signed-off-by: Alejandro Colomar <alx@kernel.org>
---

Hi!

This patch only adds the macros, and doesn't change the implementation
of unshare(2), which remains compatible with the old flags, to reduce
churn.

I've only added UNSHARE_* flags for those CLONE_* flags that are
documented in the unshare(2) manual page to have some effect.  If there
are missing flags that have effects, we should also add them, and also
document them as having effect for unshare(2).


Cheers,
Alex


 include/uapi/linux/sched.h | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/include/uapi/linux/sched.h b/include/uapi/linux/sched.h
index 19ffeba89428..22cf9e26a0bc 100644
--- a/include/uapi/linux/sched.h
+++ b/include/uapi/linux/sched.h
@@ -42,16 +42,24 @@
 #define CLONE_EMPTY_MNTNS	(1ULL << 37) /* Create an empty mount namespace.=
 */
=20
 /*
- * cloning flags intersect with CSIGNAL so can be used with unshare and cl=
one3
+ * cloning flags intersect with CSIGNAL so can be used with clone3
  * syscalls only:
  */
 #define CLONE_NEWTIME	0x00000080	/* New time namespace */
=20
-/*
- * unshare flags share the bit space with clone flags but only apply to the
- * unshare syscall:
- */
-#define UNSHARE_EMPTY_MNTNS 0x00100000 /* Unshare an empty mount namespace=
=2E */
+/* Flags for the unshare() syscall.  */
+#define UNSHARE_NEWTIME		0x00000080  /* New time namespace for children */
+#define UNSHARE_FS		0x00000200  /* Reverse effect of CLONE_FS */
+#define UNSHARE_FILES		0x00000400  /* Reverse effect of CLONE_FILES */
+#define UNSHARE_NEWNS		0x00020000  /* New mount namespace group */
+#define UNSHARE_SYSVSEM		0x00040000  /* Reverse effect of CLONE_SYSVSEM */
+#define UNSHARE_EMPTY_MNTNS	0x00100000  /* Unshare an empty mount namespac=
e */
+#define UNSHARE_NEWCGROUP	0x02000000  /* New cgroup namespace */
+#define UNSHARE_NEWUTS		0x04000000  /* New utsname namespace */
+#define UNSHARE_NEWIPC		0x08000000  /* New ipc namespace */
+#define UNSHARE_NEWUSER		0x10000000  /* New user namespace */
+#define UNSHARE_NEWPID		0x20000000  /* New pid namespace */
+#define UNSHARE_NEWNET		0x40000000  /* New network namespace */
=20
 #ifndef __ASSEMBLER__
 /**
--=20
2.55.0


--yhbde733jrddheza
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsOv3oACgkQ64mZXMKQ
wqmbvQ/9HcWpHAyj6HGuWV1eqvQAYCEFRKYlWxarfc06l9vQZshzjcucbWCNGrjR
YWJoEZ0DkaJtVZ1Dv+gLCwgN/oOhU4+v9dHYhndQQPRre4cN1aenVdCFjNYH1nrp
/cHDTBN54HYb062WEFyXU4sBhimIUkIumpyKR9Pk1rPi3oBwqXyKnAIZ5jqPnlAY
MDcEysNtz9iwh3LJngXicLkYxbCBMa1fdBEoyudt82qs2ATtzGxkPa+6vCaufsna
Q8Shk90CZN/fQTKysrY41BVQRLdgPxSgHE/i0iM9c/MRowNPqxx4vQFH50EX7kRe
C0ucoNYksYhnI4HCJluxmNCfIEbxc8AHPbkX6KDAetqjnMIR6SUWYzHFraLKvHXs
NocSxblXsCei6YgxzerWEsh63kSvALjUC+//6GIrW9ZP1ur8HKORBEW30GJPkQ6s
zu5HikoEiYGvuaCboWhGC44vIRaiVM5is04YaefzXfMy5bm9uZsePECKyCPkrvdQ
UdpiT52bs2i0WghetLQ3cQpsVLNyRZHS6ZWSuusTkiQinm7GnZKwaSCmkToBzaCc
MTIkM6AsN6SIxqZydhVf1IQL09xb7+WxYfzXEbCjlLZDcTKcR5m7dN1RgdFnt90F
qsE5pfAwXB2xPfrsd3BqYKBtz0hn7RfoSLym3Njq9xUQ1RPdyeE=
=wEqH
-----END PGP SIGNATURE-----

--yhbde733jrddheza--
