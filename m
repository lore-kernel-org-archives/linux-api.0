Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687556;
	b=qmse8x+0iga/h6Y6ZWSac8f47o7PukhIW7tHT13lwisroGSFQmWoqkdfxeqTNhm62d8g
	 mslfM+kBVjl3OwFTwNZj8Bdr0BRAcnKF41K94mC086cHEajQvM8rj42rh0fXiQDU4hz5z
	 T6ugVLrj9ofpLRz2QGO+Adv8hgaf+7fZlUREyDOBZi4uaTBqlgRnKC0UOgmtN+8GxkXVZ
	 viR7mdrlpHs5zo8Pe8P8wwF7RZsFCRnOfH9uN7puOeaq3R9HeyFb0wu/7aKulpECLw5P2
	 0vFRnxL804V1PDwoct0BLwwVXFy46CiEnJZnhu9ZDGjC9sicZYfcBJnKd3ZBtpUQ3wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
	b=ZJklABD+bUku6n6Dct/5qmvzIs2IQVQ5EUwjmT/sJRS9A02CLT9EQpX7TvbylBrPsN32
	 atAmGcQz9jhlFN2S/4QgjC44Xey8e6H0uIL7X8XParTfC3CKNwWjP5HrZt3vc3EcDc+cD
	 vulFU4vAGV7BR3a3Wk6mMPxdpGZeefl6QggisxmxLZL+ILv2UnNR8krDH+a2zWMedpXwP
	 lkZpMPXKFedd7cYQADvesfG/0WovJD5IImFYQeL4IRjZi/gOzRfHrmLETpVeccp1kEJFD
	 5FadM6seidk3PVQsLppPTxW4QnP1ItJBz1SYs0D5FFbT8GRkgf1Nawio8gq/FOBZFvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Xu7/t20L";
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F70260A6F69
	for <linux-api@vger.kernel.org>; Mon,  7 Dec 2026 23:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F70260A6F69
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xu7/t20L
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so26641545e9.1
        for <linux-api@vger.kernel.org>; Mon, 07 Dec 2026 15:52:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687555; x=1797292355; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
        b=Xu7/t20LJSH/08WrlezufATSpEFLUA7wHB8gwbbp+3iqEU99C0+wGXERJXe5iM912G
         bRvjEUYz0Bsvk4PT+cxpWfi+QN14IGwOQVy/5OC8qsEoTXLgw5J6OLFP5YOHLYnmxMox
         QCKT7rkgxEWkE9nmBYjhT99ml0DIS3GcU3mzniTkTO72Z7RsTOjbayQE9IvXksmNZ1bT
         MAbXoA4LX94HSq0HbLWNXhIcSIu6AazPt2OTRPGLgerrcs4zqz9PHcGWIkTImVj8OCVm
         FhMx+yEfd/IhLhm4oiHVsxSez3KM8K8WcKO3o811dG63rzk8U3h/KR64S/LVHbZctYxc
         JcUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687555; x=1797292355;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MOV/Ss2r2mtIPV0zen4PROdeYEpEqLUjvCZdir8Nc0A=;
        b=Yxg9Z/s6U7qCPKm0Y0pqR/q2SVu+MijzGqLqkIjzD0dCJ89xo7tmKPZe2ktBMekAnR
         0ghderQbohZJer14msF/nm06KYpobKpjPpt2+G/BpjnsWnHINwEvzq4zTCZaR4j0go8W
         QO34jeO78Pd8ptQfwdIeiz2fjsIPLfXqlpAKxxvTk+SVh8cOj28c8F3F2UIJvYZXGHED
         RXIbZvXRkdi8EpgDw5VrHAXpfIPkhT9loY+jwPkbGxlIW0awNw1lUAKqiqY/M7cIFPNK
         W1mAyBMV+GeG/gceCy7JKSH6qEh5+WJN2KaH+JdxMeJyIU0Gd+tBvv7cVOoDfThJOIYU
         tuwg==
X-Forwarded-Encrypted: i=1; AL+hErGSHfbeWCSUcd7JHA2gnGoGzNzwG2lGmeBwoAID5PDJDShYTjlvORz3kyGuduQyFCPibhhSLl09F68=@vger.kernel.org
X-Gm-Message-State: APuU4Z9BUGcBVy7stuVs1PuRdOM2tEL6bbDIZ1QymzGpU79V3JVjq8zX
	jRMS7ig0Mf4IY8tZFSnVfQqRnQh2mv/wpdV/ij+FpP/s2CS+tjycpAt8
X-Gm-Gg: AZFdTZceWJjztC+0gu1/tzZhawXcdaCg0GajC/k+zHIUwjjrdxAWYwVzOBFb8u0emxk
	xdbxkZy+jPB8Vg/vdM8Haq0FCpkotUVSrsJB8A1cLI/QEnRxPTn6Qzr9gasefqJfYlZQi7CkhOI
	96o3IjBL86kV/9y3GoJMgnKKFF1dNVld5R1uGVMt5zIfr4rUZqH5v5vzbttiKBxWMPqJH/XRbmc
	I9Pyu83gKEvVEUyMK7ZJq7qxzBBvVrRE59CcJWEuHw3QcEoVY0k6gg5RNjprMDIzOBS0Xfzt+R3
	Wvs78QTSZEmYRKPTfvq9QTmUoGHp6ezpJ5A4gZ5ug1u4R8GaprlAOsOYFF6nlvCcE09kIiN51k0
	/xGE9k+x24uzwS6zqrUtBe4Z+B7H08Lp2PPivSC62tJadibybiQjSo52NV3qdlXQDgGp8edz8uR
	8OICZFAp9hWL4WEzezdJT2KpuP9EeWBmVhn5NhnL7t986VG2sIrGabcicNMgY5/ifI6tNkviCwi
	YgnOiqgZvmTYGKFGbB5p72auG5CXLoVKOqzCGwId6XffqO8X3MJ1ItlXQgs3nnhv5fPKwh01/MV
	tvbB7BH9ebiHA52DareJ8wptERx8P3qiUMbudhxxhR2W3A==
X-Received: by 2002:a05:600c:4f88:b0:4bc:4de:39bf with SMTP id 5b1f17b1804b1-4bc04de39dbmr47843305e9.14.1796687554593;
        Mon, 07 Dec 2026 15:52:34 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ad3a5sm34475722f8f.9.2026.12.07.15.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:52:34 -0800 (PST)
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
Subject: [PATCH v6 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 00:52:01 +0100
Message-ID: <20261207235205.2180813-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 0294ce4c5bab..feb67b464373 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

