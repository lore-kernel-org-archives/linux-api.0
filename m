Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687560;
	b=a6BIrIK0QHpB/A+EkHuDO6XTFvzfwyqgmJfMxbGy9jYseXK/CLb6i+fRBQ4oIhcP5PoZ
	 HdxO9bLGsYl1saLTb9JWZI1SyNvJb82MHiB8c7FGHjpGBVWCmxdxUO7HvmINlEgYCjBCn
	 b2FCw5QbMzXpcjaJZdWcTBDCKJJ/i3h1H7BeNRM4QnzF/GdWSk+6C69gv9FBqJC61We/z
	 VT84c4EoBzlH4OW3aBp5uzdlc6UNxVbp2GHJShZVk2LLEWTvXrndEbpXc7iLS/dYD1hLS
	 3WuqO3ylUAyP5Q/T9OLeGlsFmGdDJYPEuy03kgW7HGAdEePu2MjbujAf5GH0toqhHeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
	b=cmxkTyLifPpuhUwXWMvnpuyGOzOzDilCKfadqIXy3WgNqLZDsqv/o/32tl9nlrS6gHhr
	 L/GysYde5tsT0iHnesPCP/Jo9SpyQo/f0Jr03Hqs6BCGaIc/Ft7OepayHJk3szr3l0T56
	 i2tEL1jEN995xN1Qt3133xjGW44z2O/t6JK2Ak52tgHtiQmk/P4xZSk3ooxPriQe/SRTO
	 WFsga30lYPVT5oi5sjihA8eZRhpLzXiryHkZFKzuhXjhnAS0605aai9i3CKS0ivFDzg1R
	 lyvR9G466wWJUZxz5OJMNHfGRgdUFHAlaG7emiPjH9/b8YNVpxzuZP4qgZYP0HnMcCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKUXiCEE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C418A60718F9
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 23:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C418A60718F9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKUXiCEE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso2875425e9.0
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 15:52:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687558; x=1797292358; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
        b=fKUXiCEEoDafsOZOU3wEC1InOsKtdswsU2nl+qfPDHyYrYS0/UjOJfnucjHP+hhmKW
         wZLUmKXabFzXUBTPHPVpnj9WuIlcJsruvgM1Itb27WiC0E0dBrpVV2PztX/Ngi+S2pOE
         0E3T/VTdKzUta5s2P/OynW/nWCYkMWbW5IWZPXQ2/4u0VzKxzSC19w9bxixd+n09Xlfa
         YrQYCLD/873DbVmM58eah+4kr+jVA402vRTGOcaRYt4wTijs/Tl9GA+kRJpA7fAWoEx4
         AwSWDo9b124p75+GlFuIJkWz7/L0VGqjW1kIQPWMs/ESvYIxVoA7RaHEOcAMU0p1z9WY
         IOwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687558; x=1797292358;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ATruA8IjEwpgL3Jwf4kb6ZRgUp8nIyt2k3pDt0ZXzaM=;
        b=F1GruAtF6Wel5uGg7M+cCdWpQZGF9hCULYwTaBcuHj5VJDIoHagAGDZy40AM6mq5RX
         RDls9MlVv2nGoErtWTI/4mMLzZ6OyhnHzUzqZswHZ/pIWNQJM8I3pn96b9sF9n9OywgI
         lShiQuFRV2PwRpzUVxP+cIHCcUZs9nA494j9WlujHRw4yqkaqjL/EVdidVDi0f6zxQFY
         PJPHyJtdKvOC4Qb05nTDCJ91NS4iGl6pWOSwfWheOZiJrqkyiqSLdOn6RRahKTMqg1aF
         aexSa09nTI4A/2lKHzKbrCzBAx+R36uNjsuU6xpNe1FZ99DhCMjMk+h7j7M0PM2wZocE
         F0xQ==
X-Forwarded-Encrypted: i=1; AL+hErH6DeE+nhzmS5s6/XQHXgjABy+Qijx7x+eFp2DvSfyoBOLDrHpG+6E5ANh26wCrf/Y6O9Als0dA9eM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8H7KRJ76FU3DQ1kXY9Txy8JvmEMTgN12WmjAejCvziSxBvUcAh
	Dl7pK957K4mWzACu5kr8UBNrEt/Dz3ID7R9ZTqG+wX7/GpnG7/O98CeS
X-Gm-Gg: AZFdTZfD+NCEM/BfUV89JB4Zp7CZ7HV/KVB+s1FZESuPLGbFoXLNNq+fANHPNMB9uc0
	/PbSjwJLH4GPuuIQKICwVd4G6Doi1hrdILslIyqvCiA3Go6MxKvUnFiUTVUX6LLowLFHE6YaYbk
	Rynfq6PlgdIiXt1SFiiWQv920zgi5a4Oj2LVBanQSva3Nm56F5eay8xIc0MFHdWL796llSBHuNC
	eOLryNPmbRGaBg96LieaRjdYmOk+CL7b3SD0e1HoGY+/d/C9ia9NOayFojnazqxukjCtp+YnYv+
	M5VlpArzRUQTuDN/WJ9y6nec1LiehYLI0M25A0rgBVUKCat8vsfP3eTFFTtpEc5394rYyibL91I
	IweElFdJAkGaAjcvKUPDjUq/wxvnxSXA+ibrHm8ca3cfAWa1LxZVygfSnYiWu+rA18/1/+oG7Tz
	5R1yYYWWCxhtISB6m4I5nGZOrFy0od9pq/XQbgObLHvEe/pRuNs77lY2CzaVm130Im6BPKrtTyl
	t+KIpfjoCK1FJw5ezjR1Fv4c6uKXANJt2CXRBTHa/HW2lV8kbtS+OdpGSL6TTGAmuWPiwH0BAsK
	pYk8izyMDorDOse1Kl6ZYUCM
