Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248493;
	b=aCH/f0xydD8OtHxIPTZkkWGK41pIYMycsKGlr7jj20Ix0kPFotbwpfd1IxtKOd6X8lY9
	 OJ/Rwg/qDJbskNIUAu/RKfPM/apjOp0ZMKH1cRSSqZJhZnyOhzX2VUFb7KOHQ1VJxrVC5
	 8Zu9ek79fwyXVoQ6SMevKQGt98MuU95Px3VSjmUdkIqncyzZOpJBVld2wgL5los/NYsQ9
	 Crk4l1pz45QfD8UVaVs25S3mO7Y3gMQk3q/GuNXsCb7+hpOZnrhCP2I9LcZ4+0wH/NwnP
	 6DbRZvLl89dx3YlqtKXRAGGQJkc5sb4NwT8dOb7gtUvTdIxHw9rA6+/DAjvFHFEbNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
	b=peDuGEBkhh9QdDCdUen1sCwOmad4Z+5BXtCgmEBmuT9XFQ6IcEoJ9jFy/LT/FLte7GLM
	 0V1xd7fsPDWNzV63fo1n9jt9AiLTFmYqKUs4xJnYA8riV71fDtQj8LnsI4t6BFQnw+tyQ
	 SvZZ/bIat5es371k10oWHcwC6ohFN4mu5MrGDTFmych43D/1c+WqIShYxNZBVyaEKf0Ty
	 L3wYD8/oCYwjc0MPVHBAlko11WEiZA5otiA4HBRWpT3ctRqSQuEWLgt9D1NZMLeXfsQtO
	 OEFDoi6FftsNvlZVtVt4mbLO48oPLUl/4AWwDYkHaYv2BScJPK43QXKjsZ7lz8Emt3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtPTRtvK;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F4360A2626
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 21:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26F4360A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dtPTRtvK
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so8686069f8f.2
        for <linux-api@vger.kernel.org>; Wed, 02 Dec 2026 13:54:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248490; x=1796853290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
        b=dtPTRtvKuYLsTN/ahPbB7mNPQr516D3KqevLKQpcobsif04TPoc9iwgvUhKb7t/ZM/
         JWVv4l+JCFkGB62akWdPakpm8lWmpiW5eK8nuZx6CwiATvfK9wFDSpewemLGLP09AZqq
         Eirs96+wOiL56OBe6IG1BDVDta0U/aUUhKz73APsxDk2ElenByKX+7DP7H+x6EisKz6c
         1O6Z9sw4Th4l4+wPxXARINvD96bEFBYj4vqtvBOY+9Eu+YWUmaIhKj7FkV8R3KadnuGJ
         w6xpCUyeuXJYiLQW0tX7FUXCeJ4BxPMUycdNnn5nyEBARCiY8HTTLAknyVVHtPGGNfVg
         yCeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248490; x=1796853290;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PSKRepyUcFq13ukWMqe9aaJepc0nfY+xwF6CpoNe6Zs=;
        b=raq4M4lmCgFNq3JLk1X5YfHQJHKnupDs3Fhj5Dy8iKFTWCONgYvx1eugoyv7layNC+
         iFffhouNM5EtVqaYvAL3r2iC/oruwQCNLh7uAoWfBV/JFSlUA6hWVvZuXiiXRtf/G0Vn
         +tfdpRxCtQtKFsy7Yy7S938VktP0SL8cdZdfApBcGHTfhpnCNKxI8ZlSF5GhdeaLqLfl
         07w0blg9nOzCVhzn+fA7cqBKx4u6EgMUUxpzC2UsDjt49hxr1jw9YmyJMM2uRS7nInhu
         2xmDd053f6yg+XwlKDL3MSc3YopfPPZnAD6Qavta3yY9rAmYLTLMuKqYgrQbdPqs/zxt
         nP5g==
X-Forwarded-Encrypted: i=1; AL+hErG+JsZhgg02CtQIGwW7rs7euKKujqug5HJ8EoBXWrnSkitDbs4YbNlzUqvOZ46yLzDLlFuWummVuvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ee3/nIMpLwq3VRGS+jO4s787iS711G5lt8LAF6RlWa4tRE+bX
	rTS8bLZu3PehyI8K3faC83VbgjvlQOAwS5FTsLvKIewvz2spu+42qe08
