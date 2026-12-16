Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418338;
	b=KetNfOiY5yqaRIM9GJaAN+T6rRQ9wbkKpQgDEqEx7FMyT78gk+9TFWXtVI1Qh6NzjOAa
	 FPK4eqWvlmvmUuO2cuRCmX+/3Mmdm3VPjwNwEfMOSAagE5y6sK5KO53jTaCv3wiIc6jOV
	 Jdzdz8V4LPzEmXL+0AvVg4v2ICznfvrjtusPyfq/ugcN8ChzaLAHv66z80CCK87uXcs3r
	 w38hDt0ygIKp8sWtRSx5bNC4DTWKMqgfmDlWPjzXYwxjExekOyg6MMYbWjbSqzDZY2I2c
	 EM3Uk68bwG7kRZoU29Kr/+olhBafzJP5VA6+L6Q3bFAecYfDbL15CXvTS/3yVnhTn2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UBrxRDqJPrHcqWd0oMvGgLfX4JFYvoZlT9OgHeGd8DM=;
	b=hnCrmdnJZWwxkpCZeNoXFWpw4/tFxcUFwdX4oftJJ/HTSoMOYlbnjaks51b5Wx/Sjc4b
	 +7PBHBRHbeAkGmIzo7wVonzLfGrSdrO7H7xKleFulKfGlqFXkymwyRER3TJiVh8B6ycyc
	 sEF+K/K00Ml9atxK5XZI/uGLvRdztQJV/ZJ8/MFWVG5Q+Rf6pJyM7elPkl81w0gXmYlh7
	 bsJpSfZO7D6vrrIpYAOFw3ihBwKibbWUJenZAZyjRn5QX9owi0C6HNDuz+f09Yp0IpPLw
	 eZuS0MZhXAjjpg57abIwT964BDEw/wcYGIT/v1Ky/7NbTuVlw1m2ugwtbwbmcdttTrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EfVxczZY;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F14D606A321
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 10:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F14D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=EfVxczZY
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1160837a91.1
        for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:52:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418337; x=1798023137; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UBrxRDqJPrHcqWd0oMvGgLfX4JFYvoZlT9OgHeGd8DM=;
        b=EfVxczZYcvur00T5bcltVKl5T9DfbJkxPwzR1q6t8ikBeoRAjES09IFIg6ubuu4N78
         3W+ev4cZeDBjmYBluTAkp90PA5kXF0ojzb6PEYJTQzS1kyXGLaf109+v2ShdMt5UVerC
         GGT5jN6TG6BSntJ8AQJugRk8HDnMW6vHxK8ToNQ9BVjwcs3y2TmNBmdaJ4TiRlMxCIWy
         pxHCHSJNuT1V8/5TbIfRg2AQVNLZSleUYsdYgSlras4KLjK7WYTcJXT1Xtxokg9OWijZ
         pE33WyqjfKzCnGzPqgGQiMYTkcz3f0Q6wkxphg2Ry8uwRDfcX+3T9ZdwaxdJrGLHshA7
         +h3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418337; x=1798023137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UBrxRDqJPrHcqWd0oMvGgLfX4JFYvoZlT9OgHeGd8DM=;
        b=LfBgid183npwIGxI7pHsC59qehq7Czy4kwT+APijCyaA/asfwT80DqSJp+dOEeuS6H
         wNuInm6lUl7yhefRM7UXCzQYrrpuWDL55EnjrPFQ4sNKePmLerNnQlm6kIQzQ+M1ul6o
         zz2D4VVCtNHHfZqJ7BqNBLndnGd2NGgVuOSRpt9FiEsoixDJgRDhK9xQSV0GyKjk7J2f
         k2bDnk9yH3tb/UHVsf6qVwVY5zAaZ07VLcuZ59u165PQ0rwuqFJkk6IelQHD7jJp6Lri
         1B5lT90aX2BSouB80Ou4718HzFkGJEQjJBsw4TZsKQc7F9v2V5qdx2cfS7DESXcmys6G
         fBEw==
X-Forwarded-Encrypted: i=1; AL+hErFtkh/6uBshFa8Kt17qS/0524tzbsq3gVpKf5TqOh1gORZ51xUi5pOwsoqyBbh6ksGo6nyGyn85eG8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGocA4+bgxBF+JxYGKalC2/ZzbvXNL8JPyn7LUUyrH/iKLgErnl
	JSrnQgqsSazU4NLQCJu+LjnHk4K/c8XozO9HLvnabtHM5+kEonplGjRSJr7bZz9rYk4=