X-Received: by 2002:a05:600c:5253:b0:4bb:5e8a:7c9c with SMTP id 5b1f17b1804b1-4bc06c688d3mr22628435e9.7.1796687558119;
        Mon, 07 Dec 2026 15:52:38 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:37 -0800 (PST)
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
Subject: [PATCH v6 10/12] ntfs: switch from flags to xflags in ntfs_fileattr_get/set()
Date: Tue,  8 Dec 2026 00:52:03 +0100
Message-ID: <20261207235205.2180813-11-koray.fra@gmail.com>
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

Switch ntfs_fileattr_get() and ntfs_fileattr_set() to use FS_XFLAG_*
xflags instead of FS_*_FL flags.

Add macros for NTFS specific RW and RO xflags.

Add fileattr_fsx_ok() helper to let filesystems that support xflags
check for unsupported xflags and value fields being passed.
Use it also in fileattr_has_fsx() and update its comment to say by whom
it should be used.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- use fileattr_fsx_ok() in fileattr_has_fsx() and add comment on who
  should use it.

 fs/ntfs/file.c           | 48 ++++++++++++++++++++++------------------
 include/linux/fileattr.h | 37 ++++++++++++++++++++++++++++---
 2 files changed, 60 insertions(+), 25 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 7882e256133e..68e66e7912ca 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -150,6 +150,11 @@ int ntfs_file_release(struct inode *vi, struct file *filp)
 	return 0;
 }
 
+#define NTFS_RO_XFLAGS (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT | \
+			FS_XFLAG_CASEFOLD)
+#define NTFS_RW_XFLAGS (FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
+			FS_XFLAG_NOATIME | FS_XFLAG_NODUMP)
+
 /*
  * ntfs_fileattr_get - inode_operations::fileattr_get
  * @dentry: dentry to report the flags of
@@ -159,27 +164,27 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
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
 
@@ -207,8 +212,7 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL |
-		      FS_NOATIME_FL;
+	u32 allowed = NTFS_RW_XFLAGS;
 	u32 readonly = 0;
 	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
 	unsigned int new_fl = 0;
@@ -219,43 +223,43 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (err)
 		return err;
 
-	if (fileattr_has_fsx(fa))
+	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
 	/* chattr passes the unchanged read-only flags back to us too. */
 	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_COMPR_FL;
+		readonly |= FS_XFLAG_COMPR;
 	if (NInoEncrypted(ni))
-		readonly |= FS_ENCRYPT_FL;
+		readonly |= FS_XFLAG_ENCRYPT;
 	if (fa->flags_valid &&
-	    ((fa->flags ^ readonly) & (FS_COMPR_FL | FS_ENCRYPT_FL)))
+	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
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
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 3c5727fe45ba..c57b0482fb07 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -101,18 +101,49 @@ int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa
 void fileattr_fill_xflags(struct file_kattr *fa, u32 xflags);
 void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 
+/**
+ * fileattr_fsx_ok - check if fileattr flags and values are supported
+ * @fa:		pointer to the input request
+ * @supported:	bitmask of supported FS_XFLAG_* xflags
+ *
+ * Used in ->fileattr_set() by filesystems that support setting xflags but do
+ * not support masks.
+ *
+ * Return: false if @fa contains xflags not present in @supported or if any
+ * value field is non-zero while its xflag is not in @supported, true
+ * otherwise.
+ */
+static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
+				   const u32 supported)
+{
+	if (fa->fsx_xflags & ~supported)
+		return false;
+
+	if (fa->fsx_extsize && !(supported & FSX_EXTSIZE_MASK))
+		return false;
+
+	if (fa->fsx_projid && !(supported & FS_XFLAG_PROJID))
+		return false;
+
+	if (fa->fsx_cowextsize && !(supported & FS_XFLAG_COWEXTSIZE))
+		return false;
+
+	return true;
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
  *
+ * Used in ->fileattr_set() by filesystems that support setting FS_*_FL flags
+ * but only FSX_COMMON xflags.
+ *
  * Return: true if any attributes are present that are not represented in
  * ->flags.
  */
 static inline bool fileattr_has_fsx(const struct file_kattr *fa)
 {
-	return fa->fsx_valid &&
-		((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize != 0 ||
-		 fa->fsx_projid != 0 ||	fa->fsx_cowextsize != 0);
+	return fa->fsx_valid && !fileattr_fsx_ok(fa, FSX_COMMON);
 }
 
 int vfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa);
-- 
2.56.1.dirty

