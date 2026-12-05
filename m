Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513976;
	b=xw1H5qqIXOW4ICWbxKgLtVaMSsUDF5s5hA3PkuTNZ36Z+3ZHy+m6dEarY4qnPXjx6G2/
	 jkkN1KRwFLMZbLLSB8M1iN2aoD/zve94PDlIc4uE8WOKPpzLbo1/hs2NxZd+YXWput1xF
	 2CPFmzs8DmTMggmtZFdeqLyxAcq1uJNfnv+1vwyuh2JG3lA851LgyZCRJzfHnc6Skr372
	 5+KWHrTHLxYJKo/un1gvz0WqpqstMcKotG/Q4ro3lS0FtCBdHVeojHRF5XKzJ6DJ523ZO
	 H6uBdfR8WcKC1udRPHKbJKpukNivfaR2wjg8nN0uc5J7jhtqXJNW4cg/lwOaNM7T6lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
	b=nDz+q3midpQNY46FBVUBSxdtprir9cZw5ym6z82XO1pQmkZCz6WXlRgq74JCBorqdFJE
	 +6X50y9Q+kAguuRlo3AvqJ18GzwwwPQLvMSPECGSsWtqEP6O+MJT/QuDlbVi1bZGKwawe
	 40NKhJ/qhkh5w7+/ylrm0WwlWNg+xnnlpGPjLFl1Kl9xg/BxLOnt4FIofqmXI3jqNJfj7
	 1tHvxrvKHvatZBVVjUiuGQ9ijbumt//P0juSbWL9jfahQxxmGz08vAd88jc4FAZhK3xkf
	 N/53TJMMKxehEKZj8jjpoIt5yb084GqAWt4VkBM3SOlIi1btvEgRc+eMBWE8C12Zq8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExpo0KH;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 154C3606A31F
	for <linux-api@vger.kernel.org>; Sat,  5 Dec 2026 23:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 154C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aExpo0KH
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb61185057so11824825e9.1
        for <linux-api@vger.kernel.org>; Sat, 05 Dec 2026 15:39:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796513974; x=1797118774; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
        b=aExpo0KHnpzvD//gkUgMGh9JbSOYZTunIpf8D1Xtqet2zj936P1JRyLSlBOwhAiIGq
         rqhMurq2TCp43qLIqJLdb/bRtEf02Si049ce5e+KAAzCeYgZgtVGY0R4lptBeQb0sjTD
         O+q+mJFVGAGi1fWEYOPAaQGKgwN1coNJ/PJew2oFBd6s75eIfRZlUCrdNZ9cQfBTyxwd
         uEJN19XDAGY8gI0vOj+ndidphlB/adz1L02V2Z26Z69irrkTNJVY+IaU4Oy66oLY71Nw
         xZCciqLSX/J1k9A05NTXC17ennwR6D80XCPVa3DrW1yAYG1bRDR7KscguYABB4Le6Kn5
         5PqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796513974; x=1797118774;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g+Vj79YN5gERc5UuMWmxdqdYaT01qKIrEwv00IXZ8J4=;
        b=ArrrjYaPqHTFIzknJ67Wi084Rn4lbLA8KKx3YUMJbVXu9eSDY5eH0WYdEaKlY1HDcd
         ZPc0/EBQBMStT1SPFxMqHAceUG9aFUEGlGDm40MFMyFesQcEHgW1lbEqoDMnZvQvthi7
         91d5yqggvvTLo8R+mL2dgbmyPTOC57HYfDvNDBP9Cl4fAp9kwXEK49sj4Q2RkNAFFYjG
         Qpa8l5YZQbB7UEf6IzxAW54Zssux5mtF/a6wsGX1BVpR7xjlY59Sl28Zn5odNEDUcQBS
         /aa+89V5sWq8+U2DyTi2RUojfLzdwhSDmo5WRPofAMhMziq/9UmDV4OqCU+mBen1P9nR
         g1rQ==
