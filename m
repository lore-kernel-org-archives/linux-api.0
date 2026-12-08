Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751977;
	b=zDu/Ro+xHPeiN5MfGf0k4gqNyeNPoIqkJMcSTYe4GKgv/8Exvbg0b+Qfq4xxMWauKRvn
	 gZh64Iv9skqFVB/2Jsk8oscvc0JWWkzWRkeGU8v369OR/p3AgiSKRx51apLm1gT0mi1+r
	 EbkT0OaNcyYFmM+yVPxnWduj9m49Q5FmlGICD1oDzBIEoWLYV0CnqeuzcGLX5+JdwZXdF
	 VNVB1NDXrX/Ob2CR9X/g8wxlPfUAUX06lLoY8bAYV8f6yDNIyaWvARtpFLaKcJwCemDyp
	 LlFwt9/8cn6VM5cQMd4a70T7qCq4GpaNjVpIvkM2KYI3GQjQlOcJ9Z4rwLRagwyVsQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=v8lX0soZZxge4y6X6Pdbh/GQbH2b6iHraDiMB8nbMCqStwMl9EgqrN58BgzmsscCJbXu
	 xPXgLhq4/9wDKNcLK3xuY/y22oL40yyrBJlybrQYqOYVTnjCkX5zm+SCePpCYElGotJ8/
	 u9HneGvUQY4ICmWp4FhnFet9XIGkOX0Ckw1rhD8gCvilCbc8DySWWz/Kv0Bi01UeKwOgz
	 TX8k1w5pMOtEDEFwAbMnC8uukcgyZcPdon7RbZllHgtfwEcDKGOIiotFcVcTvqQew56uE
	 t5PWNOH5XDiT4RwxIvZmWpYAo9zNS4IDt4S1g0ntoF/UmIWWaXTRxlFQz9tOq/MVELw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADDCB60A3811
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADDCB60A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so81277f8f.1
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751975; x=1797356775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=K8haDZj9PJVEwm/0YYNzGCqjfW9ChAznuDICbmx4lymZWCqQ7j1jAM/K8dCw6eWvuT
         vnmZIAOdBxCjv6s0ELcgTGZvk85r7iFD51SyrCYdDpUua9wxyfRCgUeDkrW9yLaFIVFA
         JQm5B8LwkLpwmSvfGdb2U5E6+L4IVLo4pFDj/STdt2aQxQebL+unmgUO6sP0cCEirGUU
         K3SoonkDhDHw8ImDKnJjDWEtxdqjTBb1tvSIyNTq39OcAciaMrW7qVQUa0SZVHv5NWi4
         0/0f3eNd6mwPu5/cbW3P1NCoiEUTyPwdsP7sz+M7OR0bCihrdA6oXW42KxT5SolNb5ue
         u4Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751975; x=1797356775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=W2T9xso35sLdeID6VCopbv9vuvZrOAVCNpQLHY60rGNz/H3zF6npGQ6EpYojlB4ubY
         h3FXVzWF0AsK7/mpQlUOlA+iZqhL9S9Gi9Ow6sn/ryhyxnBwXbhVySFWM/MxprKJ5hvr
         xdc6h1H5b/hnJMtlbInnGn23fskb7LUy+zoLlTOItvMbS15A+y068ir4+Ju2PcDKhFvC
         daBOG/6v20iUJruaVDD671TNaM+pHyrbiaIefAItZEsMsVV9qMsITHYS28nUTRwW7CTS
         5GNvelp/pAuZ6vkVU/as418Lpxib4k1zCvFNB3Lii4K427niTTrycK7XR5q+x/E60OAc
         rkQQ==
X-Forwarded-Encrypted: i=1; AL+hErHBCNzBDavVA6DPL9rLLs0rVwke288AVqOdiJedREgS5Ie7mkKsQ8P0r/NlHOcEAavlDmz9CVmNhLA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEKWvuniS1wwoaktXCdS/HrtZpD70a7y55h1/tGLi+6kqRl8/x
	cEsotUvqnfZ+uWLGB4w3r25E88nnPc4fXM4N5ecpFrHhUdxeiHPOVpdp
X-Gm-Gg: AZFdTZdZI/66jd2uLqs1IwklXmFxj51ldNUoaTMWNGbKY5lrv3c27MJltJfYeroRFAr
	N+NHT3TjK1nQn4x3OF427WQSQ81yUWoLtr9e2rlKsxNxjFkFps7UcKtHAn9gFlYq/ON0jYWcgBi
	pCFwMxau3Bj+G6hHY8smnzVivIlF5kqxAYiiCw8ge2ilKpNrx4cdEjLrdKMudMUKoVIDvPqqDyh
	ddDiR6hiubuWvGIg0S8goGkkS3Dnz/tOtCo56ojkJzzhLeVSE5/rEX2uULP+M/odZ2ayUq0GRwR
	1Zo5k5nW8XnvaXQUsgP2mN1wQMGnG4gkx1qMt3+IOx9jOujPBYSdbD9Ftn6R+3B7c54bGt/KlM2
	OFOxQKQdJV2Gce+/B0Hoin+7Vo7JRHTw4GicMPSkICh2I3ysXZteEv1RN8Vi8nZ5DGsL1avMLG1
	knyC7mNkGe0pMRI3Y4Pd3PZ0Dn6BkaLJIbHwN4vLhr4FjekQB9vxX+Pm59TcR5RUKDMD56EEvwF
	JYQZc19FbEyxrDtz2FpIcsnepZKRn2NUrrhFeZRbUmRgD/dtqs+KfLzLnErkL2GYRo+vihsua+P
	CE37ZhsL3zYUoPtpPnkZyilw
X-Received: by 2002:a5d:5f41:0:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4e04879836fmr128017f8f.9.1796751975059;
        Tue, 08 Dec 2026 09:46:15 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:14 -0800 (PST)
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
Subject: [PATCH v7 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 18:45:49 +0100
Message-ID: <20261208174557.468649-5-koray.fra@gmail.com>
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

