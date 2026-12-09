Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827219;
	b=bLnRt1axB5YnkyfGpkaj3+IqcsC+tmfZcmWYFtKMaq8nSam5qsjR2mf8k83J0Yl8MW8M
	 b/VA+GIvTNPE9GZ9GUjLS44q9JSeOYCzIendd63WVkhCky5gqTFjHArvyBvDfb0IiigxN
	 eb3gjmwrdfz33rbbYTYDwkRv/+7/CRSJ3VJPTUmBrMT0dT+iMG/54WMgDdwSqE3Bz+AbM
	 WcdG57KfE3idxTJvVl31KI2Qe+yD59W3o9YHE1DgvWSwkGWrGkr+jf6M0DcEi/MfqXaGw
	 WhVKh1etuDhlc+ALl1Xia0T9IghAOKR172Ad55hMPkYPMKPdhor3NC0yzc0GBb1v9Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
	b=cx6SCbyfJCkKFvj1qnD9TI7IQ6ibjvEBjpw0OZrwAhINHG/05181CigoWRZog5Z1yY7k
	 +d13qKDvipqVsIEpqwJfrU8+Oyn+DzxIcd3mI5PlNBiIn7EUU1zx/bQYgpO43U5LECtBN
	 sll+TeEiDWgg0iCOEMKCp8Ga6RPwNz88wLLplcsp9sI7WReXnRjmHUb/diJWF2OIKOgyj
	 nxjW/tlF2cZj5W2xA9enJ3Cm8L4XoTo/iUQIgRLQYPScLKIzan0ADRuASktJU2TNKQnp9
	 WBqkIsrsryXIKnn3N4KMLkfnkmKZ9QDuWHqz9IA3pF2YxYI74Kqo+TRN+1fOSMxTCpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xt8ctgk6;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88003606F7E3
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 14:40:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88003606F7E3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xt8ctgk6
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so8766595e9.2
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 06:40:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827218; x=1797432018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
        b=xt8ctgk6acOQf9x4ki6gaXJRRoxhRDK1Tn9e31E4QsFFHa8Gxm5dZW2JNfBeUoiSVm
         OIXsNeGyIwiSAcmqpgbaysVqXzye35bLDi5LptYV4AoHkdhMSn8ZE99l2MToSFdlXWlk
         xRu/XPdquPfk3XJUquSyDvYLISgXoQIVmQVPr9ruhPbecd5BecTHsMoy10CmMVVcE8N+
         BCs1O5p3pHUoGBxpVN2y3Q94X95do/9QB6I139PdkjmERrURlaKlBcCZg9+jewKNPkb9
         2jz3BQdDAPtP4e75lVWzOcoMUnH5SLwcabJvZxmD9uasNIIi8+RwlwrL1hSFV5CATgn8
         TpNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827218; x=1797432018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2cE2jHP50vKkFh5LspuRFBrT+ZkcWOgjc59dBblvXAM=;
        b=A/nCYIbPzs3oCRiJ1YkrvSQ6MQ0g8kx9X+d3YQ+qmrtiISX1IIATUxuBNcImyHZgbd
         C5yPlYdOPYb7aHAf5Ga1Hm1msWM2ZKg/nELi2mGy4H4TpwjSu0N/5f+aZh50ryP7dcQt
         jIbvkiP59jYnL4/XFH+1SiDHEbL6tlilo+N623of1scVTu4lPr9iTLvlT2CABhBgRaLB
         LYZvLJImu3oTFN1iodLePQ7C8N+xHqzIFtECW9IPR8XHDdyRZDoXjOUVzebBUWdjS8P5
         frj67qrTc9Z2sebKRuXdfNDzVA21hzfovJ4UST7QRpJNxRHoyhtqu44oJJ3eyaufBIeQ
         Lp1A==
X-Forwarded-Encrypted: i=1; AL+hErHaBkiv9i4GqTEsfVP789ahPLRg2V1fUeQoGij+vbQAFl905xGAOhXuvxELiAg6ABy+AnHRYuXNNjQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zFLK7P3geggc45m75XGK690cT+GrKdIjX0FetwYAHrLt5d1CJ
	fT7UvFe6E7NYDGjMesTh7ukIlgXev8wTcJsZzClM0q6U+P/9ufExCVt3
X-Gm-Gg: AZFdTZe+jTG33NnuFgrdSKxD13uLD6VXdh4AFNAINkpna2yH5zoo6j9s3dP4BCZbGvs
	32hK7WaZtTMzRSKot3A4je2mDVU6G1wg+5ykFQyyFKX5uk56qAo94JIJwU7phRieCRZ5VCwGevt
	01HtOgqDdrDZzYR98auBVbP7POZrY0RqJQTvVRfXv04SMeDsFgTaKSZXrxvbQRGksSKAlZuh7vf
	dTZ0hWwcahFT82f/j84kii7K0GGJ0iMJ1JOaff72KbQBp0DjS4Ep3Goz5j0hn84zicG8TuIO4gk
	j+8i4d1NCUYZKVQ2ta4YRYT3EUEYjgpy8pKf0owzrhcg85hytt+Cgyh5VkJ7cyHgJx7qNluZYZV
	cHZ/3R0MeUgXJ8O6Lrl4bYEwCb25QuQlTnl1XFkbk8T+T1W7+P+fwWJSSHLylJRinOV27QXb1j4
	uOoaFuoUhgU0K2D4InsMRO7hx0yJNXNiLlblkKXcE+zU6jsXwALoo8I/paj51HLFsFdCMlbdcFP
	b8PNJbaqtWieSwQDtPatbFaOc9u20BHCS8/2+QXlPjt6ysNBCNimwVH6I4wClnkqnRgQ3sOMdu6
	kXyg1ID1aIsmfY3BhF0uz+4T
