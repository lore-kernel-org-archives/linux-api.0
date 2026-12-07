Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687544;
	b=2NvzEMsaQnCeuv9rG/pFHELnYCt3HnTj1TfURiLzAeDVPIbVqcyh2NZ5T0vF3L0O/5Cv
	 wSeb+ZEVGXdkOyuNM83FUZr69DJV1Mt1VfQ3958W19gXcrT3tc+UKYuar6ykgqe/E/9xa
	 unS2CR56wsu5x1/JflPrLahHG/gDbYazLB6Z/GRh2cfS7vFWPwlgKPD0fUfPCxcPEsQQk
	 qOjviqHclTkcUJS1B54iWI/Bafrb8ZQ2kL3lJz/8Q1NQuXNdd1OYm42A2lVa3K+swe1pL
	 4w3wIZK/NgKmJpz9ko/5d+RalNtwuM1Z1WRjP9cVzZQsSjAiIYgDJPoHBrJOnYd1c1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=F3iR/0+gwBcCJKidjX9mJ4EbSeLefHkMD6XNyKWGvIu4H4mzCF/jT6YtW9EjHJxv1kWi
	 sCU5bj2yuM/6txnRfQFYAo3D0EaemPhml7bzjwFaC/voTNVqOdp3NLZq8Pb9Bs3RtMqvk
	 ZvrgsBmnvkNn8bhH6ZlCX6VnXcs31cIbRlBnGXYkt5LyjA+IXnP9hXUG6bqxTwClxKcZT
	 R26flCWJLxHOk1At8t2oeXUnt/tKwUlDRtoRoRib3fo2C9VjevAVnYkOozYjci1zm5el7
	 FfioY1Ch+BgOdJzzIaLgnnfUUsMDTKR0GhQMvTf/vfvOeM9GxIoiOmfNPDVKHKvefAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CDC6606A69A
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 23:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CDC6606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sZ2LuH0c
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso33105735e9.1
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 15:52:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687543; x=1797292343; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=sZ2LuH0cdc3eTX2n2l50+9Pr5nX7rbVDmP5CUkOxpOv/2s3aor4lkWbhSeSPYp7QxL
         EXKy6CGDZSvMf6ZuS681o+yYhe+2T7jqhAUv1IwKO6+OqvKu5e5pHZzGCivmO1OU/LYn
         Um9ogZBePhS/1/Mb79x+pVmmkKqsaWCAH2JJFXIl7tdFv64Y646ZOyXaK0pAspLWsVDC
         gG2R1bveRpVXJrNOq1H/E0euaAbDGK++qRUsJsmIJwt4x1dhP2oz8uI8LOVHykhLaPX0
         cNIhSlOSsW3S+3p+REyg4F7uQnXNnjiEC0e02dwTTBrcTsLmCy5yjcJZ3W+/k855r6KU
         3sog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687543; x=1797292343;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=FUsBOa1dwyvGBCtzSkkYMjfaB6DJP/DtVGOHYSnjoHM1Qks9ZFhOPalGuWc2EcsW4m
         hIQqpMl8qoXqYNWd1/Ht17bNz/fuC0EDlv7NQx7kL1o7BVIA0JP2LybEyz0U9HSTwE49
         ZcjPDUk3p13hKl7OKrlvqrbH5/SCvpXMuaDwkltwQ6AFDFyK1/kJh1SYni93ehHGiihD
         q/Q8T5GBUMpCD2NuBJa//gFnbYF3kc+T+ncJ+p5rT9UnKukLX6OxxR0LdapCUnlKRB6V
         Xz+5w9qCswPd8nDPl5ypdP1q4zIMFKJoSwB1L2X2hO9PvD3RMybmkWGgzhARgjsnoq9N
         Q7Fw==
X-Forwarded-Encrypted: i=1; AL+hErFrRZwTy6QIxThd8dg96RfuOOzNmEN7hHoAN8N3NohALSatja5v01gPUuCJWIXmLhfl6PSfXZjr2uY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NkwAB6PCItLYrAuHmF82oE41rQaIHz0Dhoukd9SmLqJSE8jDV
	RG4FgKQE/PFPPl/4U2fezGVRkLCdCuEjDbsNgV7lAxUioqt1t+P76NOZ
X-Gm-Gg: AZFdTZd6ajbuoZqKjF/03nC0ytZXWM8L+9tMvhc6v4UKYVh01FfqM7QafY+LANpG+p8
	zz3paY30G1BscziLNmbnd6gwL5L0Ciq369pt2yEVP+S8rqKdniULMM+QtThA5r0X1Cd41aEkkQ7
	SH4Ua+aI2vsPrqFdgDemBuNZZKjmbq760ZMKHxkxza6Tpe0OSwkHb/sL435X49ipMjvKjiTLA7/
	4lzv1jV6R+F5GVIP1huB4TpA7bpZXMWpLsjGPHckFGFQgflR+dtpHMT9eSlBP84ZxP8RKCc1Qp4
	H+pE5kQJi1SH0GD/R2U2b8NDKhMM/vjK6H3GurAoigBThJFgP7HMQlc3gG5JD52SLWMa1n4UyEv
	5kAlOMtrXNo22/zSfmWWyQvXJx+2oOI/yC1IA4LdAPmjW5O9WCoOCsfaWehyyDqq3jGrpf0PcrR
	UDe1TtLZurfg2d19V/4/GDtqtiDPNvWfjECbA2bZ2wmIW/zGNKLzSk6FgxoTdb1kd13AxykA8xJ
	dbG8ICZX5b6nx0+rnFyjh/kByM8gH8wELBUXXoUahZAXkOsHaTTYdRr7ceLkgLqf7GNQTeFkDg7
	FX0Y8uFgm8LpTENZswWXu5Xh
X-Received: by 2002:a05:600c:3510:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bbeb8e0e88mr217844065e9.25.1796687542579;
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:22 -0800 (PST)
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
Subject: [PATCH v6 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 00:51:54 +0100
Message-ID: <20261207235205.2180813-2-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

