Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796160208;
	b=UhLCemNHQzoWP1qgadqqW8q5T5rB+3/Y6tELApuBbtiHtMqiDAEBZcNQFxrLsgjJWNiK
	 NBRE7+rs3M1XLhkoxWuHlaBPdJ+aCwCz6lv03Q4xNZaF5ccOiAddyg/PfaQwozSx1Tkwb
	 ya88Bb5xf7jfRjPgobgId/H8jAUcE9MplDOAt3VY59dMEVS1xg6/ysG/fMACUWvc01SQH
	 opkt2FiZDWkbeBhOno5VCBDueTAxSMHEE0Gbf6b3o6QtePoEY72N3tgDGjs0NhsISa/tO
	 3zCXq8VGrAP9bwBDYf1ew3WhXPVE7veGTgjFuNi71dJYpv5GVRpwhiR4Yovr6cIYgjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
	b=iUiEQUK6QPaO2JkNArKJmMVxY2d/6/Tkw0RXxBpOGt61qMuOHeLOrmwUJRwdmTBmHUrN
	 oCJtv4jKzvK+chQE3/przi4ar2NYx2iaj9YU794DJ1detF7NuABaBLNNY5iPMRLgNOMsd
	 BpHkdPb9uj79h6TiQLR26p9vIIBScBN6Ums8Wms3Q2U9A+6AOuHXG04mDiRFc5pBOLLLQ
	 08wKNEO4d4IA92BTvbD2Q3+/Ox4j5UVN/zft73Kuho87NultXg+bLA5/eZBBlEQZ8FUKv
	 idQlB99rUAJ008wie25CUwwtNmKqqwPbDcyh48RSEtxo8oNd/mJ3G3qPuN8r+FeqEkg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Qnc9NGY/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 144F5606A322
	for <linux-api@vger.kernel.org>; Tue,  1 Dec 2026 21:23:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 144F5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qnc9NGY/
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1882833166b.3
        for <linux-api@vger.kernel.org>; Tue, 01 Dec 2026 13:23:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796160206; cv=none;
        d=google.com; s=arc-20260327;
        b=qT0zXni2JOInxPQk7Q99XH5yYNK6PFMp8Y87PVqTCbImRdqhtCsDnf/0d7eVlCfJ5X
         IgBgv6c2nbAet8D2mXPBNJx/XdhiH/WBwOUFMN7ZtUBP1qu71F1PWNsfMskDvwTQYXnL
         nEFAsIY3bgIbdwdiu81FIklrkO7uAnw/VI/5StufXc6XPM9hSjCRTs2viwpYRXSzzFRN
         +yUGKGdFpK24Fq9rn1D1ggL1ygC4JzcVCH4Q22UtozFkv7mmTbcNHA90Q3fKzc4NK1kk
         TCJOWToXnR4PAj6olAFBYxk8JHol2MtsOQUZ9/H8eVIJuxOospLM2OuS9MT31z7rQ1wk
         TCZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        fh=7LopV3OM6bzXmm53f7MSX+cxfNhLiIoc5bMSGZO0ZA8=;
        b=qwr2sSS9+ELyWg3zGeVKBOx1iECLiYntxKyczJL8f4B23IiZV+N1NDEdN+K/seOBQQ
         QlKzqDr5QrMdbOiy8IKXkMz4BGA382KINrH7kUBrAmDGGceTRmY0i0BGUE26qkJxm+sY
         FhFcFAhr233lAV6eyT5rn+SBil29JBeduqYPYHaeirTu70XUFbUhPtOsCMS136yWOi8l
         f5/Bm2aUoBaYHaU3Ier4mbLWqeY7ADjkimUnryTVLsYanesMWCGf6akC9dOOuimzfYS3
         obk6jDeyOyD4wg8zaHrvhm7L/WQ5IhfE4aEqFAATXnn5zJ/oKSU3grRrdX4dFYXMOUEX
         w6Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160206; x=1796765006; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=Qnc9NGY/4KsX7JaIoGVWwfGhtPtI6D+A7ZWhCx3JI9CG7XP0srl+WfL5tXrxrYlKH+
         G2CmwxvNNlJK+Wox1Y6G6NzEFCpbX+QTZd4zc/oFFRUUa2GJNxz0EhzVvKEeWm4++8/y
         l2Bx42zlqR6+muy79GWXL8j6kc/c3mgWGqIvBIy8VZ7Tjnd7z2LJcFvSrgNGNaEHk+1/
         sqXIL+I5vdOge9jyqCl3teu7IBh1R4Y+3Fa+Ob0Xpjc6b9uVZ3h5Hys9Xf5PBV1+kifJ
         Tuwjoex2sAAc8BCAllbiGVB2uJahx57qaLX27MwfQRL5fDGgFQ5wAgCw/bt+abd3VhtU
         Na6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160206; x=1796765006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+uJ+PNG+Tf+6/FzgerlnYw/n1RiKfW17DqSKVO76B8k=;
        b=hepxhPMONxcJbTHpnF4d92M6nSsmFF8dIZ6+y2ke9kAssemEVaoowNCeJISut9dZJK
         r9O1/i65doEsHTYa73WAAeeIfihRU8R/wwxDItQRZUQ8mcOIIiGTND68b5DJXAbAYVsc
         iE1QthcHvVBBaGq6l18ED3Bbl5FGPpbpya8swAIBZzPghTniwk+fOmkRQ+VjKrV+4VW5
         P1OQ55Ssw97a8lF0GD5OC0ee7JVIGoA4TUIUlNNQ1f8hjm5C9vp8a66OWOTLmSnCev+a
         dWoqZCp81z1RkYi/r3o26y4ply/aaH7gdfwV9XrEWuSr85yogTe1yViJsgujDhBgoYfi
         Pezg==
