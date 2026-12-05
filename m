Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480710;
	b=gSSIeJqGSFHKM1ECrpMBDIlg8HUalVqwZSxL0YvqAbsg/Wv6t6TcBHR23c2TkeFa6xUS
	 y+IJfIS5lWa4B4fgYbJUV1rPmtHHaExWgJdVxYWqT0avAuKLfje0454s7y7FIcAiaCo0i
	 H1T3J/vxceduz07k5ZI6rzrGksNj2LLIUkGoX05ofpKiKpqFIots9QzDyd48OPOLuTFQM
	 qtldk+oX+nNfLK35IU5k3Ru9RE+/6sepC2LGcpn5n/YzrE/avGtUA14JGCyHPuXMB+8hq
	 y0HsjWaGtKTcYsKElbrBGCK9Ijmbr1K9kG7Bh1KrYpm9utuRW2WzMpoMJihAQkS+SMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
	b=GJ+p2v249V9AJxfEvEa75jL4N0LTGA48Ozb1IUE0BAREhTqblU/wMKtpWEIYPQi5QvpE
	 MdJvJ0CJq4erGJiCSrnQnyEbTZMlxdjFBzR6G1TCOc+6Mc8uu6FgSqVxFnSc3ZRg/dqV3
	 l4aqmvkADokBRyUWO03xT6masNantjSQ8HCVVucEHEoKq4xg1YhD59d6Df4ss+7Sn6osp
	 Dfu/YTrumRsVN0VqEjZONDM8SI0f6ik/z7Rg50ggVvTjXmenDeBaTmPhgsXGi2dsxSv7m
	 vCCzAybuQxitROUnZ5ikPaDBfaKYrbZVVSRwF+3B62z5xkskWBqfTYI2i2vTe9RB1yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0INwvZN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B6BB606B3CF
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 14:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B6BB606B3CF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0INwvZN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e47347279so1284818f8f.1
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 06:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480709; x=1797085509; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
        b=N0INwvZNmW/SEMzr0oe9uBq2kiDzhENaQGzdWfr7BT2ZUu0Z4X2McqsEoMa7SWVpNa
         8QpZ7vvWpmxviOnwjLMBw6YBlYbo8it+OC+6/ySP9sM+XzKcEhLBI3J2FJx+l6qMHeyR
         Gu/+wba20hbbULCI5URQ+K9HVOjGlQaX5XAIHHr21VTI3pANzr04I6YmRxIutsSFCB5D
         fCulXVCMKtV2+Gdr6nz0G3VJnHX2gGyfmQ1UzPDHV5ptvb8uUF6Vvnca02CaJ41dd/cu
         AOnBJ38H2lPglidBGn3/x69vU3a4zTRj5olsjUMpmmXzYlSiHwyYHIG9WQJjbh83E3pW
         l2dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480709; x=1797085509;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R6G5MP4TNY3aNjpg9J9gijvOXQ68NlXMKju5CCtOQns=;
        b=YmM2C2uuQ6Ht1pWPM7mvJH62PZkmuGw77pTk8K6h02tJH7QpMg5DL4iJw1g8OfOuNn
         LQirsMLwXBa1PJCt6NFuGy4JG1pJDg50++WSqCCkDVUu6DQGO1v66x5byc4DKASEWdU+
         anH5pE68UmK2DVoxepez9JVGYK8ahpkvH93azzkHecspEamy7Nlo8g0QhIeVjAOp2lVv
         d06oIfzx4xbbL7mS8x5+651kcFlP/m67H2ezGMG5r7X7LsYnIb+vkRW9/h8e1KasEIFw
         SUYFl0Lsv3pRiYbpAj8O1B5WUreFz680xuy/JVznic1LYnou+s5iTk2Uf12fMrtjlSFD
         Nbgg==
X-Forwarded-Encrypted: i=1; AL+hErHbtF/XXPzM+8JcAJGNcmCEbwbDieEYDvbft6OaGm1ML3KrSRKhx4mRnxQaygcNRAjBNx5w1e9kn3M=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/veyTCcCapguk0/SIzFp6pIdEwH9P13illHgxscHW3KffhCP5
	vYoH9Mrd9Fq8jGogvoJAKe58YHng9nGkygh4160VpBl3r6hAt1MPUPaK
