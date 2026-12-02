Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796248485;
	b=u0wkcGPtQ9YRphIRyu+owRvDnyQA5kbLai8Nj1HYna80snSRURm9tY/immtjd6wcMrFC
	 avc8VNBs90XvbCTlbMb1A8pT7fE1XFALkgOwS2RVdkeRUHCKftA/0mNEK9baHXGy61gLe
	 VhtR9qbOgXJ/cuIIJgUzqdUUGLm0aTH/ENua7zegtmlrvFjXj1AKkO7nmIRzV/oh4EX8m
	 Fb/D9YVXowORoSxjQsslJzXlS5jlP83HoWn5Na8j4XeeJnRLGnwueKHmr5QxaMWz+DAGZ
	 gX+l9Vm5+j1dAvdnLGHHs3//ASytqfV9DTYLFFejqiDlAy0V9gCYGdgVGTpG69uDETw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796248485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
	b=iIrMk1BTj8v7ozt55AsER7MRRDSBt6wc6RvuK2/u3w5xII684I2xg7Zf9V83w8+x+akQ
	 0DkIr5ENREKDm6arxs8Zi4hq8qiwyRMyYlzbsDMGAXEQKxnbHzdiXgjFGq0gLV0jhjR1+
	 9e6LSMfdTx1b973AbtToI2fMxTnVwKTvEC3NFgFROdjrK3OSdFh/AVuWNISCUQmtKlhF9
	 lsqg3e22kMddo0qTwsXyFdwr22FvK73aqBYAL4wZuvvWlbcWpAXdurt9LOcgLlWzKaCrY
	 TjJJx1LaRsVLVmNal1aUKJ9SQ9WCrd4VkzifzfBa5dbw0XLTfFx563xcXnqLNCywb3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EFB606A691
	for <linux-api@vger.kernel.org>; Wed,  2 Dec 2026 21:54:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EFB606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HkPelISg
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa5103so8172290f8f.2
        for <linux-api@vger.kernel.org>; Wed, 02 Dec 2026 13:54:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796248483; x=1796853283; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=HkPelISgKBAp0VItIYb3vpViniUpCMPmKtFUkw8eeES8S+vGqLjiVGUjArQbwDtfQK
         HIQTm8MC5G0E2m+aBCkKmo3KGhx0lNwxeBPOZE6rWQx0TFtY2c1kjIsNOA84S0jHd7rJ
         CcoQYFKRmXo3R8Bfz58HuPW1NxHFuuRVHPe7o6LFe1PpJs56ZKdr1XVKF3yeDMI2hJkL
         cvxhXqRYkQbATF74oInkgVB5eIMNI3Sy+ul0lz/9poe+aNKawcnWM/TZqPT1AvkgVKtA
         1Lua68TPNc0+4UvmNZArwOtlQC457zztQx/PBQUWNU1iI1L/5HRya3DDhUSBhGXDHtH6
         HHAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796248483; x=1796853283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTjGM8oX8Yax9DAxdQE2clWkcZSx/WgrtTlGxS/ILgI=;
        b=wBW87xaFO26N1zClA8vWDFBkJdowaaToczv4E8hAD2mGi4DA6zldrOzsUhuo0vS9Q0
         zFU1Kua92kxdQ0dn35tlSOVdl5XSj25wGN1fA7nbcR+z7Hy/qv8sdE5BotpJCjFUbo94
         ncx+gyL8DsDMkUUZqu6wnvT6ZEIlGdmtg/MN2a5jsO6sdkePS+OvlHTc70t60QQxIPcP
         IgyVbuv3qfWMyacRx2peerzBeT5upwiV27xHA8V6PNEd2gmKlcFWFfBWxOhWhpUWrfD/
         c2gIdb3o1SSGBZWWpA5MV85s8qQNruA9AWXCWB+PYzdZzVfD8dcmxQi0vAy+mjdJIo4x
         LdFw==
X-Forwarded-Encrypted: i=1; AL+hErFx3JjoUZuNScIQ6WsSftm6Us9RyQOA99lJC/AgQIR8M/7OkLfVaBKYtMujCSkUyVMIpBT+xpC2KnU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8d4a0jse5K1RCB5UlTLHMW/07WbnMtdVOMLw42gvGw3YOuX3FP
	GMe+Csb94ujwCAT3UJvE5vzNqSkIGXlN97so9jKtJ7Ph6goYIgZzfX/X
X-Gm-Gg: AZFdTZeLMAllN+a1/4e1gLyR6x5RbTjc3MPmrb8cfjKmj+2yJ1xjfA0h7pZX/Tk985z
	4e9onSFW3aZfsO3Qb1dvoDHPEeXNQpM216eR09cbuLLkfZBfQHDmvAliBf4IHMJfQTNAd/eQarc
	cwrGkxadLZIoKTfJgpf8VAlf1XOJNMq8meVYF1BKI5NRBw4Yj9Zkb1F3WCRINpVtUMU82HvQH/R
	lRXmnxmtoxcQe7garD66F2kWOjkI1tDj7q/Jkbd9aVqoCRxcg/0izO5aCAir7gSfXKsU86JTJik
	7x1QcXgQ+ke/0G2lkLpJ6m7jBAdhmekCkq+cEWmgYyn14Iz3InJZfeYe1/9k/WeQclsZkXfL7g8
	tkVDzqs+zPfbdAgzJUTZNV2OQ/M4YtxLBxb6f1MmOQMjLfBim/H+N/qZsGn4jU5NskK1No+8xuq
	/wSvZ93E+V6uL62/NMtMmKDtc51Atwk1s7ozZTQfcgDL9vk9t0C5/9Kv/rNtXY7LwZgb7x8pnjP
	qLmXv0G2yoSCLxeAn3wGt2QyhBQ8PZqAliqBcwqEsNsCER6JeTTbTkSGuhNigwB96aPBhecNugB
	DDaH0rvj/vtE9c/adIJp/CHq
X-Received: by 2002:a05:6000:2f85:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4abb8ac1227mr71116094f8f.53.1796248482749;
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb42absm78560708f8f.1.2026.12.02.13.54.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:54:42 -0800 (PST)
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
Subject: [PATCH v4 1/7] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  2 Dec 2026 22:54:21 +0100
Message-ID: <20261202215427.798262-2-koray.fra@gmail.com>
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
2.56.0

