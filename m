Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687548;
	b=IBGNz4o2AAB8gM/mLSl2jsrNxMhqyU0V+gBE8b5CXVjVixMugtoaNHiCCZlitR/EToWK
	 NARrhAqLIRRiM5yZ6LaecI/prGWGWZf2aRfVuIEIGvMFYROI7mXaxaPp0yQcbS/SqA4vI
	 cyBYVJMS9PaT4tBXU/yhisudu+Spa2bClI7A5zhzETbaBJmOixUOmJfaPTAN8/0Kxyr2W
	 JQgCbpdFnH/iV8x4gugIDdP8EuEU46B5YLSM0Tmnp8GaTnTX4+Rpn3v0KBPCxmJoR7iV0
	 03jT+ZNd1DWpwcd1I2kerrhWbcXSQH2IP8jeFwqik5Ca+V1ZWRWtkvBcplbeU7UqKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=aYWPCP5yFNRVobCsvkLJVoolbpXdIRG6U1e3FIlWFsnJN2RQv84pOXYZqu86BxmLsioH
	 6T2jqd13a4UzDxLruTXeJnLD9GpNahbb4SyttRVL1JaTL2AsLCUVzZmAsp6kD1YDUZU8S
	 0K92e313xTs74wBychmtAxybRHxRjmXOkcjko0YO5tmwMsg0oPXjbOREdSZjMsKGflLcy
	 C4uLpGLxuesD7DVxmFswxtqekOiJRRDfPaOvXKEkos+lHGvrAGih2w8BLLaUNTNojZQo6
	 CnrmycUGu5thyCkqurEykGYsBmWHVl9nOkBSQwX7Nrw3xECIgFmnzhdF8d3cpmioHGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F63760A2612
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 23:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F63760A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mTWrggDi
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso204546f8f.1
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 15:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687546; x=1797292346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=mTWrggDisZSw5cbOz1wsaXIQSq2h67tmEN8ND43V6KnMHd6jTROpe/5X1kpmtpXjUn
         gxXFZB9QUdYQr52R07ZVPPEvVbi6yqfkdGT9cStAS+IAVnYPEGGGe+QpeX3Xc3hCL+DL
         OjBrrD1mHQua0/VW3dd7pukdDv9Cu8PZxYwS9+inxCGxe2e+Qwvfl3+ITxYIrGHyhHuz
         TALJaYMR9NI5k4nSydNx1hPH97cV7aGYdbr4MksodNzzdvsGXBRzdOmugtX8sr6QhQYD
         he1DGVwnINmgyn+N7vwvMOJ0y0w6ybhFwYONmdjGJVxIGe3zDa6/UzT2RejhMuvogcAC
         sBUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687546; x=1797292346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=d82+94XduTWCQqVC0NI1Nd1l1Eg+//Rd6PfY+H0oMUO+3TZoLZeQvH9CsqpQ5a1DIt
         2T8OsH+eyFgnFHyLtlDHZ0TpT7CUhCXZdk9qqV6/cydO/xwfKnVg8WtL+7z3L49Y2qrA
         3y4Eomwb20yilhpkkNgUMs77ooXuqRjIwrowwacKiEkZw8udp533NH2SssOiw5a7zgR9
         VY/rMzoerUYLMeVxOuY5pYCvBQMnRU9nogwJAYrQNJCwdbwDYOpKxseFJYKJ0apKS7+u
         6vFKqk30mmHAhPs4Cq7T/TGJokXCS7S0tM2AfUUWczKqFq/UMsdeHt6ugw+eMW+/kwvo
         QzRw==
X-Forwarded-Encrypted: i=1; AL+hErGBAUd9F0s49hL5BkNl3futM3G4C9x9ia3INeKJLJH+3qD3PeZwDldj4zMfDdDBRPdnZO6z4SlTJvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvFQbzXGslaoHMnm2l/GneD/QF/bVyP31xg7/G8Uj2uIvtdttj
	+VOdom+V55FIHW2TeLceLMH2+fnwRjRyYx2/TrdpNLE23Wy+cjFLrq2g
X-Gm-Gg: AZFdTZfT45Y9Sc0hyaiWSXryy1hdyIokEZAHS66X7H++5F7OFN6c+IcwdvZO7Z8Yz8c
	zX6tjhyoTFMEtFb1G1hAQB/ZxQR2gMUEnDvliQN6U4EtI3UsntZztF4fukpjyO/3A8J+ZDvN1lA
	Y3+ZF9qSe38HdG/etqVivM8T4/xdn2YLU/7nTvtKgsxFU6r0W9GQ4cfyhXU+bWFdOpmTS+TDW54
	5UbiRujDJ2JrNzchW4TSL2RGZ7JKLRQxPvR2T/bNC71zIMh6RRhKM2EDr2QQpUhDjz5rFaxU6iU
	JV1qrzP0BRoC9Gv6bLYQsZSwpOyCfz37O8VrXC1pyIgHesP/3sz9Q+8etOrtcHVwzgwVPqQdz0h
	fd+H3hgIsZ5I5mEUHvjZhZGh0sWbKjo7Yb9Kga9U7FUtHHVefKxR38qgoAxBFSOL5ntTuXyJz9s
	ayGYUJCZoxMH4ToTYRQ2+GCLvBlIITTznNlPzXE1l5p25zarHJvFIZ7z470l2AnPzJLpwCLxIQF
	CJ6M+BWtiZMzYh8AgqNFNNn+k9U3u1NhpmFBL0HpsBO1MHc63rBpPrvy4rWwA0m2pkZK4FTWRBE
	09KWtZAGKZpmTwQsBeyU8BA3
X-Received: by 2002:a05:6000:40e1:b0:4bf:2fa1:3c44 with SMTP id ffacd0b85a97d-4dd81a5c860mr1916072f8f.14.1796687545929;
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:25 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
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
Subject: [PATCH v6 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Tue,  8 Dec 2026 00:51:56 +0100
Message-ID: <20261207235205.2180813-4-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261207235205.2180813-1-koray.fra@gmail.com>
References: <20261207235205.2180813-1-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