X-Gm-Gg: AZFdTZc6ejbvuMVF/64+v0bSk3zZk/Fr2N9QvVaf5bNQ4yAxZ36CUo7bPW0cWS4v1ou
	7KBiJ+/Jq4TRoYv5Q3iKwpte0bLi6xvvAEkecVyeOn0uVhUcZKcHmKKv9v/GfkN0Qx/qMwz7Ok4
	19he6S9GbmbSLWx52tlRQAVrQlWbfM1vaw0H6sbmD/2w6P8t39l9nJsyi9fpOquIIscnNqFAQ+j
	EU/ThB5bW+WT2VhqWk3+FvY0SPDFOXRHQsna554CegM+XpGNxtbbA7q51u6bI3ENFaHB57fXu8J
	fvZJG6bWZSQX0Ttxnf6y/CwmqDXUTrJ4uOgQvk5EfSQ4OhqzKsnFRqsU+tJHwBf9LNvOPn5RgQU
	Bh18CvX4La4rAPKlvwTDTBTtBHvAGKMSbTfQLtYkMYMQ98LjXY6FxFmY1lyvJb4mMBN0+DecSJz
	X+HdEQ6tR1KNnj6gjpPFDX/AnjprcG/c+VIfHwYHzBnDClbBkXt5kcJ5RXlzMG6sBjlxQ1Xv09C
	WAs5RVEJaHLzggM0cCxXtNlHIaRLbSugGZLtHcllhBDqNHRn+hpDnI0+N10B4q0jt4OMaJq/V2u
	ykGxWo4k5Gh36gn4LU4K9aUv8xpjxkeuE0oire1Zt5Vn8cZimNgcz+jzbh3SfbQ+4rJhemLKJmy
	NVCdfzmHh3rus6cQ=
X-Received: by 2002:a17:90a:ec87:b0:3b5:e0e9:21d2 with SMTP id 98e67ed59e1d1-3b94c96dde1mr1484575a91.22.1797418336562;
        Wed, 16 Dec 2026 02:52:16 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:16 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	Wang Shilong <wshilong@ddn.com>
Subject: [PATCH 1/5] statx: add STATX_PROJID to return the project ID
Date: Wed, 16 Dec 2026 03:47:33 -0700
Message-ID: <20261216105146.1375614-2-adilger@dilger.ca>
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

ext4, f2fs and xfs keep a project ID in each inode, which is used to
account and limit the space and inodes used by a directory tree with
project quota.  The only ways to get the project ID of a file are the
FS_IOC_FSGETXATTR ioctl on an open file, or file_getattr() syscall.
Tools that scan a directory tree to report usage by project, or that
back up and restore project IDs, already call statx() on every file
and need a second syscall per file just to get its project ID.

Add STATX_PROJID and stx_projid, using the unused __spare2 slot in
struct statx, and add a projid field to struct kstat that filesystems
fill in from their ->getattr() method.

Report project ID from the initial user ns, like FS_IOC_FSGETXATTR and
file_getattr().  Project IDs are not mapped into other user namespaces
and can only be changed from the initial one, so this keeps the value
the same across all of these interfaces.

Add STATX_ATTR_PROJINHERIT, with the same value as FS_PROJINHERIT_FL,
so statx() can show if new files in a directory inherit a project ID.

The filesystems that support project IDs are wired up in the following
patches.  Overlayfs passes the value through from the real inode.

Signed-off-by: Wang Shilong <wshilong@ddn.com>
Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/stat.c                 | 2 ++
 include/linux/stat.h      | 5 ++++-
 include/trace/misc/fs.h   | 3 ++-
 include/uapi/linux/stat.h | 6 +++++-
 4 files changed, 13 insertions(+), 3 deletions(-)

diff --git a/fs/stat.c b/fs/stat.c
index 3ab98f3486..a985f2ad8c 100644
--- a/fs/stat.c
+++ b/fs/stat.c
@@ -746,6 +746,8 @@ cp_statx(const struct kstat *stat, struct statx __user *buffer)
 	tmp.stx_atomic_write_unit_max = stat->atomic_write_unit_max;
 	tmp.stx_atomic_write_segments_max = stat->atomic_write_segments_max;
 	tmp.stx_atomic_write_unit_max_opt = stat->atomic_write_unit_max_opt;