X-Gm-Gg: AZFdTZfk8NGsNKIb6gNbQ4KUoY7VQybrSrTOQ9EKfBuJBjjGwRk1FVrVcb63bn7hCAW
	PlM2ONOxvZCCxtdBiTOupEC/g0JJDVxte5e6sslWQlOla0N6maZfI2LC/OUr1OWxUvF9Uy49qop
	6BDpMLG8oqBaiC4DlN9uYU1TD5puxQ/N4g1TWJP0nxwik4wzVoFmxhBfJ3WuSM3NNfL9OEYyEhx
	XMy0EU+ARQr/4ijkYLvENCRGXGcplm3ERStY0cS/CNIcOpfz+QZIdOQ9mXjGITuiRX/yI+BHUqD
	nJr07eIDTOjqMLmBJPObyoWpN19LHBGfoOyflmlhuK7Ymt2NgF5CclBDFsFzcOPWQwjxbU+IBAf
	f90kLpTrB93pGGziT4ePn9wEVQdIgmyHMTbpWfjVDySPZqzHZ3DJSAFyUnmzPlEX5tS6Wc11DJC
	XicPdXHgTlCnPqoZBAT2UT01W8+oOT8+dnQkpzqsklgDyWXrx7sKwJkN+IjWizx2hLExUcM54kD
	6wixxfDLFtLpz0OQNiH1u7rzxPAaYtvvQB/cvtgrMxBr5x0dNiwX7NgkVBjK1CsH7aVxlbteoOa
	IUztf/l8ZYSHGEV9CiufMSUNvg==
X-Received: by 2002:a5d:64c9:0:b0:4a6:bc53:2478 with SMTP id ffacd0b85a97d-4abb0d5256fmr81133818f8f.13.1796248490464;
        Wed, 02 Dec 2026 13:54:50 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:50 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v4 5/7] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
Date: Wed,  2 Dec 2026 22:54:25 +0100
Message-ID: <20261202215427.798262-6-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202215427.798262-1-koray.fra@gmail.com>
References: <20261202215427.798262-1-koray.fra@gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
xflags instead of FS_*_FL flags.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c | 44 ++++++++++++++++++++++----------------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..ca088e7d636b 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -159,27 +159,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 flags = 0;
+	u32 xflags = 0;
 
 	if (NVolShutdown(ni->vol))
 		return -EIO;
 
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		flags |= FS_COMPR_FL;
+		xflags |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		flags |= FS_ENCRYPT_FL;
+		xflags |= FS_XFLAG_ENCRYPT;
 	if (vi->i_flags & S_IMMUTABLE)
-		flags |= FS_IMMUTABLE_FL;
+		xflags |= FS_XFLAG_IMMUTABLE;
 	if (vi->i_flags & S_APPEND)
-		flags |= FS_APPEND_FL;
+		xflags |= FS_XFLAG_APPEND;
 	if (vi->i_flags & S_NOATIME)
-		flags |= FS_NOATIME_FL;
+		xflags |= FS_XFLAG_NOATIME;
 	if (ni->linuxflags & NTFS_LINUXFLAGS_NODUMP)
-		flags |= FS_NODUMP_FL;
+		xflags |= FS_XFLAG_NODUMP;
 	if (!NVolCaseSensitive(ni->vol))
-		flags |= FS_CASEFOLD_FL;
+		xflags |= FS_XFLAG_CASEFOLD;
 
-	fileattr_fill_flags(fa, flags);
+	fileattr_fill_xflags(fa, xflags);
 	return 0;
 }
 
@@ -207,8 +207,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
-		      FS_NOATIME_FL;
+	u32 allowed = FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | FS_XFLAG_NODUMP |
+		      FS_XFLAG_NOATIME;
 	u32 readonly = 0;
 	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
 	unsigned int new_fl = 0;
@@ -219,42 +219,42 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	if (fileattr_has_fsx(fa))
+	if (fa->fsx_extsize || fa->fsx_cowextsize || fa->fsx_projid)
 		return -EOPNOTSUPP;
 
 	/* chattr passes the unchanged read-only flags back to us too. */
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_COMPR_FL;
+		readonly |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
+		readonly |= FS_XFLAG_ENCRYPT;
+	if ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
 	/* Case folding is a read-only, mount-wide property. */
 	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_CASEFOLD_FL;
-	if (fa->flags & ~allowed)
+		allowed |= FS_XFLAG_CASEFOLD;
+	if (fa->fsx_xflags & ~allowed)
 		return -EOPNOTSUPP;
 
 	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->flags & FS_IMMUTABLE_FL) && forced_immutable)
+	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
 		return -EPERM;
 
-	if (fa->flags & FS_IMMUTABLE_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
 			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
 	}
-	if (fa->flags & FS_APPEND_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
 		linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
-	if (fa->flags & FS_NODUMP_FL)
+	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
 		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
-	if (fa->flags & FS_NOATIME_FL) {
+	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
 		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
-- 
2.56.0

