Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687549;
	b=1riq66I1le/ekXDwBWRgdq0rn5F6846XvRNaGaODanCzmhwePHEEvgCC4w+YH/gQpe/C
	 F5JB/k+9jNwA51+d42iwqzj1J49CPsCwMAYZ6z5weTN47eKvZL7J1WHzXhKYB0xfDKAFY
	 ZrJR4NNJn7cd/GESeREk3V3JeKuLGKxAJUyoEf9ppdcXVpmpsJDCJoEO5LltsQ3QRJyFQ
	 WAv1dkJsX7NM4qhLwKNbbM5gzS5G4i6ogqgyJSXLR23ppeSnq3n4OH0sVZwFV3tbiwDGd
	 mRy6rElU9Svi24idUtzm1FseL60oYI4H6l1D6+oyi4SaP46bn/WH2+KCVCSCtqLLyvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=YC92GyIAJRBwtAwUbp0Am2/NtLKq+bRYcLPRhTpsg3jj3HBpFrXkAflCVNd9t+GwSAUg
	 Hlo1u1JLAUhkPSYxQCeQmr4KBWwsnXIOcFOne4k/J6dGk+eiSrOzgSwJOem2H3xNyJU7Q
	 W/EnXJ5vdGsl1I0bY7VQIWFvIB9yDd0aE7prmsY/NVy8SpW4lsSm1beCtIQLp94OQX9Bl
	 ONpf+xR8H3oJmW5TAok5NWpZJWUirhlSTJn+wXItvzoOb78koF9CotgKHV31DYSBi/ad4
	 eDiw4UL0TKuxro63CimoWZ8gVVrP4adMD4ui9ItZpLkZegQhts2QHJCuOypE5v4aNHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CBA160A2638
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 23:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CBA160A2638
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmnkAw0s
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso2730987f8f.2
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 15:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687548; x=1797292348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=nmnkAw0sc84TmUXzIB5F2oqaOe9by838raqOptigHswPstAinZHHSt/B9q2fdLHNsn
         x4HCMrYKS4WS4zdUzmI+I88CTV87B226TOWVXL1yqVN2tpO9HZ+VXfYECXPchXc2SZID
         Q5arCvyCGJKcqU1qRlnwl6Uk0vxsgx6MDujPc8tSGUL2WSSW2FR4hLVyzrUTiqRyLZRT
         HIfswyOFLn76Jb3YtunB5jGXREOFOmSk5i2jqj6fqST85L9Xii0K2QLFNwj6yYa4moZn
         lMhFg0WaZ8BjOZVuMhWZUzHV7NeeYKWiwjcoBou2cIctL5KyrGaA3mDp9Fo0aDzy4whm
         kQZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687548; x=1797292348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=N1lCkEea7ZsytL27llpDvLUYsBCur0NYGrZYfomWGf+fq1nsaM1TzZt6eQIGSZFdvT
         GtwhhHz0mRrJM//cGsSEMeLeHOxui8pRq/i4QiH56gSDu5aLvC9oUP4Qgzu89UGYRX1m
         Y98/66xSX/uHgOnRUhQbEwlbSXrzEF1k1aOsqeoDIBcyZovB+UbytJSHFSHshzW5M7rM
         Fs96Y9kkfqul7CXWseragldFGwp1+UREayNwxb6DkknjDWez1PYlgazdhPm3v0rL8CDi
         HkTp/yJBAAi1FLKKkY+eCIKYp2GLOIuRGV9mfR+S5Lj9QfwXA2MhGAFg1vuDMN2ltknA
         JvbA==
X-Forwarded-Encrypted: i=1; AL+hErHXqJG4FUvYqp1srko0Hpcd163Kf9wzcwys62lensX7z/+mOiq4bHW57I8k0U06Z1kcbF3bfUV9jzk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwASmSXg9AQMpNgS3E2XxkD8R3K6QL5lGYjFs+nr9d+qkNeM/R
	tKaxkDiUzJUDhmC0w2angRbU+5T54XTQhyUFHTTauv3afcaJbiPugh+4
X-Gm-Gg: AZFdTZdmcu5t9uRUnlIg7EhmQfYXHRwUtvA094K4fKqNSAZAFNIW+sqRwmE6jzkvWte
	5g73Ff00ryQy8ETN1M9MYyEDzroXKfelqSPEkaa/jwk8TO3FpBUE3rnf+GME6OrJZLZq75Te98X
	Fg1AMD6soKeDUeZ6r3ulAPQ74SOdR/jsrD4AG3gfpNM6a2pEOQ6yoXYU6+HduOwqG/LVLIn+VW0
	DAKdlodknIHi8OQ/JrA1mXDEMEJBBMDpR2Y5gkGKit8FrOIKbIs8Nzh7EZd2mPQ+Kxqs5xXDnhA
	K9ogF8EzeoIJH9oe+XdfyEb7bghpLFtCFxtwtW5f1YOqfTxzJtob2pUUn9CDcxHGSFekAfoi3Mw
	ME6BcV3SswTCDRNQMltPsZWID+QvjRLS9P9EMjHwdzeW5UBxSNa2o7tbVS9ZAu6jqSlH0A/ymP7
	TNFE3ehiessiWKil9oKTyysU+pyMyWmqv0R4Srhdnn4rTxiQNeK135bTiPPA38ACgtBGsxTH3BQ
	vu45x5nceN0RYOp8qlVBZaoyDz1vfd3b9hV9S89x+jP8ssHSg14fHtSkDxOH/RQv/oyOHgRoG3O
	FxLsM3cfxM/tZHx/FPRyfvqa
X-Received: by 2002:a05:6000:455a:b0:4c8:802e:4300 with SMTP id ffacd0b85a97d-4d1eab661fdmr16544403f8f.33.1796687547583;
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:27 -0800 (PST)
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
Subject: [PATCH v6 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 00:51:57 +0100
Message-ID: <20261207235205.2180813-5-koray.fra@gmail.com>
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

