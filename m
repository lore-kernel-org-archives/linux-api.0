Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751972;
	b=NktgPSx61pA1CbnYnWpqgzmEVvQ3l6OwKCboZfKUBh2XD/mtk8kNYTAthWnhV2pR3xcl
	 1TSPRvS+1dMOr8IhAZwRv61ZzcPUVFwGOY92vW1NEZ6PBKYQ+qsOIM5gNt/d727HKD501
	 EITP4eZ7y6FVHi31ZLITte5EEKy2c+bNTPAr+qGiXnn/b4X9rCGjl6h7WlsKMCkSP0mNW
	 L4N95oZwuvSro9FxsKTEPnOLzuRxA0POb+iDkXq9325L+09B9LnrNhMnAmeXAJTQSrO94
	 eM8Heh8lLDTDj5xbmdrsEF3eOqxA7sSDtjIZx30NBJwjWFuVuz/5xVQUrB49nobe4MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=uwq1EC8rMl2luhU6nr+ET9XittsNnSWf4YQGX5pOHKgVeVXggsjp7VZNFglcwvS5e1Wx
	 HzqOSt5RzHfWEDmVfaw1QD8w/2o09ADVpjVWC03sRvXG4WGpsCg4qlEfoN6LD9hHN3pyf
	 RxRR9KaKGdX6x0wFwr/PzR+FWaudYHsfadu9xVAYWFfSsMXLR6+Or6CgLW8tS0kD0Cgff
	 oNo+dufUwbKqal+Gi1h7YzJSVCIJbN4oudrufDfBzwBqX6l/Mm9x67AIs374inS3evJ+Y
	 CdwCAks8Vxm3ZwetqlgfDaHr8OQjf7du8EfV5YmkqxR2axRj/rzMIFZKuaMZCQWF+1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17E8606A69F
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C17E8606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yO+KkTvF
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so83495f8f.0
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751970; x=1797356770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=yO+KkTvFKhSm86vap6UgVGnn9orOSO6btrddtaF/ACZfNE5PXAGrrPhOkmlMstae5d
         XYt/Dj5iWl/AmoNO9AtH4paUnG4g1v1dN3OJUa599AQA9m9Pm+2yB2vdSnICfpTmykZF
         HZqS5DqQ+BB299Tgs3XDvBxT9I7cFeE6Gq+0KFJizUl4M4YPpZl0ovP1nL6ccYtciDUp
         GbnHGbnhCiu0xhefJlMSjOisCIlNwfIuhazUdmsjSUZkbxgEAcPlKUJ6/wLH9N93ziQl
         6iM0+oZIvW5C8+HbdgU366HKqjLyxybfV/498rGrfkbhNqUTHmzv27pMZglUdMa5iYTE
         0Zeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751970; x=1797356770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=rjCXKzGW7lJ8Lpl0vMpjTiag0yJbYAANkMy1vTEpeh4y1hI2tiCAixj13cW/k1vpNP
         QD0tH+ulQKLjiySc7B+bF88UuxRfE75A1K2jZncSlHUAXBWJTcjiNKpGW5sdsJVK65V6
         L30koFqp8enD7XKw1+MmzZEVW4QNBFxPP6GuaHDGQN6imMGOjUbFFzu1OjVnD2eE8Yay
         wx1PM0GpjOhUbyyY1QHDykkvNS8QkjDz4Ip2dze3sGCXgxT0EKc3lgVCva11FRao2HE8
         kBi6QHwT/542i7CIZdV0GxLY7blNrrdZZp5ZULv3hzKm/M3GmVRIiJKw6W4ax3IyzTVU
         xhMQ==
X-Forwarded-Encrypted: i=1; AL+hErEm0zEbIMd6ZJlBzO30j4M5hU6+XSRT0B9yUSjV869NHVJwV5/+1TxC4uKofViQvRH7sCe3mXBwgE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOGJnIWhnA64RyRrfq75E0+GfIBgxHZk7tyAVTJ1fqWJoeb0fX
	81Ub8UBMVmEEjLCIq72adwrAQA/TgbsCtPk8FWi1AvlTE6H5M7vtNLfe
X-Gm-Gg: AZFdTZfssgLM/DWgG2epYD0OmUoIMWCuGlerhqPC9quoN7JcC3xaPPnnHPZkJR6Tk07
	3TxKXjntAbBjsJkZj7BVwqIA/hmYtgvsXXB5/EGfFWC6johxn3FOd0Pyngj/RRAzHllv83CgmtX
	gZeWboh4ZdF8n70UCZ42KPxaiF4ndghR1otbOVxbVS1lDDn6KKopfCpAM4FqyM4IAiVFsx0EluH
	01x1UMcV4BHhAHJ6zpe/OSVeCRNlgxEjOBUDh7YPfTvWQ6GtbeE6SPiY+orWiGl6uPcOVEiPshw
	cVJv1OhrGiohyJ3rlAlSqAPj51q+Z7rG4hEzc6ebaROn7giJrW8dpiNldAnFqrDJ0+IwmkMzEEL
	fQB+JHUCZOh0P0Z4mYxf4Brc0IFd61ITA25M6DPusMT94UZ9q6ix7LihfynDhDuj+Sh481WxuQF
	YnWim/Z5udxz1s/SApfdQqdjeySCzkDK4x7Bs4rikChL9Ada9jOjoEBONPJeHaySTO4eGnuvnN2
	UjNTXv0OrYRAb3Ss6dtGQ3oTo9o5PY3mMuc6hRxIJUthfQiCPCnetMoKM5Qi2uUNeyRPVqdfN5V
	H9SraTYJF+aj80fZYhC9VGSR
X-Received: by 2002:a05:6000:2997:20b0:492:b1c5:6db4 with SMTP id ffacd0b85a97d-4e04c020eddmr83806f8f.26.1796751969981;
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:09 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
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
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Tue,  8 Dec 2026 18:45:46 +0100
Message-ID: <20261208174557.468649-2-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