X-Forwarded-Encrypted: i=1; AL+hErENdW9SEoBhjEs1mODgN2+rrfvtJ6v4dypJvF57BwetgUCOuq2iybj/ZDP2A5RLOcLwVuFT0Xr1DB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/KmMlxg1BS3T2Lhxu8SPA0kb6rJ1my7BgGDm1vPPQrKaSu6WC0
	1hevi7gpfCa5tNMaYf4n0wt11eGsrMgm4Fxtew8CMAo37X+33zL9fk2k4qd7k5qki89CtDvyVDk
	WL2VRPiPgO77IctWhgilbhhlWJjFo65c=
X-Gm-Gg: AZFdTZdYKVSQxD2VYeSDYwKnmCOmj2azhY4K4TauE43WDqYPuEnpBbRLYjTCQEyB5SQ
	e7y2NyQIhgZahLQG6i8ByVG6ZOTDJApLgLjt64KxNzN94/3TaMq2Q/qYFBZG2Ej84zQ57W95poB
	6cDXXOcUJq4d6afEd62l1JTczJo3vnX4WuDEeey/0SE2JVSyCH3S27U0iI9dGWsm2KdYIRQrsB9
	bXuSzj8LghuE9vNiG9gbUdozzTuSCnkckxFhcI0IllsCmQTyGWsHDsPrETsz1UH3Y+d68qiT+bC
	B9W/L+gf+xR8V8PLYSUUUEdMrl/ue3WUiAMzDgHHp2r10Gczsgjn8YfWgE+rfItq3GmT//hX/r9
	uzH603nIvhRQVis3HtYgaNvkAts4rznKsNH7ACGpl8Ba7uWAJD1nqFw1PWjACpi/MU291OHiW67
	cJ+xcIXSRfZTHNKCk=
X-Received: by 2002:a17:906:9f91:b0:c51:d157:a7f7 with SMTP id
 a640c23a62f3a-c51d157a8bdmr1357398466b.35.1796160206295; Tue, 01 Dec 2026
 13:23:26 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOQ4uxg-WYz6zu8LZbVrgBfS7rJx0hMeX9tZkLQ=WnYznjfOkA@mail.gmail.com>
 <20261201204328.30892-1-lauri.gates@gmail.com>
In-Reply-To: <20261201204328.30892-1-lauri.gates@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Tue, 1 Dec 2026 22:23:13 +0100
X-Gm-Features: Aa3M54p-3eWUgJIymu7fsVbYxHWkXNqNLUtOSx2i1LF3T57U_nNCQmSnvI8-Ub4
Message-ID: <CAOQ4uxhoUrfo+3pXk5c5aAEuCLC3HQ-Ca73FQa9r1Nir5YtNyg@mail.gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
To: Lauri Gates <lauri.gates@gmail.com>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, linux-btrfs@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, ntfs@lists.linux.dev, 
	linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 9:43=E2=80=AFPM Lauri Gates <lauri.gates@gmail.com> =
wrote:
>
> On Mon, Nov 30, 2026 at 10:04 PM Amir Goldstein wrote:
> > However, a filesystem can only report a new flag after it has opted
> > into masks, so if a new flag requires converting many filesystems,
> > it may not be realistic to maintain the freeze rule.
>
> For writable flags the freeze rule may hold if a filesystem can set
> has_masks without first giving every FS_*_FL flag an xflag. The
> FS_IOC_SETFLAGS fallback from my first mail does that. With it, an
> FS_IOC_SETFLAGS call that changes a flag with no xflag
> (DIRSYNC, NOTAIL, ...) reaches the filesystem as the full
> read-modify-write request it got before masks. Every other set call
> becomes a masked request, as in v3. With the fallback, ocfs2 sets
> has_masks with only its five xflags, and all six of its other
> FS_IOC_SETFLAGS flags still set and clear.
>
> A new writable flag then needs only the masked ->fileattr_set() of each
> filesystem that adds it. That filesystem sees which flags the caller
> named, so it can tell a change from a bit the VFS carried over, which a
> get_only_masks filesystem, fed read-modify-write requests, cannot.
>
> My last mail said get_only_masks lets the may-share series drop the
> fallback. For read-only flags it does; for writable ones the fallback
> still seems needed. Could v4 take the fallback alongside get_only_masks?
> On top of your diff its condition becomes
> "fs_has_masks && !(...)" in fileattr_set_convert().
>
> With both applied and ocfs2 setting has_masks, not get_only_masks, all
> my checks pass, including the six ocfs2 FS_IOC_SETFLAGS flags; without
> the fallback those six fail with EOPNOTSUPP. Tree: v7.4-rc1, v3 1-3,
> your diff (zero rw_mask returning -EINVAL as in your tree), the
> mask_to_rmw line from my last mail, the fallback and the rest of the
> may-share series; x86_64 under QEMU.
>

Not happy to do that now.
This complicates the API contract and works against the end goal
of converting modern filesystems to use only one API flavor.
If we do that I think filesystems will need to declare which flavors
they support (has_masks, has_flags).

We can reconsider that later if the need arises to add a rw xflag
for a filesystem (BTIME?) which has many _FL flags and we decide
it is not worth it to convert them all to xflags.

For now, if the needs of MAYSHARE flag are met I say leave it be.

Thanks,
Amir.
