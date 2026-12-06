Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565956;
	b=otvTAsacEdQ+w3+ZUt0SKmSiIRTfXiljX+IJ/Ig4yDkoX2gIRj/nPaDL74TFgmeGYJh1
	 8Xc72ddCnjyfqbv9uJ6418QgRvyqmXqrGYMFvKh2tH6alrACohlDiZAM/A7/G3oHsjWUd
	 A8h1UcGXJ1umEDv5oDgm7iSkz8s2tdO1Vf2/RYgFTUGIyeJUJrdg5qKKqZUV/Gs/Sxhwp
	 r9MXmoVKzmLwyUHs2DDvW5VnHfwXtR/XOKdLMy/74KyYSw2otu2AikdrvzdZSreYXZo0Y
	 Rw3XRR5cKSYQoUXGV9p1XqnnI9X3WrK7le2LhBTULjf4AmWCXYt6ctSDRf7cCWqxfzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565956;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=5XqOgJSe/arJngkrcuinUujRB0U4zEEEQSnsJMfQ04E=;
	b=15VcZL5eRCN9mkTvMZh2gXmGulg4MrEYpm166cajODWC+5R481XQWa5VB27K1aWi38NQ
	 mKNAMZHn+Q9I096QnrlEWAxlE2r1p0x4nj9nsAQUXPzguq+hbCHIDQP99yKx/f0WAbJR8
	 R3Z1cQs9JgBIPaZ8sdLvCdq9U/DBOPaIFng/yGIKYxlaVlYkF09BBRNjNu5lqgPmk9mHZ
	 Qh3M5CRyghsTsjP/6Q357c2MAt5D4HeqD8wWgKAe/Wy2G4bUEzE8ctAOLdxDwPs4/x613
	 t21XuGDU/u/1S6U+/FvPGK4EJ8swd/xqkOYNZh3vgXF0szOajeYIplBKzeUGLrJe7vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBBtiF9d;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3DD0606A330
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 14:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3DD0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cBBtiF9d
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so15759625e9.3
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 06:05:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565954; x=1797170754; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5XqOgJSe/arJngkrcuinUujRB0U4zEEEQSnsJMfQ04E=;
        b=cBBtiF9dIL+7hlg5Fa6cgpgkfcsqqUYskUIRzC5taqZ7bg7ME25Cmzg/v3ixD4aflz
         g+GoMe/NLTtKduJvlajGwf02NmX91HHxsyVmUjiqumF/gTZ4j+Q+b2rJIRFWCA4zz8B7
         2WAPMPvrG0uHUTnaukuhCaLmFcV0+K2bLIksLPxextHSq54ZBOHEfK71BXY0HUUbGeqd
         QbYBGrwYWB5aOTXwAPfVbC/oMtfoFtpiFDS08hXmHcu1ehlKiFjIdvV5JL9W1HFRpa7p
         9xDHfEy45WsipBrhUNxI6COVQHE0dKHrWzL/VDlntzzU3TXKjas8rysy8iTdUr1yTdNa
         6Hsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565954; x=1797170754;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5XqOgJSe/arJngkrcuinUujRB0U4zEEEQSnsJMfQ04E=;
        b=c4WaVl0Qno0KF6Tlh7W5ZuL45OsI+2di5swEQ0OuJ4GcoWLzAvyaP4lXKPBCkalhAS
         L/Z2LOHqJ09pGZHrA0I0HRcuuEFW6Ns439mBthPP3STmiwkfKi2d85wCKe45PcHqdFH3
         U/q8LBSnT/smsS5Urb6+JYVXgYn9ub/zMGuppBzYERo6ZLv+YYKAh+RE7TD/kTLnAzKO
         xzbEeA+z0yYkIydm340viB2gyFj+NfIIuMwYbHBV1KXrQot6Hwju8md06IOdRv/FZeTD
         WuszS9qErmJDZFHxWEjnSYNXMGwoG/7GaS7Rrrb3ecWZHBfv0K6BXTkUOEqg9Czjmfo6
         AsRw==
X-Forwarded-Encrypted: i=1; AL+hErG3ZE8qnDnmY+epma0UT2o/rHhRpiNUykCWKH5EzDq1pp7llPjdGg7j1MtUneH6XUgXYV4WMKdB0yE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ctjYFYt2g9/ctHpAeOjVLFMS83LGcGKZOoS1+Fl4MHb0KbW4n
	zHMVuGBFLt6gvs/JRGHsjaIU7mqP2qcZbLPPWBC7u7/M1xmhToSwvO1j