X-Forwarded-Encrypted: i=1; AL+hErFqcV7ueYr+Y4bgLKcYozEMIgTAE8QeHuYFe5UfSxPwZbnHiXMaKWFW9r445Nlg4PKFUSZEbWXbZCI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9NNttBC+f6yPBXR1uCIhannyEs4NeVEjXnEpirWJ8YZ4MgsHhs
	l7tNMArOCAyWxCNUbJe+WPr47FC8GIPt5fyrqJCnAhFeqT1SL7rSTnWx
X-Gm-Gg: AZFdTZem9soDV1SFmLA/xTi5oHrHlvfslsrUADZs6V9gbU/7QlgCSEsASdI3fPuk6/d
	1dd1FdMRjZ5YOWyTd5KXkBij+fePIz/o0+rnG7PiJiKnGJKaudP5K2kivbmB9fO77f1QIgMEV5w
	2NYrhypEFxC7UvkEqj89rfOmkwRpzdPaSmE+eqB+rvJgk7+6yXfnBD3iUiF6M54yCQ+RQB8gYNi
	DNw6OpOcEPi6d/6dfKnRpFpSsPjQkhMOBie7lypZV6tqINcTJEFRPHAp30Pgr1l0ssku4Q0XdYm
	tpuvOiCAE+bR4Px2lPkSFolLmKWiYOe7nLE7gp2aVfPe2SDb3vQAKeaAOdtOKCaEgpCF9I6rtr5
	/waGfWRTnlBt1IgJ027qDvjwmRztPiQjeEyUJY8K551AWiM/f6lTNlzexIUesNlKv1hnVFPkuPD
	a8u99Dugs4OnTHGlCIPFspQEjyUZlSw3/dtCthdETymRDCXcOwsOTWBeAk1lKb/usgB3PwNKh3j
	LN7EjfcLRQXJT9T/rG6Qfw4vVswJbl9OkSL9rRuIONuhYseTJniS1AFnDiXwAv5EP431OnupwVx
	RLTvi5e6GevhAUp9ZT4qaHakUQ==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id 5b1f17b1804b1-4bbeb879de4mr126003965e9.5.1796513974425;
        Sat, 05 Dec 2026 15:39:34 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm305683235e9.1.2026.12.05.15.39.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 15:39:33 -0800 (PST)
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
 boundary=e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 06 Dec 2026 00:39:32 +0100
Message-Id: <DND71XDB6WWM.2PTVHQZ6269O0@gmail.com>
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
Subject: Re: [PATCH v5 03/12] fs: move fileattr sizes out of uapi and factor
 out set_preserve()
From: "koraynilay" <koray.fra@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261205142411.164484-1-koray.fra@gmail.com>
 <20261205142411.164484-4-koray.fra@gmail.com>
 <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>
In-Reply-To: <CAOQ4uxiuzwfhXMNFFvKL6ad43VU3pD7goY-SvntruazWEB9D3g@mail.gmail.com>

--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Sat Dec 5, 2026 at 11:15 PM CET, Amir Goldstein wrote:
> On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
>>
>> Move FILE_ATTR_SIZE_* constants from the user-facing
>> include/uapi/linux/fs.h to the internal include/linux/fileattr.h.
>>
>> Move old flags preservation from vfs_fileattr_set() to a dedicated
>> helper in preparation for the addition of masks to the fileattr API.
>
> This is a combination of two very random unrelated things so no.
Fair.
> Please move the move of flags to the definition of VER1 unless
> you have a good reason otherwise.
Yeah, I did it like this because the robot suggested it and I thought it
was a fine since it's a preparatory patch.
(Moved the SIZE changes to the uapi patch now)

