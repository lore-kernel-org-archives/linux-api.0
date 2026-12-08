Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751984;
	b=nQWY9YZLY+tgd/zGhj4obdKldM4aykTZR87E7JO2V2dhM+bVNlKakzSa/vSclGUHpmpn
	 n/24vGMEqwySqFmy7qyqctHxbuBcQVZqNh51M6tfdMjdRxbJLZxPszbtC7oKzZeo3QGco
	 Nw344NEoamfN9NrNuthRoTUTTBXcf+nAYL+TfMMUBWi16DaLAlV0Sst11nUTpSZf/fYEo
	 Bmp29x7+zf0s7niGxph3xHSJc41h+xb7lUNwlGA8WGcfUbGHQlmla8VMKLrbA5cNbb5Ax
	 h/XAB46VPPaNRay0+kYUGIztkRio75yO7JhTslT9yH/0xoWBchvBQzqtus0sWbfSoLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
	b=QWGls8T3lerahO7QJKC0FSaaVs+BoeohgwVoI+lHg3FDYzTf9bjwHXVp5U7TrLNhi1zX
	 bjqfFw3SacPCzh3N+0o5u4ikjJlEttu4PQ7YR90RYRMv+v4uj5RTpU9Jjy3xuEH9kqJv+
	 Px8m1Z6DzDcnikFfOCh8SRQLtec+5J6mJVGvs4mHMrY+/DBw0A8h9nCyInRxMRTzYANbu
	 9o+AuScSNESXjSoQJYWentiy6vecFNHAOHfEqvVABS5a63rVeuA9HBBGSt8BiAgO/Lda4
	 9B9UnYP2XI4JucOZ3yYeDpe2pJ+9WEUU6pOHBXoYScXl/tsSPe83/V/vKAhe5lCCqfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE70560A6F64
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 17:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE70560A6F64
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso33965e9.0
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 09:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751982; x=1797356782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=P0aWS5oAEGi47C7Q/Hpn0AxyhToFdULHC1+eE4c4vV0GOmAKmbdHBHmiUr9H866Tep
         ZC4c8NLuSNES1HtXSQjx1EZM3Oh7W9dUNs6pgx0LPTig5D4McNvNbBjOtnGL7PaJvFj6
         kfvgKxK1MQ5lKhG93ay0O8XVH/a3NKXgzlhoco0cQ14jLh0uiJYHtTtScPOPVQJeBSm8
         Np219OFlyBRwn4kTanIRPRx9/tqq+3YSysm4LROEGzzFmdKhVmn093u6PiGUzb1bkieH
         hNzsKemgMJ5ZfVSouOZI90LRE3rpQqePiYH0crf/CvWwlbIp/c4JUsa6IfHgeBAkuXcy
         oIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751982; x=1797356782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=xMUVO+VcjvMdn+pfyVKQZ/kmoIvH54/YSWDnkHj7iaCOVU0WKUeiJi90Q+dAxSrQAF
         ZeomPqvdk2vwpgLJfv5oNa9Kv9x0YQMMbckE/U3b3ilaArr7WUj4zb/SUjmnaHjCVSAR
         r2KkplafJFnKw1MBOPeXLxWHSNDK4aqdDXvLly0PV/WrvLe0Xc9pL7QMj/U5p4o1N5Rq
         p/zVUMjJVzkklmcmfEr3WB+79jxrPg0wrFm2hwJwTDVVIbkz4x5VCkUkKScArSTP+TMe
         MPBMUgAYZ4uCs9zpwIJSdDNi+IMf3mXUl9tuPDsjOL6VJIKN98cKbehaNr3h25Tk6ED9
         kdRQ==
X-Forwarded-Encrypted: i=1; AL+hErHbj82+N9giZA3lswpFf3MjFOS5C0OoW+7yFqo6JyRQCSPOpLKp/lV+h8xJfGuoq60nv9FsuKef2RQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+6CxEKvLOj9IC+AJD+furrFlxPK7UA5RE11ZkQO4/lMkWZ4euy
	XJsryK6FqN0Do+qn67raPm1tomhpENBjP7db6q8X0L4ibvw1yoWzPdoE
X-Gm-Gg: AZFdTZfPD0ArvNudRqdNmMr7/kkaf7V3Iv2Wz47WanrpgpeF78BsJgBjmpRsNkR+eq7
	IC4E/5UV0jXimugZU3PTGVd6Rmgo+7LcascpiVfKWxsJFHmScHK6zJImerLaSakeSu7qyvaYklL
	3/+F5TaqUhzsaWMOLcjK7VK0FgLG6DBAJYsFVpx30kB16JRkca7/mwFTP7FxdfkaqQ06IsxB0d7
	rSb5SuRIdhA/HmaOwtqcuZu3DghZs+v0+ulw+gGdvYgqSwD3khhoi0zVojqb5CozLumZoQ68r3w
	UUbx/mV8A65uzC3SzB0MU5WbbKlslCWTFZ/tOLRV8K8YFOUpUgfQbS/VDICRgjt3VUJsXnpoqT5
	K7vB+48amLlJWhkB/Vc4qTYG0vqZHgPi4nLRqj2kJnG/xC2L6WlQxDS3Irl0sd6GYpdKIAIC3zH
	wmnoNAO0xxZXh2Vlj8EauGcXOavIl5XZOTdbEHbOZgkhIPctL3ASg65u02H+SBwFcEwL0DcrowS
	jugqoPvURER7kpxmrzDP+IjRj3tVlcggxzm//IbRsaxpLtdrCbpHCA9TlJPflfLUuP3dOXNiNT3
	XjcpwedFL4q4Rw9WLTBB0tds
X-Received: by 2002:a05:600c:4f0c:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bc0ed341bfmr1314385e9.23.1796751982101;
        Tue, 08 Dec 2026 09:46:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:21 -0800 (PST)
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
Subject: [PATCH v7 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 18:45:53 +0100
Message-ID: <20261208174557.468649-9-koray.fra@gmail.com>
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
index 1f335dec37c5..1ae4cf0bdea8 100644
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