X-Gm-Gg: AZFdTZeOsohFN87oeJMAmkf2hZdLuM2nyLIYnUVv2Gul40UTBVIxVlsQujKn3oSeaM8
	ug3+D+6wB3MI/WxQieMPsM7KzV6/hjEDDZw+DCUkOf9ZvNb8xBo6OGIn/GHQamXTzlNyS3sJdHA
	4dZ/q+JFv1Vu/87KaUScFxiaGpDgsn5ys0DbAPY/daK/+EcwXbDDbx5Ciii627K6WQnq/P30n12
	Qg76glKP1OhwCy/XIsuVukZhkngiMDH4Wm+gu1GWeX5+ZTHxw5fBEWd6wQW4TK2rPMfx7ax2yRP
	k1eJiQIA2RAoVQv5YNOruD8uL8X7MftbaIYdmIbAWQPYVVb+aLbWVegRiKFA6/eiPE60XRCz603
	VtxqBNmwpDVjNVSHeJNAtPI69ASOB3y7LoSPCifK3lZEm72OZLuajjllU91j5Qeos+XThhFLEvG
	bAEYJmBLUHZJOnsxcQ+nG3E+eEquLs5/5mMAxBqFiupWhXluGvKPh3n0yMwFJZDrboWfO9Q6COr
	Pect5AkFAhebML07oE9WgLPFJqAsDJZQL7l5uCVCYZoJGrIUGLoTqvwXEjNkPYV9I1CnqWvEbkg
	wtunve+4oAtTm+F8992WqpEI
X-Received: by 2002:a05:600c:1f95:b0:4bb:6375:aa41 with SMTP id 5b1f17b1804b1-4bbeb8f8b57mr101930845e9.27.1796480708577;
        Sat, 05 Dec 2026 06:25:08 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:08 -0800 (PST)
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
Subject: [PATCH v5 11/12] ntfs: support the fileattr API masks in ntfs_fileattr_get/set()
Date: Sat,  5 Dec 2026 15:24:10 +0100
Message-ID: <20261205142411.164484-12-koray.fra@gmail.com>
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

Add support for the new fileattr API with masks in ntfs_fileattr_get()
and ntfs_fileattr_set().

To check for unsupported xflags in the masks, add fileattr_fsx_masks_ok()
helper and use it in place of the previous checks in ntfs_fileattr_set().

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/ntfs/file.c           | 67 +++++++++++++++++++++-------------------
 include/linux/fileattr.h | 31 +++++++++++++++++++
 2 files changed, 67 insertions(+), 31 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 68e66e7912ca..f20fa46c0d61 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -185,6 +185,9 @@ int ntfs_fileattr_get(struct dentry *dentry, struct file_kattr *fa)
 		xflags |= FS_XFLAG_CASEFOLD;
 
 	fileattr_fill_xflags(fa, xflags);
+	fa->fsx_xflags_ro_mask = NTFS_RO_XFLAGS;
+	fa->fsx_xflags_rw_mask = NTFS_RW_XFLAGS;
+	fa->has_masks = true;
 	return 0;
 }
 
