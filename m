Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827206;
	b=d4TDjErslRddSfgvQiR1GeV3q5vAhd7uOrSsmpARZMQhwoT5RDgdTNlddR3e3wIvtkXg
	 3verPjfVtoCanK5+y4vL5p8yDuUkKrEmi1C+149Ox7fh+Js9XW8xbePrfMn2NtNbTW0gu
	 Yv4T1OSav9wqK+E1jA2SWhHGYeOTy/ykNaSGBB3C6no6Cyf3uAoSJjMdlxkvz1Lzf8WRY
	 SGFpUTrocfwULJFpVNtdXnvLAbMp6fevZc6+Mm+CkVHuZGDo4qyW6/bvqXbzOM3Fl67nq
	 lfbL9mwMMqpsiiM676U0DnAKrZoKlf4lXvg490LvQQd/Y6EdzmRoD7QtccWz2A6SW8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
	b=VBD4SceO4Ja5TYXwm3Uq0XaVv1hYKJU8/urRXp79K1dqsZ7DN3nWf0KV5Amz6t/F2guv
	 xKr+HN/xeE/fpKY6MxCFDSOM/sTNQkecJGcUuM46wgCFD1qw6H1akCOKy0GVkfCenAGJ5
	 WJGqjzizEhN0s4tXZmqxIqJf6bh2eDr+JUmZjpbuKVS6amR3/3/TNHR5VnPasAGHF8os/
	 C4Tu9BxL2F5KOIJeSUIvK4ukdUHTZmkB8v/yczZild8XBwA9asEMutWBiyA1soRNHF0Oi
	 CkoMbX+0/S86kRQOIMFmBOy+g8i2FGqiB1FCqm5iPSEnZblcojKzBaNeZ6H+mDQPhZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F304C606A6A3
	for <linux-api@vger.kernel.org>; Wed,  9 Dec 2026 14:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F304C606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qgveiqCC
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo830134f8f.0
        for <linux-api@vger.kernel.org>; Wed, 09 Dec 2026 06:40:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827204; x=1797432004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=qgveiqCC9y8wloi7sZCkLN7wmIgVt5O4TilhdUei4+ujMzMVygtrQLs149HXEIMdza
         tJEFfPDc56WC6t9OXAZp4IMBNj6M48nrA7fFv1us/cHU5I7OSydQoCHE24DUxnYglg2p
         /tRzLWUJpYZgGno5/9yt90KuIa5pbnE3PUzChy7+hpw8qOd7oZpeEUEkNqt8R/MEP2qW
         L13VSfqNKVWpasEVd1mdLM+Qjn74XmeO9TFtheTUaScYclXfEeHCWL5uX/B7PLn1RwhB
         /xlH8JgonH2hyIiB6Zt3t+74ttowg0ybH5EHs4c0zGKgSC3gkv4t4e74/CEHjtUOmJVH
         brIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827204; x=1797432004;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZTTdqRCUX8sbRiWAQHatD5maw4GsTKtf1NAGrYumuE=;
        b=XlugTAK2ydQzLtp8oQvuPaJtIP2Xw5/PF5GSIoa5OUGRGwlEX/1VaZcAzjkn5KvjF3
         Iblge7oMtmRSN9GSsPGKUgj2AXzu1H5UCLXHEZhSjhIzLzaqOeIYl7TJDnZtZQ1HAhYm
         uzFukK5M09LqTkuo3ohgdFhkNRd+GOeZX8o8gKUwga00EdDcHWlKDi+A3NyufgJz+ut0
         B1fhxD8ifM96v33P5tJML3Jj/PaoQ96951XUvwy8BQRqW75YBiMoMYvMLKvtAo6vmfDq
         igu1/oaUnMwqpoFM3NGqz4Vb/xYtHymeASkluxjfJirPw+9Tn2r/UqWmh68IxwgNZoaA
         Lo/g==
X-Forwarded-Encrypted: i=1; AL+hErGXt/s0xnyk1Z92gLDF//t/cfQhsyqWyF2/Am8wRcvGBAgTHVLh7nd6kl3l+SnTz4TX8dhDfHEvpVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4x2mqlWsyiztoC2fE9uAkpRgdQkAjb/4TZEpvO2mFSnzgeQrc
	oUx7x+3eCdGvx9bKtxnwq1nPsfoTCU8p8N/bLLougwlcXpcz/NZRAI30
