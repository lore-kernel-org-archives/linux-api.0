Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248486;
	b=bjFBL7WXLMKhgaPUxsxlq5GafNBBpIlpTtlsRxbq44fBcbBQB+4VeHuMNXaP+FoBjFpW
	 f+iXIrwLJHYZ32SxXBliJLCxcNJN3/PSgyMppnByN+T21X1urSG3fAqd1wSQtr2WwQiKW
	 Ykei/XPOqz7XmMSrpz12V5MB+YFGDZPdKThtroPOb513n3fxuwejXFti69Y6sT5BK8PPS
	 jYyo7/QSUaweJrChWXZpRrIl7rmNXeL/MSsaI9U0r4wpLiDyaUk3ae1RLEaR9sw2a91Er
	 XucXsiqwdMbwpVpTyv8UFkAUQInb2UdqOgnGmxR8ce3VQhGsj7QAE23XLpnx58h1QkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S8gtCnyDP3wAJxpBg0WoZpml7HGQJPFn3ErQslWVWFE=;
	b=AFCKzsmH8UDBwV2AC31/akVF26MbzgLA1Y9tptuM7PQRPr2veLSu5IgctufiQQYv1d1U
	 eoqPch6sY6+rwWdbmRfYfF7UnoZhQuzPMAPmkBrAn57jwhzKcCguD9hhIg4vqENHFgC3e
	 QtauEqksQljDQ8dkHgfSJ7DYeP3/2oDavM9LHVrr2LkE3KX4uQtTwMkd4qGzriwyYstcu
	 xYIZWEnHwvABGOz2p6r48Vi3GcZtQloWQL554Zgz/xLTurbvaka34X8RKR+ooMLHf47vW
	 bETNzav0FK59L/V96MRopCwLVCvzkgjY0DPR9NliPU0fjGXhelR9NfMcb8wbTVumvfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucRwbNn2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30ED7606A336
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 21:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30ED7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucRwbNn2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso129677685e9.3
        for <linux-api@vger.kernel.org>; Wed, 02 Dec 2026 13:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248485; x=1796853285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8gtCnyDP3wAJxpBg0WoZpml7HGQJPFn3ErQslWVWFE=;
        b=ucRwbNn2DLTVosVZb5Lt6JTAX6MqUSysT1QPF5018MNA8PMoHR9SD+emr2z6QeMX0G
         yeico/BIfuogyb1AxZEMTE4HKWaSYRGnPH2R1prXhqBoC/lZIuc3hKh+FXQoyHIquSLW
         GO9h77iEfnD3KvRz1FSc45D6qtkinrbSna7Sj8TO+qeUI2BGPSIBiy8zNNy6Y5a+NIzM
         97rlbquBqDQhCbByITYkCNlywhHC6PuKoS6rhE/WgWU2emAMDU417StQdJX00A1dVMgT
         SYWPAawUdYp+p66W63VzMGzsxVULkL2d0PAn8RvuaOeZ/ffPeT5UzElMWvY5N1yuSvxn
         7KXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248485; x=1796853285;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8gtCnyDP3wAJxpBg0WoZpml7HGQJPFn3ErQslWVWFE=;
        b=JBlTHd8Ao8p5uqxJ6KyZ1EDNucCr+Z6nabI27Exw+aSMrIVtc29SAeQHU5sw632wFW
         9KhuaNgBQgpINow+Vr0FCzFJRFcfOj8xuXURMad5a4sScLpoSFpaUx2eEbEwKszF+Ttd
         BLXHRnwowXBPbCuWEkrKvrCK3YkyORz67+w0+uYNEjC8GKHKso963pu3gfyDmUAiNzkh
         Hw61VwWt2cB9vkAAn4lUYK3hRpu95j3z73PARm9UNAqeddx66IaAxpdD1TqUX6qOz7Ni
         k1U0JQnWrEDV67c4gLDHMScyT5zYxoQy+dCW5sFUiQ+C7V6gAbzqf72y1FbL7KimvNpC
         /Rbg==
X-Forwarded-Encrypted: i=1; AL+hErFlRyefDWWFXUmYsRuw/SS4av2rWgwQD1xcenB4Vc/TH/XVUH/y9MFA0Jm87Hp+ixS6HZetEaBadpo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ub261wIaBTDfei/2ay6XXQhxom1wfcaN3kQ2xd4oYjScr74Nx
	4ffjgHTCMI1JOecp+G1G20RGgZqQybOuYLgYereWlT6g28xrr4btKkQu