+	/* FS_IOC_FSGETXATTR and file_getattr() use PROJID from init_user_ns */
+	tmp.stx_projid = from_kprojid(&init_user_ns, stat->projid);
 
 	return copy_to_user(buffer, &tmp, sizeof(tmp)) ? -EFAULT : 0;
 }
diff --git a/include/linux/stat.h b/include/linux/stat.h
index 9c57091328..965fca0d8d 100644
--- a/include/linux/stat.h
+++ b/include/linux/stat.h
@@ -18,6 +18,7 @@
 #include <linux/types.h>
 #include <linux/time.h>
 #include <linux/uidgid.h>
+#include <linux/projid.h>
 
 struct kstat {
 	u32		result_mask;	/* What fields the user got */
@@ -32,7 +33,8 @@ struct kstat {
 	 STATX_ATTR_APPEND |				\
 	 STATX_ATTR_NODUMP |				\
 	 STATX_ATTR_ENCRYPTED |				\
-	 STATX_ATTR_VERITY				\
+	 STATX_ATTR_VERITY |				\
+	 STATX_ATTR_PROJINHERIT				\
 	 )/* Attrs corresponding to FS_*_FL flags */
 #define KSTAT_ATTR_VFS_FLAGS				\
 	(STATX_ATTR_IMMUTABLE |				\
@@ -43,6 +45,7 @@ struct kstat {
 	dev_t		rdev;
 	kuid_t		uid;		/* This is logically a vfsuid_t. */
 	kgid_t		gid;		/* This is logically a vfsgid_t. */
+	kprojid_t	projid;		/* Valid if STATX_PROJID is set */
 	loff_t		size;
 	struct timespec64 atime;
 	struct timespec64 mtime;
diff --git a/include/trace/misc/fs.h b/include/trace/misc/fs.h
index 7ead1c61f0..f4b4a3a135 100644
--- a/include/trace/misc/fs.h
+++ b/include/trace/misc/fs.h
@@ -162,4 +162,5 @@
 		{ STATX_MNT_ID_UNIQUE,	"MNT_ID_UNIQUE" },	\
 		{ STATX_SUBVOL,		"SUBVOL" },		\
 		{ STATX_WRITE_ATOMIC,	"WRITE_ATOMIC" },	\
-		{ STATX_DIO_READ_ALIGN,	"DIO_READ_ALIGN" })
+		{ STATX_DIO_READ_ALIGN,	"DIO_READ_ALIGN" },	\
+		{ STATX_PROJID,		"PROJID" })
diff --git a/include/uapi/linux/stat.h b/include/uapi/linux/stat.h
index b978860590..13ad21f807 100644
--- a/include/uapi/linux/stat.h
+++ b/include/uapi/linux/stat.h
@@ -184,7 +184,9 @@ struct statx {
 
 	/* Optimised max atomic write unit in bytes */
 	__u32	stx_atomic_write_unit_max_opt;
-	__u32	__spare2[1];
+
+	/* Project ID, used for project quota */
+	__u32	stx_projid;
 
 	/* 0xc0 */
 	__u64	__spare3[8];	/* Spare space for future expansion */
@@ -219,6 +221,7 @@ struct statx {
 #define STATX_SUBVOL		0x00008000U	/* Want/got stx_subvol */
 #define STATX_WRITE_ATOMIC	0x00010000U	/* Want/got atomic_write_* fields */
 #define STATX_DIO_READ_ALIGN	0x00020000U	/* Want/got dio read alignment info */
+#define STATX_PROJID		0x00040000U	/* Want/got stx_projid */
 
 #define STATX__RESERVED		0x80000000U	/* Reserved for future struct statx expansion */
 
@@ -256,6 +259,7 @@ struct statx {
 #define STATX_ATTR_DAX			0x00200000 /* File is currently in DAX state */
 #define STATX_ATTR_WRITE_ATOMIC		0x00400000 /* File supports atomic write operations */
 #define STATX_ATTR_MULTIGRAIN_TIMESTAMP	0x00800000 /* File uses multigrain timestamps */
+#define STATX_ATTR_PROJINHERIT		0x20000000 /* [I] Dir: new files inherit project ID */
 
 
 #endif /* _UAPI_LINUX_STAT_H */
-- 
2.43.0

