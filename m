Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418340;
	b=CxF1fbnoIrDajDe9PGzIBDXJAFuycKxkHIGtgFqLZSCBnRM2lAyK2tR5+Tc19iKLAWWL
	 /f7lJYH5AJ29d7pTBa9JtC6esUb9L6dY/4jS51qAa6/7SGC/CUI6qVkyCFJtaOPkatV8A
	 3lYO6AaBHgXltbyyQF6mf50WRUtDjmmCvTsKM1cjOQHODv1Ovcgaf7nrdvTmhYT4icob1
	 0ia8sm8F5Srje3OSnM6DRBW8zvYE+i4uD/mZG1e1Md7cPeynCXwjPYU3N1Bcpi8tZxK+6
	 yBXDxpXyqQHbLgcVEQJmRkGtAtDl7BEtVo2QgPQZJV7jro/z56//g+4yYwgFOXQ+xTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
	b=ufNo2/xY5z3+te+cy9GeHJLE+EuYUmv0AMA2griiKt9SKWHB+R8kT03aurfnOi5fJbsa
	 B/dTAN2GneViVPMT38U4khmuZ4CKHDNTlrQ3bnnfXAghkZJiJ8hCwJJPng2HLKhgGj9QC
	 +J74htc+2TtfeVfZpYcYcuxrW7bFUDzT05eVA+h3Z+aWMoB/4QUux/JVqnVFyqaX9V94q
	 HNjef3QDRH4urL+lmYAaAjXGbY+hbeJdf2TgxipRhvrCwf94Sz65ynipU8iAqTw//c0cz
	 vUyCw38LiqxXjUQQQ3e+Enc0XLkGGkMZxSo/Zx06SY8z1AanVsgw7iqDJfDoSswlg6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA75606A6A1
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 10:52:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA75606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Cmsc7UyX
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b439e37813so1142977a91.3
        for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:52:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418339; x=1798023139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=Cmsc7UyXbRXspJ0IWnDLXdl5tfmk4O+OGgJA8+BFVH815VvIQ8n65sSk3ubZVp6OQK
         j2DqPQ3lLQbm2JaA0M83+zwgVRqPZxGre5S4gjHKO4y8Zjc7g/rDGGpqwRFPA/5986Il
         6kxSCLCeywDYNMfcVrCvcUHRsnsb2dx9iYZknPkNd5FdWgtLBLhNqH4HUedGHBKZsnJu
         P2e3RW5pcs2tTtCW/5EDOAPShfG/BsR17QoltDArse9qk7UkCb6kri4UEhL10WtfQ4+0
         tRGXMGXRb31j4vIay6IsQAjFoL92tfXeA+RSZf8PbQPHXf/UBp00LJAWfmec/DUkjVkl
         0aig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418339; x=1798023139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHTR06m/thu4M5C55sfCTUaDcUxmdcGFasRXjJeSARc=;
        b=mRsJWGfoziGLXc+CePUaXlBPUnNqZ7mzb25wHwV0pzYHsEbwVbi2O4c/tpWfGE6K59
         9UzW/kR3ZhWA3Ctm8SprXQWgZkXYNzvXIS42dTHC9miQHeEgrA4nT0FLixC2LYWFEj+e
         VDEI4H8Psb0GtHgm8sM9167s3fV2vqiDZY9amS/Ouz9BjA2NApuFgd7hUs2WcBDZsot6
         GYszQuiOvoXoFUdJbGZYnvH+OvcbYEAUxNNs1Fymh11MRuOSWboxzsNvkpbkRHzJd2v2
         miEYKs1BeELOplYKd5xljS1rrtaKMpA1uPtJLcGT5++znj6bqILx0Uw+KIWRb4RnYTVZ
         2imA==
X-Forwarded-Encrypted: i=1; AL+hErF/WF9AY6uiIou3N83/Ls1fiZHfb5YoWskEkmf3IVnPH+BobwMZZVQyTSkw2IykK1O5tZ+AyAQFzXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQUsWrEupPKXfrO9foA9vyd+b9oG0qmu8MqHnz9ynwDwHZk6QO
	kCwA73xNHNTE6rRh+qSKHg41r5cvzaPTPeb7vbfn7lwhMur6GSDGH9EPRNyX8n0JumQ=
X-Gm-Gg: AZFdTZdDxx2Kmlv7dBQCe00rBDAKaMR0jdgrinSAaUUXaECurnnErfHvyDJ+054RD41
	CiS+amX6SmS95r9mG84mpW0O2yvB38W+PvWRXUQBVemUKUDIXQEaOtRjhiYSSwgma1Y98H+pSYC
	KmVuxsjxbMjZ53Vl7o5Q0qBYINGWgyxxS5wOzMP/QiQ0/36EabAT5Rgdj6gFZKYowJqifYz//j5
	cVe+5MYQEcZv/UUUmIm7ClU7andnqTkMOYxiN8s6VetAGL19EWpA2RoRMLCY4oQTIpRrF/OxZso
	4xQ8kG4N6y1I0421dsyipVVDaub/vte/4vyJvXFJIXPwV5Nu5Mc6vyI0zB47oCNQ0124sp3BWEH
	RlP+Z4/xBwpt2mLrd4TVwbdQMtqvshIzFyojVu6gKlwxh3voAqUVSp+D1f8Y1uT7VNJQnAg0Bfx
	kt06zxryQmkTKxOQRdRxBPWHt2BgMt1hnrHdETYwVVrrMl0SvkGm2Pn/ey3w9252ShVJsz29y3i
	EuhHNEXQ20JReOeZ7LjepCGrfKIu9NV9W4SAsO2hgi1gY0rGdRUI5f0Q34nPvr8g2/aq62VZcso
	ELWZ8g16Ou/40Xfolp6DJaZqL5yZcoynxBbxmsYszQLOj2u0qLP1EzDuGtaWyfV0kEuENNzDeA7
	YN/SEWWlC3BH2Bc0=
X-Received: by 2002:a17:90b:51:b0:3b3:fd13:683d with SMTP id 98e67ed59e1d1-3b946061b1amr1952156a91.55.1797418339199;
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:18 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>,
	David Howells <dhowells@redhat.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Carlos Maiolino <cem@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/5] xfs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:35 -0700
Message-ID: <20261216105146.1375614-4-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216105146.1375614-1-adilger@dilger.ca>
References: <20261216105146.1375614-1-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID, and report the
XFS_DIFLAG_PROJINHERIT inode flag as STATX_ATTR_PROJINHERIT.

All XFS inodes have a project ID, so STATX_PROJID is always returned
when it is requested.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/xfs/xfs_iops.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_iops.c b/fs/xfs/xfs_iops.c
index d307ec97fa..aef1e9bb24 100644
--- a/fs/xfs/xfs_iops.c
+++ b/fs/xfs/xfs_iops.c
@@ -734,6 +734,11 @@ xfs_vn_getattr(
 		}
 	}
 
+	if (request_mask & STATX_PROJID) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = make_kprojid(&init_user_ns, ip->i_projid);
+	}
+
 	/*
 	 * Note: If you add another clause to set an attribute flag, please
 	 * update attributes_mask below.
@@ -744,10 +749,13 @@ xfs_vn_getattr(
 		stat->attributes |= STATX_ATTR_APPEND;
 	if (ip->i_diflags & XFS_DIFLAG_NODUMP)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (ip->i_diflags & XFS_DIFLAG_PROJINHERIT)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_IMMUTABLE |
 				  STATX_ATTR_APPEND |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	switch (inode->i_mode & S_IFMT) {
 	case S_IFBLK:
-- 
2.43.0