@@ -212,65 +215,67 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 {
 	struct inode *vi = d_inode(dentry);
 	struct ntfs_inode *ni = NTFS_I(vi);
-	u32 allowed = NTFS_RW_XFLAGS;
-	u32 readonly = 0;
-	u32 linuxflags = ni->linuxflags & ~NTFS_LINUXFLAGS_MASK;
-	unsigned int new_fl = 0;
-	bool forced_immutable;
+	u32 linuxflags = ni->linuxflags;
+	u32 rw_user_mask = fa->fsx_xflags_rw_mask;
+	unsigned int new_fl = 0, mask_fl = 0;
+	unsigned int new_linuxflags = 0, mask_linuxflags = 0;
+	bool forced_immutable = false;
 	int err;
 
 	err = ntfs_emergency_state(ni->vol);
 	if (err)
 		return err;
 
-	if (!fileattr_fsx_ok(fa, NTFS_RW_XFLAGS | NTFS_RO_XFLAGS))
+	if (!fileattr_fsx_masks_ok(fa, NTFS_RW_XFLAGS, NTFS_RO_XFLAGS))
 		return -EOPNOTSUPP;
 
-	/* chattr passes the unchanged read-only flags back to us too. */
-	if (NInoCompressed(ni) || NInoWofCompressed(ni))
-		readonly |= FS_XFLAG_COMPR;
-	if (NInoEncrypted(ni))
-		readonly |= FS_XFLAG_ENCRYPT;
-	if (fa->flags_valid &&
-	    ((fa->fsx_xflags ^ readonly) & (FS_XFLAG_COMPR | FS_XFLAG_ENCRYPT)))
-		return -EOPNOTSUPP;
-	allowed |= readonly;
-
-	/* Case folding is a read-only, mount-wide property. */
-	if (!NVolCaseSensitive(ni->vol))
-		allowed |= FS_XFLAG_CASEFOLD;
-	if (fa->fsx_xflags & ~allowed)
-		return -EOPNOTSUPP;
-
-	forced_immutable = ntfs_is_forced_immutable(vi);
-	if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
-		return -EPERM;
+	if (rw_user_mask & FS_XFLAG_IMMUTABLE) {
+		forced_immutable = ntfs_is_forced_immutable(vi);
+		if (!(fa->fsx_xflags & FS_XFLAG_IMMUTABLE) && forced_immutable)
+			return -EPERM;
 
+		mask_fl |= S_IMMUTABLE;
+		mask_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_IMMUTABLE) {
 		new_fl |= S_IMMUTABLE;
 		/* Do not persist an immutable bit derived from the mount. */
 		if (!forced_immutable ||
 		    (ni->linuxflags & NTFS_LINUXFLAGS_IMMUTABLE))
-			linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+			new_linuxflags |= NTFS_LINUXFLAGS_IMMUTABLE;
+	}
+
+	if (rw_user_mask & FS_XFLAG_APPEND) {
+		mask_fl |= S_APPEND;
+		mask_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
 	if (fa->fsx_xflags & FS_XFLAG_APPEND) {
 		new_fl |= S_APPEND;
-		linuxflags |= NTFS_LINUXFLAGS_APPEND;
+		new_linuxflags |= NTFS_LINUXFLAGS_APPEND;
 	}
+
+	if (rw_user_mask & FS_XFLAG_NODUMP)
+		mask_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
 	if (fa->fsx_xflags & FS_XFLAG_NODUMP)
-		linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+		new_linuxflags |= NTFS_LINUXFLAGS_NODUMP;
+
+	if (rw_user_mask & FS_XFLAG_NOATIME) {
+		mask_fl |= S_NOATIME;
+		mask_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+	}
 	if (fa->fsx_xflags & FS_XFLAG_NOATIME) {
 		new_fl |= S_NOATIME;
-		linuxflags |= NTFS_LINUXFLAGS_NOATIME;
+		new_linuxflags |= NTFS_LINUXFLAGS_NOATIME;
 	}
 
 	mutex_lock(&ni->mrec_lock);
-	err = ntfs_ea_set_linuxflags(vi, linuxflags);
+	new_linuxflags |= linuxflags & ~mask_linuxflags;
+	err = ntfs_ea_set_linuxflags(vi, new_linuxflags);
 	mutex_unlock(&ni->mrec_lock);
 	if (err)
 		return err;
 
-	inode_set_flags(vi, new_fl, S_IMMUTABLE | S_APPEND | S_NOATIME);
+	inode_set_flags(vi, new_fl, mask_fl);
 	inode_set_ctime_current(vi);
 	mark_inode_dirty(vi);
 	return 0;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index d62b1cafea84..d237465153ac 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -129,6 +129,37 @@ static inline bool fileattr_fsx_ok(const struct file_kattr *fa,
 	return true;
 }
 
+/**
+ * fileattr_fsx_masks_ok - check if fileattr masks and values are valid and
+ * supported
+ * @fa:		pointer to the input request
+ * @allowed_rw:	bitmask of supported writable FS_XFLAG_* flags
+ * @allowed_ro:	bitmask of supported read-only FS_XFLAG_* flags
+ *
+ * Used in ->fileattr_set() by filesystems that support masks on set, instead
+ * of fileattr_fsx_ok().
+ * See Documentation/filesystems/fileattr.rst for the full filesystem contract.
+ *
+ * Return: true if @fa satisfies mask invariants, only requests modifying flags
+ * in @allowed_rw and only contains supported xflags/values, false otherwise.
+ */
+static inline bool fileattr_fsx_masks_ok(const struct file_kattr *fa,
+					 const u32 allowed_rw,
+					 const u32 allowed_ro)
+{
+	if (WARN_ON_ONCE(!fa->fsx_valid || !fa->has_masks))
+		return false;
+
+	if (WARN_ON_ONCE((fa->fsx_xflags & allowed_rw) &
+			 ~fa->fsx_xflags_rw_mask))
+		return false;
+
+	if (fa->fsx_xflags_rw_mask & ~allowed_rw)
+		return false;
+
+	return fileattr_fsx_ok(fa, allowed_rw | allowed_ro);
+}
+
 /**
  * fileattr_has_fsx - check for extended flags/attributes
  * @fa:		fileattr pointer
-- 
2.56.1.dirty

