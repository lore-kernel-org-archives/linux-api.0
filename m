Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334837;
	b=UUZNXZ9450uk4IeRxAsyErU9rW6iRcu8g5jDr7aZTplEddxa1k1NX62wZ1Fg3kzE6OVK
	 B/8Bd6J031dcNEsqqP4L+Tad28+dlc7XjFA+vNFaNj2CzR3eG4uFEynKjGoyTh+CrVimD
	 sj3ZJdv3WbA2umWCP/3fUw4qbDXa5rtgx7+M3Iv8XNj2hGWU27ABuyRxyou3AYV6G45pu
	 bvC4Gtmt9Ujal+giEAsgrTpZzLotxTHuCcDcdkuZKFLiDqGxwWHAJa92JkhgYTvkeVxy9
	 nZrkHr/PJ4dm/Jh6CAGVHVF3p5zBw32WFGcP0uWK/Gngtiko2/lzQkLOh7de6XlL11w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=op5cUWqsUldsmax2Zv6OT6uSFDWafSeK9hUoCEaq3jM=;
	b=39Iwfe2mbptpdhxCDQ2c8FBRNUEQKJ+IolRgBgBmTst6p8eSnAJtFxvqVPPW/7J793jN
	 c+a4KZFzN1LY2TvuEby9RBYCBYpcA368gnQSc8/5dCSLkiSfYbXC8weFZh2FEjSFb/yVG
	 gVj3Y1fazSrQ3FyeoxFNBGVJoYmrttPv3AwONGg6As9D19/MV5pJml9m+jb13x5i+uEBn
	 wEAFR7CN8L9hcv1cSh+FZgMPBKDSrOAE5kzN5VGU+FaVGfaAospLNz8NNWEG4IHLd1+sV
	 rW7l8KkMWHIrHx8qndMDCNlkUMa7CUrn1lYudyXzYx411iM2nBseUZSdsW9qC09QfwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ov1M1KN;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35D3606A336
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 21:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35D3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Ov1M1KN
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so175215f8f.1
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 13:53:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796334835; x=1796939635; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=op5cUWqsUldsmax2Zv6OT6uSFDWafSeK9hUoCEaq3jM=;
        b=0Ov1M1KNi0LA+PUKKfGVK0WF41ZZQviK26mdFXrstl5vYo1Ka8AcJi8zLtaG3ROawO
         o7viMgzgxA1jdPs8XIfaHinfBTxemSr8ZpjFC5KYNH47aDBBBbtFXlbDQfzCnIfQBu9D
         sqoDjhRnzkhAca5g0bytZ0Tn3/J9p6zKJjB3C/eOoYKSLprcfaPXzChPH9pw4gl8lWfQ
         UTDf18qMQ4X2fZ/KrnXS8ZYeRN5+pr7MOjDQ1ntrKrexMK1hvoln/spepSuxgPzCtxh2
         AUDQFtnP5Dnwh+Kfo4v1KsaU7lX+UWsu05TP4pC23FgOIFyoLzBd4E/lGVhS2cnfMBmd
         DyAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334835; x=1796939635;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=op5cUWqsUldsmax2Zv6OT6uSFDWafSeK9hUoCEaq3jM=;
        b=lgUpNle/9BMmxzsq0h754tt4JFkEiIvUSo+wVyRHNMgsHWHL+4lwUWNDgR4G3VzdTH
         zzsi320Uh+QCp4pHU8rUO6d+k5w9OGmy9CqSCRcZhjAcmJ3xjK2DTPPRqn0zHleA4UaL
         jCwpcDn/KX+jJe7EKsBu1gpTBDPbAppISfVL4p1SHY3qxWtTlRMdOgx7A0vcX1iFJTTR
         10MCsZENzcwpZriKY1Lv31KFSlNNu2FIqzro7xGl3rVuzCRufwPbm8WDF18deLLBAKkG
         M9hXIEdy4A6TCZVzZTWbTqeMgDxUKdTRsvFzaI5JMwD+Flisds2yII0PnUTcpY/JLiCP
         abow==
X-Forwarded-Encrypted: i=1; AL+hErEXMOBjXINe5gf7ASlmeW4/005Dfp7zam71CibYzRgUGBLS1sdrTPAxFaT0EnlgBPdABHCf2yjXWBw=@vger.kernel.org
X-Gm-Message-State: APuU4Z91Wk0GnPuArghnZmInYgHpUp1R3rn+IWnBBE51u7kq3cOlS0Ok
	RuJ/WcNx8kHka9phiNZF+35KqjDD6lGFpmPMqMzIsEnyHHtpfNkFNl/5
