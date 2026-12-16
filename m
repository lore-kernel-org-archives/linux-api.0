Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418342;
	b=ukU53Q5iUhqJi4emlNOGqeUsN7jqycJaSqzSYpOolDwTGkPurNULUolkvaV9gBx8VY6M
	 aL1+P7EMKDkCp0Qj6v81MrRw9SOABrYMPLYm3+MGzcgQ0VWcVR7BIoFO/K6C6Gbq+BdRX
	 mj/ZGs7C2oKW1vJG5H66icWlhznI0HZqQA80Vn7Qnzr4eL4jrDoL9q08eZRXo4QeQs/lE
	 juMxRZbvaUDaNwow1xTAWTGhtG9ODG+Riq55CLJdBUQLuFfTgwyS87RH4/oX62fVCMUDN
	 KMVs/7cbhETlKUY4rZxm77fOe0TTzFzEekcobgqqvbps7kH5u5SDiSO6fol6QQa/+LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
	b=bSdMlz89DrbcmGTPmkU28wDw9ra55YphA4Xuv9UV6A/0kmVvlhkH9CKWWC65dupOmVb4
	 VZ1RmncYdQzMEmtqcpsW0GXeLAilxLlgAQyD/aQp8P3shMiqZMeWKZ1IZofYJfFzu99zC
	 xedHTlosthd4O/nK+x2sG7MkeSSNaqlKXiboR/gD0WH+RGmWIjqcnhDtmu/2gXlyqG7YR
	 jsxVTTpERUDvZExWvgGDXa8dno2Shf30JmKgYkLJX/DZ1MRkbIPhJ8tp+PGTdu1bpvCdu
	 Rfqua0XmWcK+dEvAvEfBncUUeFIM+Hj1vhDXupqyXCHnUFOAYnwe4ySnK/ueKeLwtNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="E86I/LGy";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35AC160A261D
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 10:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35AC160A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=E86I/LGy
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1083146a91.3
        for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1797418341; x=1798023141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=E86I/LGyK+qVb1KNdPOWajaSYXUaswccw6Trq//H0Ih5SNxZRIxEcAavt8r/nBzA3f
         BXL4Nk0RXxo7WJabzSyrY+T/Glf8EVzhXRc3UwRCM/0Lh1aAw0F2Kl8BSmlLtEr66xvh
         Gm8T8BtcFlQiRmVQN5n+N49chku/gTcEQ341S0D7VQBTypgAt6t6i3FoE/+WrvsTD31y
         b1LWPkZG16asnUj9DaA2hMGfDB7Uh+iWN6yxd6W31p7eR6b6cSbd36TaAmS2ZU2pVBeN
         MIJH1zNtbMTlsS5/zqKMzfke2hS+S3kzzftjs/kk7eSzHd9waWFtQkMx8RsWutTqWFJU
         K6Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797418341; x=1798023141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+djlP7tpLOhSZ7ZHC6QPnB/DxDBn29zo+ZeKsXv80w=;
        b=27ZOkdxwxe5FaDkc6vPq4aXWteZkF7umi9uhvFVFdM0MTOIcHFdN45o8CqR9YaH3v3
         5fQK0IvajxHau+RhJ3ANTE/Z5nCV7Gs9LKu/aQqvN4wEOLv+Mk4ZZ6ROGSwruSzHdXbO
         hvQkXPcb0O/2kOQhLbDhDJLddc8YUi5kYO+NaqOIF2ZiM7S0+TaQumzQOs2dLxHeqZad
         1hq3hc1qAmYmsg6l3ooWn/0zvRR0ypZ+Y1LIlcPOys20zL1G3KuR07i36vPc6eY5ytmT
         gpw5p3K2TNwf+PYaV8O6Qe8et5Ju81azzyKRM0VtLx9seDPNLcaqxSn4Lx7H001EH+jM
         aNOQ==
X-Forwarded-Encrypted: i=1; AL+hErEX+fsXXQKtyIBQY9PTu+y3gTQhQhWAziepKJzcqmHatxlbYGX/Jro/d8hLznT5yj83tGmZXiuFII8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEWjf/0Q1PSp32Eremtpx1eAszkVkM+86RBhm8EYUPAVqAOCVU
	cuGHsN1YZ0K72Yq8os2yZxuOKiZb0aKhNTFuj/1ny2kCQ08Oa2PC3oQLcHWpE9AJaL0=
