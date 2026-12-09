Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827211;
	b=2L95Fz3ux30PhqLnnXsiAZUAlHLULX337aNDXzWrhpcB6jPqmf6mpj3R/cOy9WRmRzmd
	 7P4tYg0ChGNp2RWnHA6OkJ0Pef/3rB90Z1WVoJeHv1aHL6+KA7hBpyDKRewlAfzSY2QPr
	 JzuZk+HPycXvzWEk4rSgSE+k7XBrdUn02gQTGmTxPJT+WWrKP9W07YWvuEZXP0TE737Kh
	 VgGE6JZ10mzGAaEI7U9SgMpJNVYoitoB9hiMf+xWL86+TIqY/nuzrn+CUHt0NEOjNM6EN
	 sglE2jEUH3IYjsnaOZtnpaovSMSvqyEAK+Tm2JoncVqn6oVetbWMj85LdWPRN7YW3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=QU0BE9X7g7T6cmCPXguWN9QSPJzlOLoB1S3WxkWOPEjWpF+vYXnlbZlfceyJ7pxZ3TOx
	 4DefDkNr1NZsA/B1IjoccpZs0QUFhUrlCdM6/OQcHeuby/NZaOoHPXPltVomioKfPAPeR
	 Tc5t3qj7JkJhmnPNrY1cB3h3c3OcPrcNr2Fo/JL96BvjdGvxcabZc9JlI4661ydIZt3V1
	 KeTgrLegyZ9s/ip7EN7vmeEBRP7tZDsbWj/k3959yTWNEsDySTi0U+EYF6Vbw8HerTzj7
	 WdCVop+CqQJ6fKDa1awYbe4YaLnggNLYukwcMCn9aNFimHSweDW4Cv5/1Rj3lCIiq+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVkUKHxK;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD9B860A2634
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 14:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD9B860A2634
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVkUKHxK
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so829513f8f.3
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 06:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827209; x=1797432009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=dVkUKHxKaLwjQLIaxAzLiGXvTZxXwCumsgEKi9+iyI5a8nSncwBvFOHe6SR04Rsam5
         jiGBR/kqSwNfa5Zd6IqzjAgUYPrzwLZG1be0uyU0fOk3sgxA9D51RzZuu4vOAyLqOMzl
         GaW5iPZLrOVEq52hcprjyLgqFfsuRTq2kgyR4wKkyONf7s5krZ6ioGBqKH0ofSM3Hu4f
         yhar/uaa6JOgXN0pRwUeK7zU3Z8Kc8Q/RJpIdO82fd0Mvw71BuIdAJ7+Ymtq3Bn6UQfz
         O55SOvcT1vw9jQfUkfqjyCsT+ImAhHJ61+jbGLHgHauixJFjOHOkq5muXRHKwB8ghf0J
         odkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827209; x=1797432009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=WCki/UuWdgdqA4DJZR1KRKrt04Du2My/Ar7+Szq0yn6usJpMzMFu122hvAQJ0Cc6fH
         4pE7jUdoL6OM/WWwi1WElUc2HzfnnG9Qgk9kZSH67jgp1nEfQwdZoVuw84Ec6cgBXJk5
         Rvdh2l9Omwb1lFTIiTfPaAQmpb+WtCfB4u6g5LxhYQZpa76xhdfarxveA8CoAgfxLyeZ
         BxUilc3UMgAGZhwkQhT/3txj/cTC/R4aec9+S9djSO1rLtiNMbbL6QP/gN8b0WJjuUHC
         rluGLRZ8jR7tvxs3WTaeSO7Xp2LSRSLjjRlNVmbWaihg9bjnKvqE5TtkbycQtQOds1q4
         Jbsg==
X-Forwarded-Encrypted: i=1; AL+hErGF7HsguYWcy66NiynF9Kio0QmzH7E9sl/EvjwfA4N1GiDP/AsgbL0eMWClRdBCkvjv3ZVDPHsQ/Fo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFeWoormf2RSNtrcvoRLFJ2wBTHMXDsxtQoFxZjcGk5lsrz5RGG
	G5YBZzlrX+X9lwAeXP5FaytRjAK8vQHDPQsKcWX0ZgH0UaXE46NGgAQY
X-Gm-Gg: AZFdTZfe6OYv/Sq3Y9x91iCe6ZrLAM7NvMERLMenaJU9e7ZYeIBnuNj67kKH9Koi801
	A6P7HuU+CF3CO14JhQZN1UnJ8d34UMhOFvK+5JhsQmm4WwmItGxhuZ3Od4F6jMRqgmLzW92ag//
	osEtciCUz2rkrArxqyG6tc8ykkSBQB45RseRZy72qGHH+mZkuiVvtmEgXvFunMxvRoNJ0wNO7Ro
	uLeDwkNkQNscc8IryYuUoWXl+d/reu0+H+iD9yqPATWglb1CMhnV9YZzZd6NXCrINd0czaES+9h
	USQT0CWuDHa9NB0u0Du8+iEIJqQcPudim9U9pEggxiHKdhbVuitFPFhFIRX/t/PME2XRSn+e7oP
	95UcbDz6y6o5fqo0AYaOxPgb4uXw51x4AdlQ6OOPhqHgc6D7NEmwMVJOw1+xNvzpYq9LONhqKBQ
	WNT6iSgO/Izw3LwcQmOd7NAXEWdN8IzTSYUMQZt38qBloxDY+2/RQFgcqErzI6Fyh1hGBtGPNBW
	TC0RIU38TMe1WRlSobBktBaf1coRK5jAw2EoESQj2Ev16/MTsJZKbGYxPLQ2XAnu2Lzv8oV63Bx
	aKDogF+4+nVIarm8zxroQQt8
X-Received: by 2002:a5d:5d0f:0:b0:48f:db47:6ebf with SMTP id ffacd0b85a97d-4e04940beb8mr5213310f8f.38.1796827209213;
        Wed, 09 Dec 2026 06:40:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:08 -0800 (PST)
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
Subject: [PATCH v8 04/12] fs: factor out fileattr_set_preserve()
Date: Wed,  9 Dec 2026 15:39:43 +0100
Message-ID: <20261209143951.211723-5-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

