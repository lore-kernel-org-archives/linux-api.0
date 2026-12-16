Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418339;
	b=ud3eelU8bur/5WdtHDwNr/JM8YNhNXRH18/l5VKZp0+9GelbpQVlNQ7sq/GQUlMgsYIs
	 R+oHtXkUiEP782GmAtfdaMXt56OPpa+JZYSubnwYkesgvMqif3VOpPeXzbgFjctfg492x
	 bKFhDHJ5tptHYFwDtsY4vlsd3zqfjY7RIAWz62E+k1CAkknFEQ4yaMQAQ7IAJS9l2eHHW
	 PoMtHkqhQrwPXdmMv4fdyyO++hjLFu59eARZWnN25PETB2x1SlOsEnFfgo34NxiQRVA1w
	 pMH1WPnI7o9F+PxBUVcOJxKP6bTd7TzwMNUreglULarm+lXjOS4UAazDcSg81y/b4wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
	b=bC7OJOKQ/FJ/Ahk8LVmDwwdkQYauD6nooHcR0l2JsdqjQ3lSlSB0uf2/O7IKTsAIM9si
	 e7fL179y+sXGOFb0yRnKGABviyOsfrlbspuKaq/a5X0s0mEqWbL30fOa9feoZuJIgxRKo
	 NKno3tPe3zRU1FXtcOES9Z0eJ8hb9y8L8D06kLPImsYgkQ3F+ZM7pnK5EO8HPJhEa6nXA
	 hdU9nQE3immPHl4RTKUay1nsT/nzsGbH9ZDobxCtlYJ+CO2duj+ZgtS/Wq/IwaRNSMvPC
	 NhAqrtzWkXia0HDN/bb4oCBfRciIOZ1+zrUxKEFMtutDMlE1RPrkss9PQiIA9IuTi+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="iBNy6Ti/";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BEB6606A33E
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 10:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BEB6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iBNy6Ti/
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b41e5a1719so805861a91.3
        for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:52:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418338; x=1798023138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=iBNy6Ti/prp+We26ZrOm+MG2WuFpRk9eaRtlECqokXq7WQHoNcWu3hfezW7zHkXaCD
         2cyFu99uRo6Xx34gG+9in3raPFm0pakHxrxBszkt9K0kLm6/BqnAVjR7BugSyBJ/bje9
         bVFwPqWr8aTa+2fR9wm29VvfgvJjWw2/HkF1ayJ4/t7lrY42b34o8/BKft/+lcf5213i
         ShDeXp9P+6mMuFi88le3AfcELE7yXueSdYFZgqtEj/mlg6OYq0fKJxxYyHONv0NkZ7kt
         Yka+7Qf/VplTvpkmfTZpHsN0sHjMtTNyo+CA3dkVKbxjxNISipkJBZ1ejqO9kMsXsRsf
         r0lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418338; x=1798023138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/m0dW0JgZqwGKDpOP0wLG8dQW4A0mV/nToEiemmFGoo=;
        b=CvwlXxNykEpiz+xe20csddVwgqsWTDzGSNHljPNHt+RFna6R6gL8YTjTu11qCikCDA
         FbPB9yAoGuDzomxLPHZqLenTdm/gBgwLrLWG5G3zV3Wxrlrm0uPJEYGR4GhVj6mF5KLn
         BDcpbxmKcQmfMC2RGH7i48m/MAZh8Lt8qqCecpqMdXVAfVQFOEc055J++axBLWx2b+BU
         RmHYsGpgE0OnULCoGxKtXnYj3c3IzCf9Kt5ew4fj5C116KCYfbyA21VUXKRBwIPVRh+i
         AfFXjjjD732ee1b+omwvZVH+xZxFXLz7njMREvb/qiKKBYrEGikqufLO+UXg8XFSUXBG
         YHmg==
X-Forwarded-Encrypted: i=1; AL+hErEMMb3oDy1lWj6pCpFJt8ru/iin4hOjPUg64/TAhEjgC14JP+BnqMK32nC5hZW1GbD8Y3l8XFRiyfQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb5gCxfYtNruyRpIRvPfrbRLnmkqgqfnfg00PJZy02S3HmH100
	Wvw6z1z6FrzHcydibRmLwwfFMeXIZBELVdk/gp+51OrrK02StlQZru/yVTF1Z9AYzqY=
