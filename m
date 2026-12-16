Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418341;
	b=kUN48lanqWCITOEvbMdqRsnGIyc2ZOAxuEU8mFUG5PRIdajN4OrgpFAM50Ki9s1jUQS/
	 /bREd/InF72IgIolctPPsPdbl0LwJ4xgAvBNADJTnSWPNYRiWWA+BOrb5ur5lDsmQrHVK
	 P2sUbItNu5pXMj3CRHSojMIHsFY4K/keD22C/kl+MlZyiExHiYwZYze9wviSJf+gbVgyB
	 ZDWTXxxtco7UUTpHO7kYgeZ5e1AqM2ubPYIE4zvAN56qaapBe9D7xVjmb4ofNd/vutw3Q
	 5edP/KI1qRkF6G1i341feFjxtmjmi9YMrOnTF/vuA/jkaEZACmzuks4mI9BtHnppqbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
	b=C+nasXdYi3S4KgN9hWqImF9gfnFQlEQfqb091AIOShjcrUhfutRisRFYyOU0IHdNn4Fu
	 hU2yUGnx0s8775D6XDZqi5IJnHXbjjReX8krT/zGjQqusFNqoQs3agEAnQ2W+2UI4sbN7
	 ftQP28CLHyQMPpOQ6Sc+lvg8kIw7b1lpRuwp0tSnXufMdqTx1a6xzcIa9pN7PYogZaLP/
	 QS/woBGSgFOJTlxfTL4hrpo8/fzqQN+xdUX47UDnhoZJeOHZY0aq2tmHRDfhlQiEInim+
	 fuoukwhEt3E4My8S7ye7bcB++qJblO246Otppd40gIChLtRHXPxSWCuGjj3y75nCdQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E595E606A6B7
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 10:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E595E606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pFYI7vvL
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso946178a91.1
        for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:52:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418340; x=1798023140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=pFYI7vvLgjyEbEAmpokp6A+l04EG4zefo6KpUQiTFNsMT5diJITE+C/VznUD3SlLyx
         vL7srQ/pQ988COEafxL5KARxlV6b+5vnQ/Xz591DIY/kaT2oCqoiT1R9u4zHYWn0l2aE
         itg2umd+YTU3nNtxRl+gcsbDJ20fcgbNo0HBVsVjPsB8ailCckUqrtFCY5M5/FU+cKNF
         CXhG8LSv1jE46vXDYKZV/oVwmaT+KkL9t7yRjXx0qY+fUads3rQmBEEytIzy3yNT+x18
         6cx9kmhSoAYLLElsux2rt02kDL5lVhqx4XR0Lm76N8eEFxEktMiQU6/9b096+p1JPK9R
         2/wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418340; x=1798023140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gQpbzpMjRdS+Y+xEdbYdl7prPa1ZZSlqjXSwN6W8KZU=;
        b=gUM4wa62nvENsehnPHSSA2/1Wrb1cr+JqWib9Y+p+fob3TF5e4uFrTVcb9HEs/JM/l
         h7ZsaSjZV4+QlrOjP6MIrSF/HpjM1pacJn3tMsSnqM5qNjVqetDaFX2Rif9gwwzqFx0S
         fVunwPVvgGm37jniAaxAMSSlrYOdgMQmnERWyzt+s13nI0AosfgAHAl7JqvZHilfFqc0
         jUaVRilr8A/tBIRE/FGiUh5NCro1quhzASWfy6XoczhKVOVSh9ichRAeh+PR8r3GgYPO
         4rQm+nxGuAgBlKH3QWpZLJgpOeqM1a1vFnDFUh2Z6EUqSu8gZRySnTSUGoB8HRpSdgBm
         U1Lw==
X-Forwarded-Encrypted: i=1; AL+hErG/R2vb88pO1LiJFci15354QWeCad6AsOwQwupdOGlUTKQYoDp6weZvSbiCcENoX+804hqbITb1h08=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5jn7L8VH7VOWmS7pNqTmZXrBzs76ezpNEAKAS/0kczVqQHl0K
	BZZrq2JgAiFutmWi0OuDs1c/DYvpOdle0EKV6zUGWTXQ5DXXC45hzSBnpXvK62jyRnkVORwAfY5
	EzJ1y0ssXgA==
X-Gm-Gg: AZFdTZdw/AwC/WCaz6Kj1EKGUlGm1cgVOIfdwO5klj1vaVJhInhRMT4n2LFMrVcviE6
	M26uvTR4hW/g9ACOYBVQqPi//PFkpRkt0enfdOnWngnZylaRUxRGuhKQ+7Yo0NOacD+rcex1+wU
	ZMaxd+IQaLK+zXLSbPLmcWcr8RxKZtLeYsx/tXC24nwwbJgfu0OjrnmwLSgMSEb2wekswmh5ZaB
	Y1J2kyAdIrG8XUx/bX40Q3f0tV1/I+AEpBLuCh5ewtrw4ymRgR9OudL2fJg/5KL4rygGctzCX9p
	eBnuMjs/lKoXEk7Jdwb5OdTCjCuA62r5ZYmP+UG26bP7nWtuteNJUWFX6QVHdnpMFjdCfV6SZsw
	D0ExQ0N2BuzfrQIv/reFt+yqKUgFwMfjyq4xU2I5NY0WwrJCJ/DgI7hCBbKRjonT58ERNjeQpIl
	wXpKtyAZWLucu+vA0z53foP/Z2k0FOGvBk+ptFgNmB9WxjfXPSNZGh27ZjoG9RFqwVgs91w7+Pv
	8/4l0sEFYJtgdB/MB3V4psCgsfYOMZfTRrvxg67UGJVigJ83Z7QZKyW2iIgn4U4RG+NLZ9nL8W/
	2ZsZsiaRT5Ke+oaaHLOwEWBH8vqMARHFFwm8qD0Ww3lp4ktOY33rPTdhK7Ol7gz6ghUF4GQGRg9
	dKs1feqnp38RGK1M=
X-Received: by 2002:a17:90b:3850:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b94c74275amr1552901a91.8.1797418340264;
        Wed, 16 Dec 2026 02:52:20 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:19 -0800 (PST)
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
Subject: [PATCH 4/5] f2fs: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:36 -0700
Message-ID: <20261216105146.1375614-5-adilger@dilger.ca>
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

Return the inode project ID for STATX_PROJID when the filesystem has
the project_quota feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project_quota feature every inode has the default project
ID 0, which cannot be changed, so STATX_PROJID is not returned in that
case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/f2fs/file.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/file.c b/fs/f2fs/file.c
index e2c0f50833..6bf9cee444 100644
--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -1060,6 +1060,12 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = fi->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    f2fs_sb_has_project_quota(F2FS_I_SB(inode))) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = fi->i_projid;
+	}
+
 	/*
 	 * Return the DIO alignment restrictions if requested.
 	 *
@@ -1087,12 +1093,15 @@ int f2fs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & F2FS_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & F2FS_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_APPEND |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 
-- 
2.43.0