X-Received: by 2002:a05:600c:314a:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bc0ed14c47mr54606315e9.7.1796827217764;
        Wed, 09 Dec 2026 06:40:17 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:17 -0800 (PST)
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
Subject: [PATCH v8 09/12] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Wed,  9 Dec 2026 15:39:48 +0100
Message-ID: <20261209143951.211723-10-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
advertise them too, in preparation for upgrading ntfs to the masks
API ([1] and newer versions).

Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
following the FS_XFLAG_CASEFOLD example.

Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
FSX_COMMON, following the FS_XFLAG_VERITY example.

Since during FS_IOC_FSSETXATTR and file_setattr() (with or without masks)
the VFS strips FS_XFLAG_ENCRYPT and FS_ENCRYPT_FL (because they're in
FSX_RDONLY_MASK and FS_COMMON_FL), ntfs sees this as a change on already
encrypted files and rejects the operation. Fix this by checking for
fa->flags_valid. (This doesn't happen with COMPR because it's preserved
by not being in COMMON).

Also add FS_XFLAG_COMPR in cifs' cifs_fileattr_get() so it is reported.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v7 changes:
- add FS_XFLAG_COMPR to cifs_fileattr_get();
- correct commit message for fa->flags ntfs fix.
- (drop RVB because of these changes)

v6 changes:
- remove ",ntfs" from title.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 fs/smb/client/cifsfs.c   | 4 +++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 5 files changed, 20 insertions(+), 6 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a56363299b57..42abed47e1ec 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags)
 		fa->flags |= FS_VERITY_FL;
 	if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
 		fa->flags |= FS_CASEFOLD_FL;
+	if (fa->fsx_xflags & FS_XFLAG_COMPR)
+		fa->flags |= FS_COMPR_FL;
+	if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
+		fa->flags |= FS_ENCRYPT_FL;
 }
 EXPORT_SYMBOL(fileattr_fill_xflags);
 
@@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags)
 		fa->fsx_xflags |= FS_XFLAG_VERITY;
 	if (fa->flags & FS_CASEFOLD_FL)
 		fa->fsx_xflags |= FS_XFLAG_CASEFOLD;
+	if (fa->flags & FS_COMPR_FL)
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
+	if (fa->flags & FS_ENCRYPT_FL)
+		fa->fsx_xflags |= FS_XFLAG_ENCRYPT;
 }
 EXPORT_SYMBOL(fileattr_fill_flags);
 
diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 50be49f4c913..7882e256133e 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -227,7 +227,8 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		readonly |= FS_COMPR_FL;
 	if (NInoEncrypted(ni))
 		readonly |= FS_ENCRYPT_FL;
-	if ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL))
+	if (fa->flags_valid &&
+	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
 		return -EOPNOTSUPP;
 	allowed |= readonly;
 
diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 3ff7295908f4..3c3ec5ec198a 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1305,8 +1305,10 @@ int cifs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 	u32 attrs;
 
 	/* Report the cached SMB compressed attribute as FS_COMPR_FL. */
-	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED)
+	if (READ_ONCE(CIFS_I(inode)->cifsAttrs) & ATTR_COMPRESSED) {
+		fa->fsx_xflags |= FS_XFLAG_COMPR;
 		fa->flags |= FS_COMPR_FL;
+	}
 
 	/*
 	 * FS_CASEFOLD_FL is defined by UAPI as a folder attribute,
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 724a71287b74..3c5727fe45ba 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -11,17 +11,17 @@
 /*
  * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either UAPI
  * flavor. They must NOT include flags that are read-write via one API flavor
- * and read-only in another (e.g. CASEFOLD).
+ * and read-only in another (e.g. CASEFOLD, COMPR).
  */
 #define FS_COMMON_FL \
 	(FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
-	 FS_PROJINHERIT_FL | FS_VERITY_FL)
+	 FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
 
 #define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
-	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
+	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
 
 /*
  * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
@@ -29,7 +29,8 @@
  */
 #define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
-	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
+	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING | FS_XFLAG_ENCRYPT | \
+	 FS_XFLAG_COMPR)
 
 /* Flags to indicate valid value of fsx_ fields */
 #define FSX_VALUES_MASK \
diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
index 337bb00b0e64..54d970dd30dc 100644
--- a/include/uapi/linux/fs.h
+++ b/include/uapi/linux/fs.h
@@ -295,6 +295,8 @@ struct file_attr {
 #define FS_XFLAG_CASEFOLD	0x00040000	/* case-insensitive lookups */
 #define FS_XFLAG_CASENONPRESERVING 0x00080000	/* case not preserved */
 #define FS_XFLAG_PROJID		0x00100000	/* project ID */
+#define FS_XFLAG_COMPR		0x00200000	/* Compress file */
+#define FS_XFLAG_ENCRYPT	0x00400000	/* Encrypted file */
 
 #define FS_XFLAG_HASATTR	0x80000000	/* no DIFLAG for this	*/
 
-- 
2.56.1.dirty