X-Gm-Gg: AZFdTZec+ral2wXTzvSOtDRgYeM6tD2qVxQ1iAS4vP6wFe54xgq/5SdIWcK7xyu5tfi
	PGluR3BnJTaH2SHbbXWtolTJtQ8t57ZC0KrgRVixW4GiWs1EYvyO3DixDBVhzvAtjB5Q9k9tx2I
	uHPL0t6oKC0zBzp69afFz7HW5afn0hGtWbdzVPkfNms76app1b68hzofAw/9+5BbMSKKJg4kgBq
	MmySIpB72KEldz+4SRb51UtQ3k+vVMFsRoU7qFtuvENoE3rfNWD6e5aVknX0HkoViiRsFKBRoOf
	zgzCahSFmacSnfbSAfCbYxkOiZsetIa2NULyG8ze43ShrQ8ib1dw93Wn1fb4xLbpQ/L6IccNxDU
	5R7oNmxApCV+R1TTRHgmaVPcers+MvGQF6Cy1JHPWY2O/yIylhVnBQNb2NIvHACSZNvCADpWkiq
	re3JbSeskc0P8GbBVsBl2yKMHBibjZNq2FMEES7HW0Y6R3DouQbSG/g/dlImX1MTXCPQChVdJBC
	1JLmNBFTiLkMDvvCSLh8KkKWliTbAflfLu/171b3o/8bXRj/GplQMZJiv3xGAMAqoXs3P0C6kUD
	3ILgh6X2vHSYkLXp07sMkZBvtw==
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bbeb8fd385mr148454905e9.30.1796565953817;
        Sun, 06 Dec 2026 06:05:53 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm209874955e9.11.2026.12.06.06.05.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 06:05:53 -0800 (PST)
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
 boundary=b2bec9ad43a38d888e580ad3ae05b6562bbda582f06aa7b7acf94ea6166c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 15:05:51 +0100
Message-Id: <DNDPH87WBLH2.284OXDVVRDM0Y@gmail.com>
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
Subject: Re: [PATCH v5 05/12] fs: add initial implementation of xflags masks
 to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-6-koray.fra@gmail.com>
 <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>
In-Reply-To: <CAOQ4uxhU_7_pRX91biiXQerdctQ9SPRgKdf4cr7_tXfDPYtKoA@mail.gmail.com>

--b2bec9ad43a38d888e580ad3ae05b6562bbda582f06aa7b7acf94ea6166c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sun Dec 6, 2026 at 2:22 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>
> fs: add initial implementation of xflags masks to fileattr API
>
> "initial implementation" is too vague, this patch implements
> the vfs parts of the fileattr mask api so just say so
>
>> Add read-write and read-only masks to the fileattr API to let
>
> to the vfs fileattr API, to avoid ambiguity
>
>> filesystems advertise their support for specific xflags, like
>> statx.stx_attributes_mask, and to let userspace specify only which
>> xflags it wants to change without needing a RMW cycle.
>>
>> The masks have the following semantics:
>> - read-write mask:
>>   * for filesystems: advertise which xflags they support changing
>>   * for userspace:   specify which xflags it wants to modify
>> - read-only mask:
>>   * for filesystems: advertise which xflags they support only reading
>>   * for userspace:   ignored
>>
>> And they should be filled according to the following:
>> - GET:
>>   each filesystem that wants to implement this new API fills the masks
>>   according to its supported read-write and read-only xflags,
>>   then:
>>   * for boolean xflags: it fills fsx_xflags with the current on-disk val=
ue;
>>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and the
>>     xflag value in the struct field;
>> - SET:
>>   userspace fills the rw_mask with the bits of the xflags it wants to
>>   change, then:
>>   * for boolean xflags: it provides the xflag value as a bit in fsx_xfla=
gs;
>>   * for value xflags: it sets the xflag bit to 1 in fsx_xflags and then
>>     provides the value in the struct field; if the xflag bit is set to 0
>>     instead and the value is 0, this informs the kernel to unset/clear
>>     that value (if the value field is non-zero it should get rejected
>>     with -EINVAL).
>>
>> To achieve this, add fsx_xflags_{rw,ro}_mask fields and {has,use}_masks
>> selectors to struct file_kattr, so we can know when a user of this API
>> (userspace or filesystem) supports them.
>>
>> To eventually make both non-masks and masks programs interact correctly
>> with both non-masks and masks filesystems, add:
>> - fileattr_set_{from,to}_masks(): convert between non-masks
>>   read-modify-write API and masks API;
>> - fileattr_set_convert(): handles calling the above helpers as needed,
>>   then calls fileattr_set_preserve() if neither userspace nor filesystem
>>   has masks.
>>
>> Note that this is only the initial internal VFS implementation: it
>
> Drop "initial"
>
>> doesn't include any changes to UAPI yet, nor does it include
>> FS_XFLAG_PROJID, so with only this patch it's not possible to set the
>> project ID using masks.
>
> odd remark - user cannot set anything with masks yet.