X-Gm-Gg: AZFdTZe9eR43FLDi7p+ovMRUyEQrZQ8jQe0QHC7teUwDUBUd9YqpixNqfH4V5dRd8cF
	ot71DtqTRsHbTtuz7i0vVNvvNeBlpDAET3AHNXErW1zOL6Hd9cDzPQOmr0Zz7s7szYVtasDJVU3
	V8W9TYpm0fX1ec/jv8IhkQNumc7rhDZ0aeZXhRCG2ftlL5wqgefL8CG4nk/hDssjn6jY4dAqCHK
	oZ2clJ+8rhfs/AtPnXeFpVa0DFwTXjwJW+tTJndZVBAHNHP3ccdAd+vgPIjti7fqMjeRppiy0M9
	BbuIV3QJu584leOLy2z36t+RGS3NyFgPye3QZlol7YisBOyB6E5Y+36utah6jhsj/T4RXIVrAH1
	8IT37iKAW+FK2DDFxgK5UG7JCCki3ozl9MUPIGKD8mukLJYwwDEo/VJEJluzLrdUNv97uiACeA8
	/47N31reUo3PyT5hHCo6wwyKQ/vdJrntK/mK0FTZk/6cNRIBwMwswbvaR15VBC4LwwS8cLeCY/f
	i7x+XxX3DSg5nMU6ESVG9mvS69n55MU0/zzmmGfCW5v1U3QxZ2MSGRsb+KgOIuYBIDkjRZNhBHu
	toVpZNUG8+m97D1bmdpYf2xtY5l9+xz96szSYpUHtRNN3/1aZp+Ne9qia8wQFYu/EcSsfxBAQ8T
	D9HG/8sn+oGjkhr0=
X-Received: by 2002:a17:90b:4c81:b0:3b5:35eb:5e9d with SMTP id 98e67ed59e1d1-3b94c7732admr1533255a91.3.1797418341559;
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78f6sm9568079a91.6.2026.12.16.02.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:52:21 -0800 (PST)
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
Subject: [PATCH 5/5] samples/vfs: show the project ID in test-statx
Date: Wed, 16 Dec 2026 03:47:37 -0700
Message-ID: <20261216105146.1375614-6-adilger@dilger.ca>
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

Request STATX_PROJID and print the project ID when the filesystem
returns it.  Show STATX_ATTR_PROJINHERIT as 'P' in the attributes,
the same letter that lsattr uses for this flag.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 samples/vfs/test-statx.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/samples/vfs/test-statx.c b/samples/vfs/test-statx.c
index 424a6fa157..148ce814cb 100644
--- a/samples/vfs/test-statx.c
+++ b/samples/vfs/test-statx.c
@@ -143,6 +143,8 @@ static void dump_statx(struct statx *stx)
 		printf("Uid: %5d   ", stx->stx_uid);
 	if (stx->stx_mask & STATX_GID)
 		printf("Gid: %5d\n", stx->stx_gid);
+	if (stx->stx_mask & STATX_PROJID)
+		printf("Project: %u\n", stx->stx_projid);
 
 	if (stx->stx_mask & STATX_ATIME)
 		print_time("Access: ", &stx->stx_atime);
@@ -163,7 +165,7 @@ static void dump_statx(struct statx *stx)
 			"????????"	/* 55-48 */
 			"????????"	/* 47-40 */
 			"????????"	/* 39-32 */
-			"????????"	/* 31-24	0x00000000-ff000000 */
+			"??P?????"	/* 31-24	0x00000000-ff000000 */
 			"????????"	/* 23-16	0x00000000-00ff0000 */
 			"???me???"	/* 15- 8	0x00000000-0000ff00 */
 			"?dai?c??"	/*  7- 0	0x00000000-000000ff */
@@ -224,7 +226,7 @@ int main(int argc, char **argv)
 	struct statx stx;
 	int ret, raw = 0, atflag = AT_SYMLINK_NOFOLLOW;
 
-	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME;
+	unsigned int mask = STATX_BASIC_STATS | STATX_BTIME | STATX_PROJID;
 
 	for (argv++; *argv; argv++) {
 		if (strcmp(*argv, "-F") == 0) {
-- 
2.43.0