X-Gm-Gg: AZFdTZfsbN+rir86A1YIuywx2/TVq3kEUbMqCMReg0LujyOvHrDKsoleaqimIlZ4wSf
	4kpJYHUCRFukO870v0FjtGmijy9pxCC2l63cSp3IWw9Uzd7UZ9PexagFQYn7o2vwHdg6CdUDomy
	6PogxSBAl9K233EAa3PakxgW7vKIQGId7b4xNOBK/AfTVJI/5OemY78E2HKDa3WoLR/Q+4kAmGc
	dKm4YIpWrFkJIoVWx3XnT1BtTqpZIe4GPGaUbYxO4DmQ5YHGPhNKz+EvpXhm/yLt2ExTSeMhHV/
	ed+bgduA8j6p8zfPUh0N70gmJuw2k3/fcb1W0maCod1z+NGBDDRTX6YL2/1/wCTnVkc/Cpaowr3
	GsgiK9DOg2s5LkZsxmxbngbZCV1P2qUE/EKDRml8wDfTHzcNUHGSfLaQPByGryD3XluPw7+PZkP
	zPgcBNuj6hPzxo3UJoSdrF+jSlj4hKNO+0jM+mcfzVZ1oPFo2bN7HkDFf0vIZdXwvexX7ZygIfj
	06j7Nv+NyVynpZdGaX+0Oc6CqEBJTuJjvhrIUleM9u3+WYpg61Uf+uZdw6WptrLjHnScaC3a2Dv
	/pIBmDk8/reO/WEjDMUiYpD5oZsOsHAmraS4gwn4H3NfMQ==
X-Received: by 2002:a05:600c:1548:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bb88800020mr878597335e9.7.1796248484648;
        Wed, 02 Dec 2026 13:54:44 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:44 -0800 (PST)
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
Subject: [PATCH v4 2/7] fs: rename FS_XFLAGS_MASK and shorten other internal macro names
Date: Wed,  2 Dec 2026 22:54:22 +0100
Message-ID: <20261202215427.798262-3-koray.fra@gmail.com>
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

Rename FS_XFLAGS_MASK to FSX_FSXATTR_MASK and add an explanatory comment
for it so it's clearer which xflags it includes.

Make the internal xflags collection macros' names shorter so the code
that uses them can be cleaner and more readable.

