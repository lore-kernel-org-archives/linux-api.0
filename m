Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217498;
	b=XZwYdy8EtFaH4VjbWzBkYfi3g/0FLAMshB9xlCStgx4xgVpHNNmrabSn9dD5nEZPYqBj
	 SmTetrw8NUW13vNB86EG7sbHKf+BiXB5+NSEvsVUGkqV/W4rZ0pbpIWizML4vsAVkRoZr
	 Q8Dbq3TKqxhiinFI6ihKHS/EUPc/zhXS0EbZ2Ve5PCGFCey2EtdYUup4eQBVLCWVgqWPG
	 7NkXZRjWX7iFBdAg4VLqJJidkvH7V20XFtAfzMbnLYV1iP6ORw5JolwHMkVRoNo5oMADp
	 jxwJ672PP1RNyiZHnuM3P03TbMylxyGz/ktrW6vjisJK3cIihNNj3jZbRs/RsgTrW5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
	b=QuHc00AxO5UbLDlA8U2WFQnFW6pFE91KNpGvqtI6s1YTKNkXDW4t95b3s3ZTLKd6qExE
	 /97gM2ugScSVEphfMFl1zeCSiUG1Kudj9PyQsc6ffA6aJsZcWbha24syGMFhy1BBTMcwO
	 702RtSvKpW3nclqIN1Xty843D0YsC7Q3KJkeyc38N1p1CluhTTbfIMwX8RkJbsZNjfzdw
	 iSnnLlTxgwHRU2Efm2cqDz/ESv1hxsRy/D3Z0HMuFeWdSYcnmlGfGNi2D2odXHYLWb3o4
	 Kc0SpLYF9SmlRGCPwRb6ItfQJRHKcbi216rFW8EosXod5pKcsSkjUYVGkVsC6Rf5gHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KaCxAqBY;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B03AA60A2630
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 03:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B03AA60A2630
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KaCxAqBY
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-574ae6cc614so2705382b6e.1
        for <linux-api@vger.kernel.org>; Sun, 13 Dec 2026 19:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217497; x=1797822297; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=KaCxAqBYw/bt5Hq3DahFWOknHuHU3ZkobSDJ2FNy951ASBIclqqDjD4FkfrLpvxOBA
         VaEBgXxyDXB8HI8I3UnmW6DEXrzeH0k5J2dtp43tB9+bWiZv4ng0XKW8VdnKsduHDQcM
         Yij2fdQPKj8YXpyXZ7RFjyREnr4kf+qdOMtHsillZ9T8vhBGIrYFEeX1idzMptJCtqO+
         NXXQzJdc2Esgv89Mku5cpo6F8nZfMj9hZc7QBz1wtibB+0yjMHkOb3KspaVu49buWN/e
         l+mXu9UAnUg67HEe5E6+FsW0fJgf5/Zxh0Usg4oe516JJ0s3F4ZtvIkCz4zV8H6wACNe
         SZNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217497; x=1797822297;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1AnTCqwO30GlIxH6rfEXdrKiYZGnipkx64h7GBapVuc=;
        b=aLhhtGmkmasNuJIkYoeQ1LMJnmGjmiz1m0575xMvaTNeoL75Iwak9ktdjtNHlmTBQr
         XKWuau2NDufHbbm15Wiox4nsd60ODpEmo2WEoEQ3h+YIQ0a9K+BQcn0r/Avsf2j1Axd9
         erqF+LveNbLsSOKgnqNrIl4HuUjfcoXOhnI7MfTNbh7aBiDUItNY/qJnDtaXyoPmU26W
         3el+uba8sLGVFFHc5eVNzbjWs7VMEqA7SKE7g56bILiHEJYf+ESJK1NIiRKBH83h9Z3j
         qtq0EaaLRGJcKkwqRhg7ZjG+94mhM9Z1WZs4BTtDPiEC7P8weEin5Kq/WDs3i6weEJOJ
         4+eg==
X-Forwarded-Encrypted: i=1; AL+hErGOQwoG+5QvkFg66n1ZbxLhsdYUeq6TWCZNCmKbQjRhDDgWvUC+hmqoNOoLaB0HLbXxWfQu0T1OB0k=@vger.kernel.org
X-Gm-Message-State: APuU4Z+uggesYGRxHZod+BqpBgcNEMtWZy5ydpTz2GyNboB5rEQyyoo/
	1gkNRWzTf7REbKlrXi0+tzbN5q76n6JQaC4AZu7sE0fZVA7SQ7CiZjCPDge8RC8BdG5DVHSrlnD
	wqVCNBR2PDEaIaqusPS5JJEaRPg==
X-Received: from iohf2-n1.prod.google.com ([2002:a05:6602:a5c2:10b0:9ea:d3e5:958d])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:4dcd:b0:71a:eb80:7546 with SMTP id 006d021491bc7-71c5b4a38c7mr5284173eaf.35.1797217496566;
 Sun, 13 Dec 2026 19:04:56 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:46 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-6-souravpanda@google.com>
Subject: [PATCH 5/7] vfs: allow fallocate() on character devices
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

vfs_fallocate() returns -ENODEV for anything that is not a regular file
or a block device, before it looks at f_op->fallocate.  Let character
devices through as well, so that a driver can implement ->fallocate().

No character device in the tree implements ->fallocate() today.  For
those the only change is the error.  Instead of -ENODEV they now get
what the checks further down return, which for an otherwise valid
request is -EOPNOTSUPP from the f_op->fallocate test, as for a regular
file on a filesystem without ->fallocate().

The first user is device-dax, in a later patch, where punching a hole
releases device memory.  An ioctl could do that too, but
madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
through ->fallocate() lets an allocator release part of a device-dax
mapping with the madvise() call it already uses for shmem.

The permission and sanity checks in vfs_fallocate() are unchanged and
still run before the driver is called.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 fs/open.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/open.c b/fs/open.c
index bb484b07390ac..95ae2d2c1f075 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -321,7 +321,8 @@ int vfs_fallocate(struct file *file, int mode, loff_t offset, loff_t len)
 	if (S_ISDIR(inode->i_mode))
 		return -EISDIR;
 
-	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
+	if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
+	    !S_ISCHR(inode->i_mode))
 		return -ENODEV;
 
 	/* Check for wraparound */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