Should I remove this paragraph altogether or change it to something like
"Since we have no FS_XFLAG_PROJID yet, return changing it as
unsupported"? (or something else?)

>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           | 197 +++++++++++++++++++++++++++++++++++++--
>>  include/linux/fileattr.h |   6 ++
>>  2 files changed, 197 insertions(+), 6 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index c1a0272f1a83..2cc06b5117f8 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 f=
lags)
>>  }
>>  EXPORT_SYMBOL(fileattr_fill_flags);
>>
>> +static u32 flags_to_xflags(u32 flags)
>> +{
>> +       struct file_kattr tmp =3D {};
>> +
>> +       fileattr_fill_flags(&tmp, flags);
>> +       return tmp.fsx_xflags;
>> +}
>> +
>>  static u32 xflags_to_flags(u32 xflags)
>>  {
>>         struct file_kattr tmp =3D {};
>> @@ -103,7 +111,17 @@ int vfs_fileattr_get(struct dentry *dentry, struct =
file_kattr *fa)
>>         if (error)
>>                 return error;
>>
>> -       return inode->i_op->fileattr_get(dentry, fa);
>> +       error =3D inode->i_op->fileattr_get(dentry, fa);
>> +       if (error)
>> +               return error;
>> +
>> +       if (fa->has_masks) {
>> +               fa->fsx_xflags_rw_mask &=3D FSX_FSXATTR_MASK;
>> +               fa->fsx_xflags_ro_mask &=3D FSX_FSXATTR_MASK;
>> +       }
>> +       fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
>> +
>> +       return 0;
>>  }
>>  EXPORT_SYMBOL(vfs_fileattr_get);
>>
>> @@ -189,16 +207,165 @@ static void fileattr_set_preserve(struct file_kat=
tr *fa,
>>         if (fa->flags_valid) {
>>                 /* FS_IOC_SETFLAGS */
>>                 fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
>> +               fa->fsx_xflags &=3D FSX_FSXATTR_MASK;
>>                 fa->fsx_extsize =3D old_ma->fsx_extsize;
>>                 fa->fsx_nextents =3D old_ma->fsx_nextents;
>>                 fa->fsx_projid =3D old_ma->fsx_projid;
>>                 fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>>         } else {
>> -               /* FS_IOC_FSSETXATTR or file_setattr */
>> +               /* FS_IOC_FSSETXATTR or file_setattr without masks */
>>                 fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>>         }
>>  }
>>
>> +/*
>> + * Convert FSSETXATTR input format without masks, coming from userspace=
, to
>> + * input format with masks, for filesystems that already support masks.
>> + */
>> +static int fileattr_set_to_masks(struct file_kattr *fa,
>> +                                const struct file_kattr *old_ma)
>> +{
>> +       u32 changed =3D 0;
>> +       u32 new_rw_mask =3D 0;
>> +       u32 new_xflags =3D 0;
>> +
>> +       if (fa->flags_valid) {
>> +               /*
>> +                * Assume that if the filesystem supports masks it suppo=
rts its
>> +                * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_=
rw_mask.
>> +                */
>> +               changed =3D fa->flags ^ old_ma->flags;
>> +               if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mas=
k))
>> +                       return -EOPNOTSUPP;
>> +
>> +               changed =3D flags_to_xflags(changed);
>> +       } else { /* if (fa->fsx_valid) */
>> +               changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
>> +               changed &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
>> +       }
>> +
>> +       new_xflags =3D fa->fsx_xflags;
>> +
>> +       new_rw_mask =3D changed;
>> +
>> +       if (fa->fsx_valid) {
>> +               if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
>> +                       new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
>> +
>> +               if (fa->fsx_projid !=3D old_ma->fsx_projid)
>> +                       return -EOPNOTSUPP;
>> +
>> +               if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
>> +                   fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
>> +                       new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
>> +       }
>> +
>> +       /* Make sure we're only setting the wanted bits. */
>> +       new_xflags &=3D new_rw_mask;
>> +
>> +       /* Mask aware filesystems shouldn't use fa->flags, but just to b=
e sure. */
>> +       fa->flags =3D xflags_to_flags(new_xflags);
>> +
>> +       fa->fsx_xflags =3D new_xflags;
>> +       fa->fsx_xflags_rw_mask =3D new_rw_mask;
>> +       fa->has_masks =3D true;
>> +       fa->use_masks =3D true;
>> +
>> +       fa->fsx_valid =3D true;
>> +       fa->flags_valid =3D false;
>> +
>> +       return 0;
>> +}
>> +
>> +/*
>> + * Convert input format with masks, coming from userspace, to FSSETXATT=
R input
>> + * format without masks, for filesystems that don't support masks yet.
>> + */
>> +static int fileattr_set_from_masks(struct file_kattr *fa,
>> +                                  const struct file_kattr *old_ma)
>> +{
>> +       u32 rw_user_mask =3D fa->fsx_xflags_rw_mask;
>> +       u32 new_xflags =3D fa->fsx_xflags;
>> +       u32 new_flags =3D 0;
>> +
>> +       if (rw_user_mask & ~(FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK))
>> +               return -EOPNOTSUPP;
>
> FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK is open coded 3 times in this patch.
> Please define FSX_FSXATTR_SET_MASK here and add FS_XFLAG_PROJID to it
> in the PROJID patch.

Fair, yeah.

>> +
>> +       /* Do RMW. */
>> +       new_xflags |=3D old_ma->fsx_xflags & ~rw_user_mask;
>> +
>> +       /* RMW filesystems only expect writable fsxattr xflags. */
>> +       new_xflags &=3D FSX_FSXATTR_MASK & ~FSX_RDONLY_MASK;
>> +
>> +       new_flags =3D xflags_to_flags(new_xflags);
>> +       new_flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> +
>> +       /* User didn't turn on any flag for extsize. */
>> +       if (!(fa->fsx_xflags & FSX_EXTSIZE_MASK)) {
>> +               if ((rw_user_mask & FSX_EXTSIZE_MASK) &&
>> +                   !(new_xflags & FSX_EXTSIZE_MASK)) {
>> +                       /*
>> +                        * If the user wants to clear one of them and ne=
ither
>> +                        * is set after the RMW above, clear fsx_extsize=
.
>> +                        */
>> +                       fa->fsx_extsize =3D 0;
>> +               } else {
>> +                       /*
>> +                        * If the user doesn't want to clear either of t=
hem OR
>> +                        * the other flag is still set after RMW, preser=
ve the
>> +                        * old value.
>> +                        */
>> +                       fa->fsx_extsize =3D old_ma->fsx_extsize;
>> +               }
>> +       }
>> +
>> +       fa->fsx_projid =3D old_ma->fsx_projid;
>> +
>> +       if (!(rw_user_mask & FS_XFLAG_COWEXTSIZE))
>> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> +       else if (!(new_xflags & FS_XFLAG_COWEXTSIZE))
>> +               fa->fsx_cowextsize =3D 0;
>> +
>> +       fa->flags =3D new_flags;
>> +       fa->fsx_xflags =3D new_xflags;
>> +       fa->fsx_xflags_rw_mask =3D 0;
>> +       fa->has_masks =3D false;
>> +       fa->use_masks =3D false;
>> +
>> +       fa->fsx_valid =3D true;
>> +       fa->flags_valid =3D false;
>> +
>> +       return 0;
>> +}
>> +
>> +/*
>> + * Handle converting between FSSETXATTR and masks formats based on user=
space and
>> + * filesystem support.
>> + * Preserve unchanged bits from old_ma.
>> + */
>> +static int fileattr_set_convert(struct file_kattr *fa,
>> +                               const struct file_kattr *old_ma)
>> +{
>> +       bool fs_has_masks =3D old_ma->has_masks;
>> +
>> +       if (fa->has_masks) {
>> +               if (!fs_has_masks)
>> +                       return fileattr_set_from_masks(fa, old_ma);
>> +
>> +               /* Both have masks, pass the request through. */
>> +               return 0;
>> +       }
>> +
>> +       if (fs_has_masks)
>> +               return fileattr_set_to_masks(fa, old_ma);
>> +
>
> Suggest symmetric and nicer on the eyes:
>
>        /* Pass a masked request as is to a filesystem that supports masks=
 */
>        if (fa->has_masks && fs_has_masks)
>                return 0;
>
>        if (fa->has_masks)
>               return fileattr_set_from_masks(fa, old_ma);
>
>        if (fs_has_masks)
>               return fileattr_set_to_masks(fa, old_ma);
>
>> +       fa->fsx_xflags_rw_mask =3D 0;
>> +
>> +       /* Initialize missing bits from old_ma. */
>> +       fileattr_set_preserve(fa, old_ma);
>> +       return 0;
>> +}
>> +

Oh yeah that looks cleaner, thanks.

> Otherwise the patch looks very nice and clean
> and is the correct logic step for review.

Thanks,
koraynilay

> Thanks,
> Amir.



--b2bec9ad43a38d888e580ad3ae05b6562bbda582f06aa7b7acf94ea6166c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxVrvwAKCRDmj22qf5IG
XGR5AQCbqWQSJaYqZWgOebGj3Tzzy0jjDZk0+pKkg5hy44Hi4AEAjI8pNvFnZstD
F+Vh9FkS9haP50+tOSQkQ3/qid23Fwc=
=8c/h
-----END PGP SIGNATURE-----

--b2bec9ad43a38d888e580ad3ae05b6562bbda582f06aa7b7acf94ea6166c--