X-Gm-Gg: AZFdTZc6ln/6hfNey7ZUJdEGi/SMDV5UE/NirjUAB2nC6+ZdnRuuhSRaeDp5zGd/CGp
	4h552imJw/XMVWDaAIYQrwLmv+92fkzRIOlOVDd5EBSYBe+C43IdIjIecAAbhUZFbCPZdaOCqSM
	ee5cWiGOxnQU1hD9TH4jknRYA0cHwQUtdxZ/4kOtWN/32bn4KilpxCA3zIJZFVNYIkIrjKILE8b
	GKPf87eUoS++dh/0YdtC5tEZXBq0tJwEgsYRhV5CaRAq2JmpnUWJs2Q3mVgQG7pT+OcANZWCYZ9
	q2yhJ77IAkbN3vnDotjspy/OelsuWNtxPoBrzB7AVgJFR/nw+GilHOJIOcF7qNdK+jSQ5GW6QiI
	8sxuGgMrMVQ7aEP01huZI3gdDs1eUIZONXJHIoXZzF+tzXWA3fGKz1wtonu6R4QmGtRzAf6/jgn
	2hCGQXODt/fpNj9EEujzTTuy7+Dj8fECdoPMvqqZripKAqanT4hRtAPdpgUbR+zKZrgkWm8+HkR
	cyD93QmH8ytKNG7XfaBC+LcRrPYkDNWHisKKajSayN+yoctnhonof8V+LvU8Kk3cWYLArFwbet8
	kVxk/QjuGEpB3U4nkm1L8tXR
X-Received: by 2002:a05:6000:2601:b0:4e1:7594:a89a with SMTP id ffacd0b85a97d-4e17594a8eamr883866f8f.2.1796827204242;
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:04 -0800 (PST)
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
Subject: [PATCH v8 01/12] fs: use goto out on error in vfs_fileattr_set()
Date: Wed,  9 Dec 2026 15:39:40 +0100
Message-ID: <20261209143951.211723-2-koray.fra@gmail.com>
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

Switch from using if (!err) { ... } to the cleaner if (err) goto out;
in the main body of vfs_fileattr_set().

Reviewed-by: Andrey Albershteyn <aalbersh@kernel.org>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
 fs/file_attr.c | 45 +++++++++++++++++++++++----------------------
 1 file changed, 23 insertions(+), 22 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 3b249a0a6b36..0f2975c9b7bc 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -285,30 +285,31 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 
 	inode_lock(inode);
 	err = vfs_fileattr_get(dentry, &old_ma);
-	if (!err) {
-		/* initialize missing bits from old_ma */
-		if (fa->flags_valid) {
-			fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
-			fa->fsx_extsize = old_ma.fsx_extsize;
-			fa->fsx_nextents = old_ma.fsx_nextents;
-			fa->fsx_projid = old_ma.fsx_projid;
-			fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-		} else {
-			fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-		}
-
-		err = fileattr_set_prepare(inode, &old_ma, fa);
-		if (err)
-			goto out;
-		err = security_inode_file_setattr(dentry, fa);
-		if (err)
-			goto out;
-		err = inode->i_op->fileattr_set(idmap, dentry, fa);
-		if (err)
-			goto out;
-		fsnotify_xattr(dentry);
+	if (err)
+		goto out;
+
+	/* initialize missing bits from old_ma */
+	if (fa->flags_valid) {
+		fa->fsx_xflags |= old_ma.fsx_xflags & ~FS_XFLAG_COMMON;
+		fa->fsx_extsize = old_ma.fsx_extsize;
+		fa->fsx_nextents = old_ma.fsx_nextents;
+		fa->fsx_projid = old_ma.fsx_projid;
+		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
+	} else {
+		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
 	}
 
+	err = fileattr_set_prepare(inode, &old_ma, fa);
+	if (err)
+		goto out;
+	err = security_inode_file_setattr(dentry, fa);
+	if (err)
+		goto out;
+	err = inode->i_op->fileattr_set(idmap, dentry, fa);
+	if (err)
+		goto out;
+	fsnotify_xattr(dentry);
+
 out:
 	inode_unlock(inode);
 	return err;
-- 
2.56.1.dirty

