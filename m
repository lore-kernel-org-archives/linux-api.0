Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480707;
	b=EH3eGkVF0CKl23Hnc5V7VknBdcVxKlyFJlsrGwKxA99o5X1Tg5lL+g4CXo97WdpwVFv1
	 AxrwMirzpU0LQ7DyYVMj9ikBKnuuzRfXeo/ZrTEmukVERlUSEIdoF8L6gtH8ii95RwxGm
	 Paj7lCG40ZzJ938frKhFzvrQWYtAJSgaV4lYnPZQgLayXT+QEgC+6HY4ec2gJa3WgJIqc
	 wCd73SBdxKp67BAgkm2ASLT25KP+Yg26GnWLzXFK5axuAt4bfdJLXYSlhQ8LMQGpuB2Hd
	 XsOFqktYYgqnQSBmGgPt7TJXIFAT7nPNCulIlasJ9AcgM/2RKGvjPlpFNrrPVP49IRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
	b=SV4YvFUyGG0BszHDNlEuyVQaKqINwcIcaVOKPV/KKp7ST/fGC4Wt8pbKBD/vaYCBubyd
	 G9mJDm3zRPoNt7uTxQOZi15iSseKLVgs6ERMlC42u5kKo9A8ybJFFAZKA7lJ6Aq3GCKBd
	 e0Me6DLptnsQJXP6qisxiHeght9zSXMuyeoVCkeM0OHe5e4f7u3cPZEIZoc9S1CpZueNv
	 b6dQ8SWFDbjRM3JL0njnJ7jCZHWx4BE1RV9o1mDGFUixQy9jbQo7mK6b1+SlwOhZKHLf9
	 CujD6dMJDQhHVFcFxfERR+ApOWh3VRd3xjjLTDn7cBJG/u4uhJKjUJpCJYeRX72x+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQNB8+2Y;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EA7606D057
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 14:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EA7606D057
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQNB8+2Y
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so1086921f8f.3
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 06:25:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480705; x=1797085505; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
        b=kQNB8+2YuSZwZkSnq3Zm+X9wpIyyMmh6/jPdzUWIqUa1+7a9AmaQmyJiKJx4lP0XiU
         DRfTH9rxX9wJ9zb2J6scEIxIXzrG7GyCO381EsqhwdI9QDhYo93OGjTKrjQ5Da/VZOc9
         M/tgS6BnqQoP4Qehl8D9bBNCgtGfnf6IXAPWhHy5SAORZL/d7LuapfENU8DlBQBJJdss
         CfIVAdZPfis5XEd6idJuj794PLAurr//BFFK/8nInguGWuVc3ssP/ofGK9d6371iZ7Kf
         F+TYOAzlqqT0sOdA6Y2C69VB/Ix7QXL0r6xr2pfSftf5G3HrcT1SN3y6S20feQCor9+z
         796A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480705; x=1797085505;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBSDOEpHp6fGnLhu/JvbA3a/VYza8KhbvdWc4wLZSb8=;
        b=kOmSjSIG/zlzeCPvmm0fgfgtGdNUxas4xCn5fF3ett/GJefbk1TvJM+3gCl9v9kQmH
         3e57VJn5QoiZYsFnfkHVfs6H12xtOBqtK86fIDa69XBbGXYklzdDBMATAyJ02B1kvZrN
         YMOFj31OTUp/Ww0SjAlVk1Nwrr/CI+U5ywRfk0bhsvSfHRDCtKinF5frzCz7xK0Av86c
         ym0CxWl3cOYxkGL14gIos/ui2EQj0eN8QxcBFpYtUb5jCtxrntQRz3gphfobvgi7fMpn
         nTvBkfVzfzo1YWbg+DUGgtQvVwHqMey4cG5mSKJfdvaAXuNOIhVT7EX6ObryBb0meCFx
         CQSg==
X-Forwarded-Encrypted: i=1; AL+hErHqxlI2Eg8knSbfaBzGYUxBoIiAFaCZ3B0/TfFzcRPQLx5b+kdO0kjaDzqxwxmfGjRscU9JU0m4rts=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDeT4t8xZSCC7A+yyH9csiUr+dWluYUE3CzK9H4v1HZe7+ExWv
	VWYcO88EbibROHC7WHe0qBKzCUySFs/7PYdlLxFReq0SbKNXSBfmGDn5
X-Gm-Gg: AZFdTZeSzEZ2bYTACZ2g7uwXRNJTbjHM1pLFJY+lJsl+xf6K8ISgsHDnHszm0MRHlaB
	VMOl/+R0qu+QDGAOpkTxSdRWws0CwBXf7JLIV3rE2dvNG9T/WQi0X0JhdL2BJLVD4ANxyiwzhiD
	xVeU4RCjn7pA6JiD0nOUeNgtSkIZM4Az6Hhvtmqk1raSgTQIoIuc9TgNd3Jxe/ENRN3MzB3kXE3
	wPTQQtmg6sQLoDPp3ydYKrl8j+fFVVZpN6uqUsThkF8XwQ608APspl2jTLw2Jzn7p2aDrMUSYmJ
	sTKOuD9OvQzeIHhBa/LJjHXdSx0Fy1uHVe4+KaJ4kOhj/uOiX38SMeKJu3c4KmtB0ZWDqQF0vrY
	OvQOldtr9YBjzydofqs4qPn3WJZvvWBOOanng/uKaLH0xIC4X0MD0cW0qE/ooTIiYp5lIQdjzGz
	Pb7ncDABc9fKkp3Xt1JvuyfsVYhSRX+OSahIAHb6uyuAeSHItO41e9K4XZAYagqFbj7BgtT1PLm
	ijmwm+QwJtQTGMxmYruSB/l6ofZIDaoNEYm/v/Y6RVFUufCtKzLswMhFwVVzcDuOMuo5DIcNQIW
	vEYKqrITwrzFQbaMMgURT2xR8B2d1PSRMA9tI7yX5is3Xw==
X-Received: by 2002:a05:6000:298e:10b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4d1eae453b1mr6993929f8f.53.1796480705072;
        Sat, 05 Dec 2026 06:25:05 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm10776969f8f.55.2026.12.05.06.25.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:25:04 -0800 (PST)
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
Subject: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
Date: Sat,  5 Dec 2026 15:24:08 +0100
Message-ID: <20261205142411.164484-10-koray.fra@gmail.com>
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

Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
ntfs sees this as a change on already compressed or encrypted files and
rejects the operation. Fix this by checking for fa->flags_valid.

Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com/ [1]
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---

Amir, I kept your RVB since I just copy pasted your change, but tell me
if I should've dropped it.

Thanks.

 fs/file_attr.c           | 8 ++++++++
 fs/ntfs/file.c           | 3 ++-
 include/linux/fileattr.h | 9 +++++----
 include/uapi/linux/fs.h  | 2 ++
 4 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 7ca19364d8c9..fe420e350bc7 100644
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
 
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 3a8a00545686..4779aaf81b9f 100644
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

