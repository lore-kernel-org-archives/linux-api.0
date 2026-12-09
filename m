Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827210;
	b=Q4LM1+fZYvTKJZ6GNtmqj0RSZRhPDL2EriITwbO7YVM4uxfgMjrgr28gdkjAY7FzEWQP
	 n1VdvoQG51KW93q2DZp0PTrMPJZmg0PlqKp8rmqEtcHUt/jO1krzVP7oh8z4dzJvnomHW
	 bo1EkO1xvz67kDGVOH0rXlBAtAazzGhTfLET9QojNEs1ikfg6vwGm1ng/LAeef1l9BY7p
	 8U95liIbDdBlyKj/5XzMPmXgxWIwX43zjJzu+8bj9GD3A6tlLk2KatoWzxNyBq2EYev2P
	 r4arPHXf8rrPoPw7vKJZfcvdDdYgJy+TmmnjEDqaRxJOvCaOD7AegWmd3bIOekLtw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=EWuRexz8bzVyKQE+9RNyedfvDa7/qOnv7HN6sptOrOiUGW8rjstsKCpuZrmNxOJdMJ/7
	 b4ATE+N8KFqfwvux2ANABWMs9gh0hAGIanZWdlPQ7sbHI9gMbEhYZ9+2iydnUdAabPGhd
	 rT4Mp6fM1L7p48fC60ChhkAmz4BNJU2VU+dfkrUSvF7j+bD+qE4Izh79Xbh9x7nS3wkOJ
	 He1eTQ8k3itmtnktRIwUkQY/0lOG6HJLvrwpAa+Ho+l4W4SucrKAmoFeNWfPS+1kxaAXD
	 7eDBbiY3nxDWJLJvRWgSD8lMGkz14QRfP2xF0NRkbKoCC0cQSobwOawZAATzM9SO4Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ1DKHaM;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDAB60A262E
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 14:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEDAB60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ1DKHaM
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a32576da88so563818f8f.3
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 06:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827208; x=1797432008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=SJ1DKHaM0MshBWUzzpgwLUikULYCi1J6ogaaHV71FbepBIU+dYR88iDGlDYKRzfxuG
         SyErg3DrA98xwx8WXOFXIYdIaLVmMD6vaHJiFNJHMyFuMTqR2Sjc918jwd1e/Y7nBQ3z
         g2iWcPuCnb7iWbbY83RDmPHwb7DfIM9Am1eMYf4pdYYFFR/Re1S1XoKF7i3ObqMjqTBG
         sPjIqZRIHcEcznPnCJ9J518BG5lIKQmzQiW/1O2w+6md5PbAfMVxdMR3aeQjaGf+twml
         C4b5GhlgPkt51EwJDNkvPWxwdDOqW/egUO0i+YYxMS3oO6pfWzeMZx519zC5MAOzcumk
         SxUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827208; x=1797432008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=mPO3nPWTKKf7XmfuL2eymt5maIQ3Z6OCAwf5bbtYL9SHLeFcw5xxhvbdATA8wrdvqm
         R+TZBlhthhuQvu2d6i4bowftyjgy3m4XsL7FpfUmHaiJpu0fAzatnXIKg9bq/oFdYUQr
         xWQTlSQVC7Io5GVWAKt8d9y7O99muaZaxmytDzqhmOmk1sErTKLE4TY7U+7wCtJkZzWc
         BRYGlyNfEsMiiisgoF2AwFl4vLvKMQhhGYoG2fOYfp3lrjazdEnjcDD9Hn0oFLCEXahM
         tLOXc72NKp7UUDYYEz7i00/F4ukQIfUyY2g0W/Q2VTni0mAQxK8AZNapq5mfOU3/xbuo
         CHcQ==
X-Forwarded-Encrypted: i=1; AL+hErHNXsT9xbpgM36T9m9dW2O3UPP0WOF5h1gDw6c5/lKNUdBE9nb8ocDIDhxol3wshfjC1A5UejKCYbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUn3eIFDwsrdWkRQ6FNan+RwWfp860j7a5Z6GMxhyEn9+yEbYG
	j2UJq+f/EJHz4gdHHMRYySY2WTlq/SXvLuE/1XXWIwgxmPgbNJPa9O8V
X-Gm-Gg: AZFdTZcBxkL+Voe7bU7IbOj1QGhiX8I50NBcq22TSIudnBJLk0ONyZm1PqDZ6+KkU0b
	hb9cZ4dj4Y13F5DRW6kw9wef8hON5bRjxHefka9elWAMN+cmCqo2E9N0cgKukDt1iPtHPmnZskd
	ncNi5/ZLuLGwecfd/C5KHbFHIl1+vFZMNoqPH2Nftns51Ml3XhrM6Jyarb+RM+K2lzbabf1g64T
	Tueyg2oWNTDx2WLB2JG04ABh4Ud0N7uy/eJm10ZTcR9omCm5FIJmL6fiqJkfA9uLcvc1psEMNGD
	lv4YLHa+WTl2OGsKusmh7GBOzPM1XVzvG+30BnxzKz6+MoAqb+qA29Gx3wyas9jhIikxdVV9KH+
	HNSohnMqpR+N0boaPBLqKknNJWen9c0bpwGTV5yhSFP1c97cF483b/CCca2UdVW9y+ijoPN2LbW
	XcUJpsWLIwWpFWySiuTkIoLbGiJLY39iPP5ofiYoST6GhFHDJac3uS4x7/QmLlGt2tkAz2c1GIR
	mTzPo/PRBl/y4PG2B9ZPixD/mvOWtRvW+wwLT2IYnvH+ka95LiGkadvhDfWK1+yw3KsUn8zRqwv
	zl6rh8zFOpP7B/PhlQZl07Vd
X-Received: by 2002:a5d:4691:0:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4e049ac0207mr4887820f8f.53.1796827207557;
        Wed, 09 Dec 2026 06:40:07 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:07 -0800 (PST)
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
Subject: [PATCH v8 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Wed,  9 Dec 2026 15:39:42 +0100
Message-ID: <20261209143951.211723-4-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