X-Gm-Gg: AZFdTZce9IRNOWmuEji72qoIvhn1YP0qU/K7z4x7xsUTW6/l96UAcAl0CAxg6x7tB2j
	2lt6xhFeRMwAqNmc5w1FQXDucQTv3YD0E0RJr2ekXWdKL+F+nu7gspi3DvoGElByrHEP7ZSuNYM
	MqPNn1gj7UtZy2/l9seWwO5T9TQIqNf1fvBun5GriSIodWocpUI8g4wKGIvTXJd1mZ0fyhT0ppo
	3rU3Eo+m1/SXD2i4hSfIZs+19gk+yjCCju74UIJqn3yyZQsYJYSyRwR8/m2BqaKH7SyIdAi8LuB
	cKT7RFU5RMB0zT5rvi9dGnwA2WZuJQ6W0X3vc3kMbhm5kntJShMtleX3jUxaR0T4L4tHszGriuY
	w1vhHrnAKp8T64WDOhbm6gGhWEUyP+Q/fXPkSDsau+7+LZ3phKvR9iYrYRuxikJKs+c6qPRGCMD
	Ju7MgQMWMbufxcAGvt1pbk+5FiilscbYZRbr5wlHqB9rtSZsqVGESelTiZKzPVkBnwRh7NbIXea
	5esGV2TPrvlVhikslTZFfIFXZ/0SrVGZKT3jSq+YFDWVlotxEWk+RDa8gtlq2geEAhJQ0U/ZyTR
	dpHVZyQG6AkMkSGJx5MHxE2GuQ==
X-Received: by 2002:a05:6000:29c8:b0:4a7:518f:bebc with SMTP id ffacd0b85a97d-4d1e909b455mr200605f8f.25.1796334835079;
        Thu, 03 Dec 2026 13:53:55 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm1501508f8f.19.2026.12.03.13.53.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 13:53:54 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=1e93f55c0f952f382b76b9b2e0ade2dd28fba6a78fc7b2f2c57668f8b53f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Thu, 03 Dec 2026 22:53:50 +0100
Message-Id: <DNBFJWNK4Z1W.1VKSECCWXD9YI@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in
 file_getattr()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-5-koray.fra@gmail.com>
 <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
In-Reply-To: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>

--1e93f55c0f952f382b76b9b2e0ade2dd28fba6a78fc7b2f2c57668f8b53f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Thu Dec 3, 2026 at 4:59 PM CET, Amir Goldstein wrote:
> On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
>> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
>> advertise them too, in preparation for upgrading fs/ntfs to the masks
>> API ([1] and newer versions).
>>
>> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
>> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
>> following the FS_XFLAG_CASEFOLD example.
>>
>> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
>> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
>> FSX_COMMON, following the FS_XFLAG_VERITY example.
>>
>> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.co=
m/ [1]
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           |  8 ++++++++
>>  include/linux/fileattr.h | 18 +++++++++++++-----
>>  include/uapi/linux/fs.h  |  2 ++
>>  3 files changed, 23 insertions(+), 5 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index 3b3e84226f71..5e8979e2bb44 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 =
xflags)
>>                 fa->flags |=3D FS_VERITY_FL;
>>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>>                 fa->flags |=3D FS_CASEFOLD_FL;
>> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
>> +               fa->flags |=3D FS_COMPR_FL;
>> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
>> +               fa->flags |=3D FS_ENCRYPT_FL;
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_xflags);
>>
>> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 f=
lags)
>>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>>         if (fa->flags & FS_CASEFOLD_FL)
>>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
>> +       if (fa->flags & FS_COMPR_FL)
>> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
>> +       if (fa->flags & FS_ENCRYPT_FL)
>> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_flags);
>>
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 4db19556981a..898511c04f3f 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -8,21 +8,29 @@
>>  #define FILE_ATTR_SIZE_VER1 40
>>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>>
>> -/* Flags shared betwen flags/xflags */
>> +/*
>> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via eithe=
r UAPI
>> + * flavor. They must NOT include flags that are read-write via one API =
flavor
>> + * and read-only in another (e.g. CASEFOLD, COMPR).
>> + */
>
> This comment ...
>
>>  #define FS_COMMON_FL \
>>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
>> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
>> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>>
>>  #define FSX_COMMON \
>>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
>> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
>> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>>
>> -/* Read-only inode flags */
>> +/*
>> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
>> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
>> + */
>
> ... and this one are very nice explanatory comments
>
> THIS patch does not change their meaning it only follows it
> for adding the respective flags.

Yes, that makes sense.

> Would you consider adding those comments in patch 2 which
> changes the macro names and adds an explanatory comment to
> FS_XFLAGS_MASK?

Changed:
https://github.com/koraynilay/linux/commit/a39a0f05594c501324a2b5c1bfae4037=
ec56f479 (2/7)
https://github.com/koraynilay/linux/commit/f11560e0e73663d0b8c01a188ae6242f=
48a8711b (4/7)

> In either case, feel free to add
>
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
koraynilay

> Thanks,
> Amir.



--1e93f55c0f952f382b76b9b2e0ade2dd28fba6a78fc7b2f2c57668f8b53f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxHk7gAKCRDmj22qf5IG
XFzuAQC2j0R8ruXID3IUxzsqdoXje1LdPoBNr/QTDen8XKsRCQEAjXUOfSRdlPn4
tzBdoY9bzl61rFpg/qk2c9q0SNhFWQA=
=dQ5T
-----END PGP SIGNATURE-----

--1e93f55c0f952f382b76b9b2e0ade2dd28fba6a78fc7b2f2c57668f8b53f--
