Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480693;
	b=yWAKn62Dy5HawzXOKbl2vYp04XqOBbtDlEmSIWIHnwt9xMjTvO7e6J1hTWOtkLufVuV9
	 xwNUqQoF5s3zBzIL+sbjlqQpRBgqhTUHOseO3qbXAltXeFardOPc7VFH2uUaowDgZx/MX
	 vfBTPVymZuVB/6/Ji7p3G5ptOMJB8Hfegg3/Sshe15hxFyquj04OLmBMdxysQhThxBtry
	 Yeo7HT0P8m2O1bnZ1xZ+EmiTX/cunYh6lchuEuGBYn44V0Xi1iAt06DSDe+m4bQ7IZPrp
	 7K65QcjfL/dHqR7Y84kTGTUG7TPOyX2OTNRSGl5xS1uI7gC0Yv4XYCkmvN1AQL8syYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=SFao/fbFfl+8/uAXLXyu5Xv8oMLJEw5foYdrSSBhOTwbHmw4Un4h7+rnox3WPAhJUuIe
	 oWgUoMGE3a0j2HzI/kVdb438vCH4LFMeP5YWL4alSTUalGpf5LHsuMswDA9yvS/plfE6O
	 +oMRLosjMNleSqWUWy/+/CUERO57EN04W3GJ0GD7tSP69g6Hl45gjaEuE/HVbda8boyEC
	 mi2SZbY3/xp+2klHcCw1bjqu9I+oOyhKJv0VMFEaNkF4QU2j4bTnV1P02KJi1q5gp3SDm
	 pYbKmkXrqW8CAshTFxT9/Q07RMVZRx8yBZCXhMmAX8o1v0VEpwQ7/Wd75x8UfXW5Z6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y//Px3HH";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0241606A696
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 14:24:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0241606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y//Px3HH
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso746332f8f.1
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 06:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480691; x=1797085491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=y//Px3HHdFWz3y7tZIO4/Oj/6ovrqwoOz+qO6XargpWcsRaai5WWsnU2aRohONFUB9
         4Y/5sWR3ztaYxxNl8gT/kHdqobWjWD17hdq6aIvQeTF3aEcVJhhaiPGAlkNUaNjCTrt1
         rLmkE+UHwzMSHQkav/SILivZAyMXtReUPBC+G2wvNhloud/dGiAjmtlSNA7z+zNhvPGI
         JKu+TEiDuo244Iz+ltwHD7XsESeX0O4H027JdoGCcNZlQ5s/5vnXA+7P4jePg5fcvt4Q
         vw2Q3AWbCgDF9phliB+9ked38smzPlk68DT1e3s+D3e6ACEgp11AXcNDEekgz6iO8UYM
         /l8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480691; x=1797085491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=GHegED5mEplvSbw68tPR5ntIxs/a9TdZ2PRxppIpI9RUdtBgGbv9cY+KVadAVyhx3p
         gtgLnRCmPHOFHaLTtlXSsOu8iaSEY4U01XIiQYLPGvF8ptWLEIn+d6F7yHEx8C84vVUs
         QOM63Quudq5YTyJbJiXAM44tyuko32nfrJZcCShXIT5+D4wHjHWiEEviGRi5ROOYkr8j
         QcBFjaSBjRnOyQmkdUY36bd+W0RFMD45mlPsUzVUcYOxrAt00RqX/ZKWtnFCvX6eOa7D
         +iLoJPsKEseOwU7ChjIu6fJlMZKgGkZADcX+/Ja7vYTfFBftkEIr6QhSod68wV8hIVvU
         UzoA==
X-Forwarded-Encrypted: i=1; AL+hErHvUFObg0fyrpCVep0UZjfzArvfA+RJfhZMRNawl2CYorfRxSstWvdIbJ9Ozxsa/Ks1lV1zBzne3KY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkAiny6xcaRTJ8tooBG+MW30Ceaw4lanhd8S57ZFwqushd0plx
	mo9R+1zLz2DKFnT5NBsw9ixIKInVS4HQf0hKWLnU0dfG6tvA8aILIm88
X-Gm-Gg: AZFdTZfsy9gleQ6a8UuwVELHT0eAnYaucLqTs/80JOQUxHUYhXl5JXVIYkZbg/9cMUj
	nb6hChS9lSmwaJZAn8AK3steEQ6IUH4uZz6Q1XedetQWvzLao9ify/1GcDQ3BXdoF110SO2d4Gb
	uyvwMjqb49e2Y5rV74hZNZOSXa6l8G8HzfT5WOYauNSVCSjvNlyOKJIwfUPlqSMgNgovhO9S8Po
	QzTibzHeNFJN3j69d7JozHSj/+sK3qS5mLz5BnZnyEeYb4knHY1tSy7qbM6h0t8tnEsXoqYTbVZ
	RGmFCooFbUSL5d2gCsgo+OYoOS1Ar5GxFQ3uz6t0WEPgzmWZ9LLwNzRAXJy7ZcWWO42RksLcR6P
	5+1zmb0nxSA5bNFtx6txUN2Eq6Z6OZHp3G5q1Y3+XZl8GcuEuQHiuaVIcOJ5CXHf87CCE0IR8GG
	Op/BU66waAsVqA45QnRYrSiwKH+nXQMZKngNU9+zBbEKLNitFp04cVFVk+FobUJGit3DNpGa9QK
	rwsFvKvf328wFfqRHAwgvjjdlA7PxXe6aogtBr3DdfBxbz1EUKBlt6lo9TXnK/iqR75anv0yOex
	0CYNJ9wpkBsfaHr6PPhgRGBW
X-Received: by 2002:a5d:63cd:0:b0:48e:7b12:ac9f with SMTP id ffacd0b85a97d-4d1eb7d825dmr7656366f8f.40.1796480691154;
        Sat, 05 Dec 2026 06:24:51 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:24:50 -0800 (PST)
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
Subject: [PATCH v5 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Sat,  5 Dec 2026 15:24:00 +0100
Message-ID: <20261205142411.164484-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261205142411.164484-1-koray.fra@gmail.com>
References: <20261205142411.164484-1-koray.fra@gmail.com>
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