>
>>
>> Signed-off-by: koraynilay <koray.fra@gmail.com>
>> ---
>>  fs/file_attr.c           | 26 +++++++++++++++++---------
>>  include/linux/fileattr.h |  4 ++++
>>  include/uapi/linux/fs.h  |  3 ---
>>  3 files changed, 21 insertions(+), 12 deletions(-)
>>
>> diff --git a/fs/file_attr.c b/fs/file_attr.c
>> index cc1621d3b710..77e2f1bc22ad 100644
>> --- a/fs/file_attr.c
>> +++ b/fs/file_attr.c
>> @@ -175,6 +175,22 @@ static int copy_fsxattr_from_user(struct file_kattr=
 *fa,
>>         return 0;
>>  }
>>
>> +static void fileattr_set_preserve(struct file_kattr *fa,
>> +                                 const struct file_kattr *old_ma)
>> +{
>> +       if (fa->flags_valid) {
>> +               /* FS_IOC_SETFLAGS */
>> +               fa->fsx_xflags |=3D old_ma->fsx_xflags & ~FSX_COMMON;
>> +               fa->fsx_extsize =3D old_ma->fsx_extsize;
>> +               fa->fsx_nextents =3D old_ma->fsx_nextents;
>> +               fa->fsx_projid =3D old_ma->fsx_projid;
>> +               fa->fsx_cowextsize =3D old_ma->fsx_cowextsize;
>> +       } else {
>> +               /* FS_IOC_FSSETXATTR or file_setattr */
>> +               fa->flags |=3D old_ma->flags & ~FS_COMMON_FL;
>> +       }
>> +}
>> +
>
>
> Excellent way to make the code more readable and break into
Nice.
> understandable pieces but this non trivial helpers needs a comment to
> explain what it does, similar to the not trivial comment that you added
> above FSX_COMMON.
Ah yeah, makes sense.

Thanks,
koraynilay
>
> Thanks,
> Amir.
>
>>  /*
>>   * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values a=
nd reject
>>   * any invalid configurations.
>> @@ -289,15 +305,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap,=
 struct dentry *dentry,
>>                 goto out;
>>
>>         /* initialize missing bits from old_ma */
>> -       if (fa->flags_valid) {
>> -               fa->fsx_xflags |=3D old_ma.fsx_xflags & ~FSX_COMMON;
>> -               fa->fsx_extsize =3D old_ma.fsx_extsize;
>> -               fa->fsx_nextents =3D old_ma.fsx_nextents;
>> -               fa->fsx_projid =3D old_ma.fsx_projid;
>> -               fa->fsx_cowextsize =3D old_ma.fsx_cowextsize;
>> -       } else {
>> -               fa->flags |=3D old_ma.flags & ~FS_COMMON_FL;
>> -       }
>> +       fileattr_set_preserve(fa, &old_ma);
>>
>>         err =3D fileattr_set_prepare(inode, &old_ma, fa);
>>         if (err)
>> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
>> index 79371aa93a61..d9e89e171f3e 100644
>> --- a/include/linux/fileattr.h
>> +++ b/include/linux/fileattr.h
>> @@ -3,6 +3,10 @@
>>  #ifndef _LINUX_FILEATTR_H
>>  #define _LINUX_FILEATTR_H
>>
>> +/* Version UAPI's struct file_attr based on size */
>> +#define FILE_ATTR_SIZE_VER0 24
>> +#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> +
>>  /*
>>   * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via eithe=
r UAPI
>>   * flavor. They must NOT include flags that are read-write via one API =
flavor
>> diff --git a/include/uapi/linux/fs.h b/include/uapi/linux/fs.h
>> index a13c7b32a1bd..f77e2b929f6d 100644
>> --- a/include/uapi/linux/fs.h
>> +++ b/include/uapi/linux/fs.h
>> @@ -240,9 +240,6 @@ struct file_attr {
>>         __u32 fa_cowextsize;    /* CoW extsize field value (get/set) */
>>  };
>>
>> -#define FILE_ATTR_SIZE_VER0 24
>> -#define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER0
>> -
>>  /*
>>   * Flags for the fsx_xflags field
>>   */
>> --
>> 2.56.1.dirty
>>



--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxSgtAAKCRDmj22qf5IG
XDYOAPkBPXI0PWeTIstR5LukrbDqlt1u4Y1wuWf91gALvX+/2wD/Qt29J/xGsQcS
k4UaLw2CA78FqEKISZiwpCtx1OGgBQA=
=1JoT
-----END PGP SIGNATURE-----

--e3ab99958b4fb5490af4270b75bde387676e8616c005bc8426fc967134dc--
