Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067884;
	b=vm/tM9rI4wJahO8xp2z2CYih81QTkTWHeJ496c4M7djk1pW2f6H0WjvlwjGXltO27WMj
	 3eUuso6L8CQvdsZIOM9OsxG3+SU8llURW5lET5VfwJNRf1xKYn6KVcpuumWc+VHVSHq68
	 jHdY6fQ7w+fYQmGjOhX0ZGn4ZzsIG3UM6PHN6zYyNY8P+tBT46eayDlCVHc1oGAdHlCi5
	 btPRH+ssUcYYtYgPNlZC1neJLTddflOmTRjAlLrJHErprEZBol0hPasw6IPSwT+A1Crxq
	 E1j1EOL1QhsNCDL+Z10qrea4FfwB9zlgPO7D2ZgJWKTnozICgOWRU3iB0r1SvkzWQoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
	b=JlQoZqScYQ+SlzX0MJbHxHWFVz63pLo9lZFiTWESj87lrX0qNgxOBFDrYb4YqgZ0Iwxm
	 h72uCbfMhgZ/Xz+vvlo/UC1u2icEvDUs/zB1W5aFbkrus3QGPcJn1YvV34jL9eH9Ra3n6
	 zpwRxA15Bp4TlYJKU/3EQkZ04+9p5aqhIZF/Ai/jU/F4EJkiCrL7AOpyAW6d16Wq/l2rj
	 6rw8JxuCWESMYzoPk0tRBPacog8Web3Cdnv/tfz19nymnWQN29xgNnzmPp0rcgGYCiT6X
	 d/u6+dV+YR/8x4kFtTEvMO3bsYEEVn9mshl6xHE8Ef8lR10zQAIrkMoRaGTyUWyV4lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/ex7EjK";
	arc=none smtp.remote-ip=209.85.208.173
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com [209.85.208.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5039606A335
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 19:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5039606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/ex7EjK
Received: by mail-lj1-f173.google.com with SMTP id 38308e7fff4ca-3ace304021eso107060731fa.2
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 11:44:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796067882; x=1796672682; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=u/ex7EjKM7C1tp695lQ0hQqEx717PbIy4FwKfZp2plMIWCC1x/+klMCtUlSWFC9kuO
         EiBGUTbHrUmAilPLFX54YvvqbAWtxsFBJEPdRNOW8ZZZKHH/q8HpbO6gyqoq5wzbAuUm
         6El3/AmazS5PDFg1n176/BUwRLk2AqN2rLXzOI61gbVOf8YpjPIyVABPQLs9OsDl68m/
         4UaioNJSJ4luxtKzx2e5mw2FrxTttImI72cBx715BXIgt4AOonYOWYa532kvEkMNpEXj
         7yqzsyMfk/9XUZecxzF3tjO8de+M65k62LL0L2VNj+PbWBaqxOspiz41wwTW0pnot1vS
         g98g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796067882; x=1796672682;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hoUN+hRKKXpkIo4fh2Z5QGa+KntrRVSBHtTCVAa5YjM=;
        b=d2GIRd4WIXwigg7pBLvd54KOao1Y8ve0O3iDbcTP9nVHxHivau6R10OrDXMrGPf+nk
         b69d1YLGmVZP7CJex+2N0tQ2jd41V5qZFzrLEgqMm61ZkdF9R9unkAk6N59U7sJjd19u
         MsSukW3xC4pCOM8sMwGrdrvKvGqteRGsc36cD+Q77myTig+wjQbWQwlL++wzSbP2K4oN
         57N4FSZXzuIEaAyOkGvZ9xDGUwThPBwyL7TBG8DbnKRgFYbE2zRsQBcw/h8FLi6kNcIX
         ErhhyAjPCpMGlT1e8mdtY4aGPMe2+fTzFVoSjhgGEXn3jEaX0WS1O60rAOZarsoGKUEH
         T7cQ==
X-Forwarded-Encrypted: i=1; AL+hErHr6zN171HdB9zfKudilvUlIhvVjlNqF2qPYexikeiGJH147gRJseRsWHpFccCFBqGE8B9aFkQfgsU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HWT+sTJHG262D266aHyV57gw8aN2L4EJWJ/4oEqhfUkSNwWX7
	JorTI8/qRMhalfjO1Vagen3HzrCzsqxua2nwNzxmY54ElMLcdBC+Hk1Q
X-Gm-Gg: AZFdTZeAi/tEpWuv8/P5icFX0p0TVsQikvp/nbAhY2cyTpvkTA6Z54I+8hkvyIVUaap
	5HIElLTrn3z1SdWJlwa2rBdNYX8z2oFFL5cONRtkAAs4J7HdM0lT1NCRHANM0PWAl1rKUh2nc8P
	F3XchRf/NgrsHt+/o6ENR6cOSANyel8C4RN0UibJ14o/Bs33QxdbLmX5Mowag+vQpll5bQ3bUmd
	NW26DLBvR3ZA7fO2Ca07M43eR8MXWTnCmjAVWv0pCzDRcLY8yNoalm3FkEfbnzoKrKV7oVDGHhX
	Nm7ISC1pqgldn0tH8LOR7nFSq8ZkFKevRAJVLvm8jGV4IEyZ2KjOd6FBQqjDhBWPeo8/VKATktR
	sDYSBTt3sCEAeQj02Nc/d+4w5E3Lt1bw6qUE3T9djaP9oofiQJH37ExrRFaJB3w4DDmEZfUIufw
	LDAJSHUDEIFrlxOYuPBpYm53kj4P5Wg27SSAtd6zDspeEALYLeJ0D2vo5tKsR2Zj+1Zg8ghcXpC
	BwEEtaL2/R7T/4ZffEaw21SaW7B7DBtGk1sXi9wx43iyHMdSGLA8bmbdxnqocjxSgCHTHUM+Gz6
	e+sDoXPzKEObfVvZhB/MlauCXT8WDJVa54NVwxWYgvyZlz1zkKib9sqNGrG4gKRN+7dwAk4QyXs
	cYLYKLlIxGmhWe/kvWXYF7OH1q6j8erwauCyU2+6pjm1tSLYK765sfAgQTBU=
X-Received: by 2002:a2e:a805:0:b0:3aa:f8c7:d10f with SMTP id 38308e7fff4ca-3ae7f8d52a9mr93907481fa.3.1796067881691;
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
Received: from Lauri-G-Pro-14-M4.intra.lakuz.com (n2vuxegc87delgtevwp-1.v6.elisa-laajakaista.fi. [2001:99a:2ab:bb00:9c18:5f1f:cf38:e609])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3afa4fd8fe9sm40821241fa.2.2026.11.30.11.44.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 11:44:41 -0800 (PST)
From: Lauri Gates <lauri.gates@gmail.com>
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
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
	linux-unionfs@vger.kernel.org
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
Date: Mon, 30 Nov 2026 21:44:35 +0200
Message-ID: <20261130194435.61572-1-lauri.gates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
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

On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
> Hi, can you try with this diff and setting both get_only_masks and
> has_masks to true in ocfs2's code?

Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
flags again, so the may-share series can drop its VFS patch.

One case broke: on a reflinked ocfs2 file, file_setattr() with
AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
old_ma->fsx_xflags, which then include the read-only may-share bit. That
bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
where fileattr_has_fsx() rejects the request.

Could you fold something like this into v4?

--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
 	/* RMW filesystems expect to not have any globally read-only flag. */
 	new_xflags &= ~FS_XFLAG_RDONLY_MASK;
+	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
+	new_xflags &= FS_XFLAGS_MASK | FS_XFLAG_PROJID;
 
 	new_flags = xflags_to_flags(new_xflags);

PROJID stays because the code below reads it before stripping it.

With that line added, all my checks pass on xfs, ocfs2, overlayfs
metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
rw_mask returning -EINVAL as in your tree), the may-share series
without its VFS patch; x86_64 under QEMU.

Thanks,
Lauri