X-Gm-Gg: AZFdTZevOxVpbSPR5gz9OHnAl4e9Yo4WHiZfw4SrlxJhtEn7y7y1PnGVENICValhJJE
	XYBKVt9/mn2LclGNGlM6+fj4UYgMGbuaRtF0hrA1Ms/Ld5DNmQBcU1aNnl7YpKR/zJYarIsoNZI
	D6dNxoPuPBbyyP2Shfe2eEZh8AItP9mqCqVuH3p5JVeJ7bmCnnE7xi800qqmSnVDGjX2YDbGq+U
	jk+k9H3bzIJA842VBhldPExYKJ5OJ9af69/Z9UoUQTzAyurFnGoTJy/47GDdBdImmzUgGn3SKD9
	rPCmYsCYmig+LDvFUqE4ubff5Ry4fd4Ex9OEBFx4qdELILWV71NZLnEDMRLXys89eEh77In/bMS
	YwxA6/lOhWfXA4zv3L1XryA3SF5ckc0EwF9T++5I/JDAyAUdfDgOeA+RPjQ4DQoHQElRJlRMY1v
	4Lcwp2pc8ix2YVJfXXqBuzlGntgcQQdV3SeZ+5oy0X7VCOPKs/cslkK+VvG0tUn2TBc4xDwph2I
	X5mWaJlfgXSVnVUzLvSrxM1Gj9/hzfGRWb6k07VzxibhLUTb3P6rGg0EsZFYikQHZCkpuPPCbYO
	Bha1pio2wU7PRXnpO42tklSfxYX2bWPXFwLGqCUp5+dmYf4mEroEqrHys66YuwSwTizNnFv/oFC
	YuTwxbJOCOvIrBBaCMn1BrJMzQHXopX0UGvWC
X-Received: by 2002:a17:90b:2749:b0:3b5:a3:4433 with SMTP id 98e67ed59e1d1-3b946181500mr1936903a91.34.1797418337814;
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:17 -0800 (PST)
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
Subject: [PATCH 2/5] ext4: report the project ID and PROJINHERIT in statx()
Date: Wed, 16 Dec 2026 03:47:34 -0700
Message-ID: <20261216105146.1375614-3-adilger@dilger.ca>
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
the project feature, and report the PROJINHERIT inode flag as
STATX_ATTR_PROJINHERIT.

Without the project feature every inode has the default project ID 0,
which cannot be changed, so STATX_PROJID is not returned in that case.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/inode.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 10cd85d4c7..2461a901d7 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7218,6 +7218,12 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->btime.tv_nsec = ei->i_crtime.tv_nsec;
 	}
 
+	if ((request_mask & STATX_PROJID) &&
+	    ext4_has_feature_project(inode->i_sb)) {
+		stat->result_mask |= STATX_PROJID;
+		stat->projid = ei->i_projid;
+	}
+
 	/* Return the DIO alignment restrictions if requested. */
 	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
 		u32 dio_align = ext4_dio_alignment(inode);
@@ -7258,12 +7264,15 @@ int ext4_getattr(const struct mnt_idmap *idmap, const struct path *path,
 		stat->attributes |= STATX_ATTR_IMMUTABLE;
 	if (flags & EXT4_NODUMP_FL)
 		stat->attributes |= STATX_ATTR_NODUMP;
+	if (flags & EXT4_PROJINHERIT_FL)
+		stat->attributes |= STATX_ATTR_PROJINHERIT;
 
 	stat->attributes_mask |= (STATX_ATTR_APPEND |
 				  STATX_ATTR_COMPRESSED |
 				  STATX_ATTR_ENCRYPTED |
 				  STATX_ATTR_IMMUTABLE |
-				  STATX_ATTR_NODUMP);
+				  STATX_ATTR_NODUMP |
+				  STATX_ATTR_PROJINHERIT);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
 	return 0;
-- 
2.43.0