Don't touch the names of the actual xflags macros as those are exposed
to userspace so they can't be easily changed.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c           | 14 +++++++-------
 fs/overlayfs/copy_up.c   |  2 +-
 fs/overlayfs/inode.c     |  2 +-
 include/linux/fileattr.h | 19 ++++++++++---------
 4 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 0f2975c9b7bc..226ee34fde2d 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -102,7 +102,7 @@ EXPORT_SYMBOL(vfs_fileattr_get);
 static void fileattr_to_file_attr(const struct file_kattr *fa,
 				  struct file_attr *fattr)
 {
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	memset(fattr, 0, sizeof(struct file_attr));
 	fattr->fa_xflags = fa->fsx_xflags & mask;
@@ -122,7 +122,7 @@ static void fileattr_to_file_attr(const struct file_kattr *fa,
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa)
 {
 	struct fsxattr xfa;
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	memset(&xfa, 0, sizeof(xfa));
 	xfa.fsx_xflags = fa->fsx_xflags & mask;
@@ -141,12 +141,12 @@ EXPORT_SYMBOL(copy_fsxattr_to_user);
 static int file_attr_to_fileattr(const struct file_attr *fattr,
 				 struct file_kattr *fa)
 {
-	__u64 mask = FS_XFLAGS_MASK;
+	__u64 mask = FSX_FSXATTR_MASK;
 
 	if (fattr->fa_xflags & ~mask)
 		return -EINVAL;
 
-	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FS_XFLAG_RDONLY_MASK);
+	fileattr_fill_xflags(fa, fattr->fa_xflags & ~FSX_RDONLY_MASK);
 	fa->fsx_extsize = fattr->fa_extsize;
 	fa->fsx_projid = fattr->fa_projid;
 	fa->fsx_cowextsize = fattr->fa_cowextsize;
@@ -158,7 +158,7 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 				  struct fsxattr __user *ufa)
 {
 	struct fsxattr xfa;
-	__u32 mask = FS_XFLAGS_MASK;
+	__u32 mask = FSX_FSXATTR_MASK;
 
 	if (copy_from_user(&xfa, ufa, sizeof(xfa)))
 		return -EFAULT;
@@ -166,7 +166,7 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	if (xfa.fsx_xflags & ~mask)
 		return -EOPNOTSUPP;
 
-	fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FS_XFLAG_RDONLY_MASK);
+	fileattr_fill_xflags(fa, xfa.fsx_xflags & ~FSX_RDONLY_MASK);
 	fa->fsx_extsize = xfa.fsx_extsize;
 	fa->fsx_nextents = xfa.fsx_nextents;
 	fa->fsx_projid = xfa.fsx_projid;
@@ -290,7 +290,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	/* initialize missing bits from old_ma */
 	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
 		fa->fsx_extsize = old_ma.fsx_extsize;
 		fa->fsx_nextents = old_ma.fsx_nextents;
 		fa->fsx_projid = old_ma.fsx_projid;
diff --git a/fs/overlayfs/copy_up.c b/fs/overlayfs/copy_up.c
index c147ad155b79..20f369863faf 100644
--- a/fs/overlayfs/copy_up.c
+++ b/fs/overlayfs/copy_up.c
@@ -220,7 +220,7 @@ static int ovl_copy_fileattr(struct inode *inode, const struct path *old,
 	newfa.flags &= ~OVL_COPY_FS_FLAGS_MASK;
 	newfa.flags |= (oldfa.flags & OVL_COPY_FS_FLAGS_MASK);
 
-	BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
+	BUILD_BUG_ON(OVL_COPY_FSX_FLAGS_MASK & ~FSX_COMMON);
 	newfa.fsx_xflags &= ~OVL_COPY_FSX_FLAGS_MASK;
 	newfa.fsx_xflags |= (oldfa.fsx_xflags & OVL_COPY_FSX_FLAGS_MASK);
 
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae..92df4f5c071e 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -709,7 +709,7 @@ int ovl_fileattr_set(const struct mnt_idmap *idmap,
 static void ovl_fileattr_prot_flags(struct inode *inode, struct file_kattr *fa)
 {
 	BUILD_BUG_ON(OVL_PROT_FS_FLAGS_MASK & ~FS_COMMON_FL);
-	BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FS_XFLAG_COMMON);
+	BUILD_BUG_ON(OVL_PROT_FSX_FLAGS_MASK & ~FSX_COMMON);
 
 	if (inode->i_flags & S_APPEND) {
 		fa->flags |= FS_APPEND_FL;
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 09e32b84e02a..c26f70aaa3b8 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -9,31 +9,32 @@
 	 FS_NODUMP_FL |	FS_NOATIME_FL | FS_DAX_FL | \
 	 FS_PROJINHERIT_FL | FS_VERITY_FL)
 
-#define FS_XFLAG_COMMON \
+#define FSX_COMMON \
 	(FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
 	 FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
 	 FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
 
 /* Read-only inode flags */
-#define FS_XFLAG_RDONLY_MASK \
+#define FSX_RDONLY_MASK \
 	(FS_XFLAG_PREALLOC | FS_XFLAG_HASATTR | FS_XFLAG_VERITY | \
 	 FS_XFLAG_CASEFOLD | FS_XFLAG_CASENONPRESERVING)
 
 /* Flags to indicate valid value of fsx_ fields */
-#define FS_XFLAG_VALUES_MASK \
+#define FSX_VALUES_MASK \
 	(FS_XFLAG_EXTSIZE | FS_XFLAG_COWEXTSIZE)
 
 /* Flags for directories */
-#define FS_XFLAG_DIRONLY_MASK \
+#define FSX_DIRONLY_MASK \
 	(FS_XFLAG_RTINHERIT | FS_XFLAG_NOSYMLINKS | FS_XFLAG_EXTSZINHERIT)
 
 /* Misc settable flags */
-#define FS_XFLAG_MISC_MASK \
+#define FSX_MISC_MASK \
 	(FS_XFLAG_REALTIME | FS_XFLAG_NODEFRAG | FS_XFLAG_FILESTREAM)
 
-#define FS_XFLAGS_MASK \
-	(FS_XFLAG_COMMON | FS_XFLAG_RDONLY_MASK | FS_XFLAG_VALUES_MASK | \
-	 FS_XFLAG_DIRONLY_MASK | FS_XFLAG_MISC_MASK)
+/* xflags supported by FS_IOC_FS[GS]ETXATTR and file_[gs]etattr() */
+#define FSX_FSXATTR_MASK \
+	(FSX_COMMON | FSX_RDONLY_MASK | FSX_VALUES_MASK | \
+	 FSX_DIRONLY_MASK | FSX_MISC_MASK)
 
 /*
  * Merged interface for miscellaneous file attributes.  'flags' originates from
@@ -69,7 +70,7 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 flags);
 static inline bool fileattr_has_fsx(const struct file_kattr *fa)
 {
 	return fa->fsx_valid &&
-		((fa->fsx_xflags & ~FS_XFLAG_COMMON) || fa->fsx_extsize != 0 ||
+		((fa->fsx_xflags & ~FSX_COMMON) || fa->fsx_extsize != 0 ||
 		 fa->fsx_projid != 0 ||	fa->fsx_cowextsize != 0);
 }
 
-- 
2.56.0

