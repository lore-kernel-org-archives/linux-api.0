Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796313576;
	b=fFNtxkcYAGwFyfZB0e7Tq5K0E0WfailpFkpqOzLQOsEyfUz6SNgWAJiQUxwjZTu1siMe
	 XWGAbvGkgqXRwNUTeEn/3qaWGwXTpF7PGAmUWwBCd/dhHpxZJhOi0UpV7UxiX3f+fwW/W
	 GCsbVX3GqFVv3l6Vst+G9qgjEadT2Ne+FKrd47NOXy8U11LOA48td53B6hxABo7iqXOi8
	 BaBeY0QLypqjZMPnFVjBY4w2Ixn3LbYgKks9hjfbUhQUr8/xos7saILOFO3VkDN0hbr9f
	 V+KFBlzTtQU/HyLk5f1Pl4eXrVTogp8M+epV7BfAni6cleNYLQ8XOxwPk26MMinLONA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
	b=tYuJx0kL//GLjk+97/lLTGuK8wN28U9ykPIM64DjdBtLP2CgbwLPaaeMK+b7j32gNSf8
	 /H3y15XYtnUXXPptVRbjC4pag9RyRqqA9cjqlP446eveyl02M0yg3dPbLuSLptLt04ZWf
	 5Y6bCajWARn2icgG4lGFGPCMV2kSgonUHo8/8DRy7d7oazTfU+1N4NlUTX9S7YhXNQMBN
	 dtsyE9WD08VLqx5+0jq6NIPlqZ42yAnU8/C9ks4/i5Ylh1HKTbb+qj8Awel9ymk08+XT0
	 CQIQnynwXlhuTv1dmrHKK9hhckYNhM72k/yMLxsXBk+P6KZSokKsMYfTKIu7Xe5Quqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA34606A68D
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 15:59:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BA34606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+Nfe4pE
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so34437a12.2
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 07:59:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796313575; cv=none;
        d=google.com; s=arc-20260327;
        b=dVj4VAizb8KtrTYXYFfy3oiWQKlMNGYzN3/+JTChyMla36bRp+yQrJRQo+XoNW9ZDk
         YmjodORG8EkcmVtyIOC+B05qDoobBZd4kTYSgjZPgovZfBoBQocMVer1+a74C+CHLMMd
         OvixZw+GhJDLItf7hH83uuc31+3vAPTYadiTJ/Spqz2fxnO3bO+EmtxccmTSsy0/ta3T
         DoiAc1Wys5TfPptfSL4MgHB9U2yUS8ryT7fnFuIlD9QZXuZtZvdiP2X9Nd6DbowvD24x
         8PLF7AHSGyr4clAnOE9yYXrpd9E59FH78+9a15SaU6JqVhh5lq0nHSRef8AOX6eBu6Sv
         SQEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        fh=HUlrFx25bBV/DiA4mtFGR+5iYHgzF/LShQZ6W4Qfjh4=;
        b=c1EdUuEwzl4XKkxj3I6Ciwgjlbcnm/HzsjJi9cR8skviUPguVSCWX/cHMcxT27Ey4U
         gBt23TM4h5m+RqUdRGFQfynLXEXY6uWnnOXXXNO5vsVCxYk1n9fNesW1iXiLXHrct67A
         aphlhipJ8x6001ddHHPeKEVmhyOD5e9mfZ0y//EX0Xc/nzoZZ41Je/imusrLuMj1BymE
         Fjv06cRCDuLllk3FR9IUEblQifGBko6gRwuU6Qjf3JZiZwVyM1PQhxR4UWecLT0+wzes
         LfbWTonsDg4XOlS+ynFbpbrZfyx02UKPGGDtjGxKpKmSSiGO3r0ceOQzGZxlAIpuA74o
         eM1w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796313575; x=1796918375; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=M+Nfe4pEQ7Xb51XPsjCUcMZnmQLHwr1FrAopl7VlLr8035K3ISf18f1t2RdylVIb6Y
         JaFGMXEkz58LfiFjkXqA3Lb0t/wfj0IhHEFx7xfi2cvyOnwBdOmDQUsdpaMHEx2lu06m
         uHaR3OIvYo5Wdqb3K1FVUi4vGINuXHZGx63Z5ZSxhFpe7tvxPdE4whSXovUBrNyQ4IzA
         9c48DiQ1ltc6WicLiR1MdzUk5o1yzHshvqdyezDNWnrmZ/yQWhnHVx/vmenu86+9ntPN
         i4OLjIDtjm/tMPnYugyIYPRwSBGncJsk12DTr6DTN2A/BYFgYOCG//WNgbLWI9U2Bhz6
         sxIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313575; x=1796918375;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XymPZlwqhZwEDN4MByRMPFzR4W7NqRsep1/NmZNQgBQ=;
        b=KtElq/IMBcE7VgkvPKtFbCBI2xiIA0Y+N/zTx0FY+U7E3p7Pgg3Ns/ueW9uKoe5mUU
         9lS8Fs6mdFzeVgORXL9dfvCgKfuQZ15yCeochmR4Xe5pC4qa0Ly6L3YfCFaStGV9vEum
         IxPzWExQETRHmeuu25gSIXSknYmLNUTEX+lTkfwkvQkPyhtt9RBVJMyiZfZMWnCe9+EW
         IyW3kufGjT0rUtM3YejrWmc0jiIJ0G33JB6T1DBITrRbNsBF8W6TzCilYR1NHJbtUWRl
         QSun1Tk6V18PXUeXfpsEdl20L1o76ME6AubUKXex4XhYvQqc04XPbopEfWqhQkV9+7fd
         FFSQ==
X-Forwarded-Encrypted: i=1; AL+hErEHbZINjQ3Vc7qFMPelZULd+jx+u/3lx9R+4/2T40fQHZ+JEPMaXcz6K9v9jW5ryJfXwSqfz53XJcg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mgrMaBlo8rFn0wjJPnafol/Y1/dT954vCVlxKUBigASnM483v
	Fxa6KBQNoVg50Bu0aGuNYCPQcgKKnl83JwkAfpxvd6A4xMS7AeTVoOojebAS81MGAajExNNIj86
	wYgE4vVLP2b+HB2cUf6G4vydVLTsY2VY=
X-Gm-Gg: AZFdTZdv4FvBB2OA3oTUdy+cu7bh/xl/1uUpZxq3o0UcX0MR6hqNvHKPdnsd3b70GV4
	NC1XCnlpFtdDLJlG9KOtQML920Vt6ct8eVHAGqEc1Cm76oGhEF2+eaMzsBFaHefDCsdM7ldvIL0
	CpVWk8Az691pPpNym8CB26l8BVTzlqIsyThxUpHBhmxxRWv/j7mwu6c/pSREYnmOIqeGPiexXTQ
	AjJmnO6jiSqiJUL02Bziiklz3weBEYklvjbkjEjkTD9/+1rsknXZ5d6FpQ3Igp95Id7WTb+K4Ba
	whJcc/ULtTa2wuUodefnkCjfDpfYeUpQK87CGIGhy7O/UOFeKClZ+YqeapuZSTKzrP9QDP+eed2
	Mx+dTU4ba7IC/JtSdX0/4fA5LdWMbMKDBsVUuY1tHMm1Yo4f4LGPjUipPGhl+aXOYc7GmlA==
X-Received: by 2002:a17:906:a099:b0:c2e:350b:7220 with SMTP id
 a640c23a62f3a-c513a99a637mr2816276966b.9.1796313574544; Thu, 03 Dec 2026
 07:59:34 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-5-koray.fra@gmail.com>
In-Reply-To: <20261202215427.798262-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Thu, 3 Dec 2026 16:59:23 +0100
X-Gm-Features: Aa3M54rFhYPTNl5dUXcJuvF5kiXBk057U0n_xXrge0mxmYPmA0lwYxkoji4PlDM
Message-ID: <CAOQ4uxghYbaZpS8_BA-8SvkNVY=wYsxTPDP3LsYCvieH_w5nBg@mail.gmail.com>
Subject: Re: [PATCH v4 4/7] fs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> advertise them too, in preparation for upgrading fs/ntfs to the masks
> API ([1] and newer versions).
>
> Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> following the FS_XFLAG_CASEFOLD example.
>
> Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> FSX_COMMON, following the FS_XFLAG_VERITY example.
>
> Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.com=
/ [1]
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c           |  8 ++++++++
>  include/linux/fileattr.h | 18 +++++++++++++-----
>  include/uapi/linux/fs.h  |  2 ++
>  3 files changed, 23 insertions(+), 5 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 3b3e84226f71..5e8979e2bb44 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -39,6 +39,10 @@ void fileattr_fill_xflags(struct file_kattr *fa, u32 x=
flags)
>                 fa->flags |=3D FS_VERITY_FL;
>         if (fa->fsx_xflags & FS_XFLAG_CASEFOLD)
>                 fa->flags |=3D FS_CASEFOLD_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_COMPR)
> +               fa->flags |=3D FS_COMPR_FL;
> +       if (fa->fsx_xflags & FS_XFLAG_ENCRYPT)
> +               fa->flags |=3D FS_ENCRYPT_FL;
>  }
>  EXPORT_SYMBOL(fileattr_fill_xflags);
>
> @@ -71,6 +75,10 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>                 fa->fsx_xflags |=3D FS_XFLAG_VERITY;
>         if (fa->flags & FS_CASEFOLD_FL)
>                 fa->fsx_xflags |=3D FS_XFLAG_CASEFOLD;
> +       if (fa->flags & FS_COMPR_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_COMPR;
> +       if (fa->flags & FS_ENCRYPT_FL)
> +               fa->fsx_xflags |=3D FS_XFLAG_ENCRYPT;
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 4db19556981a..898511c04f3f 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -8,21 +8,29 @@
>  #define FILE_ATTR_SIZE_VER1 40
>  #define FILE_ATTR_SIZE_LATEST FILE_ATTR_SIZE_VER1
>
> -/* Flags shared betwen flags/xflags */
> +/*
> + * FS_COMMON_FL/FSX_COMMON are preserved through an RMW cycle via either=
 UAPI
> + * flavor. They must NOT include flags that are read-write via one API f=
lavor
> + * and read-only in another (e.g. CASEFOLD, COMPR).
> + */

This comment ...

>  #define FS_COMMON_FL \
>         (FS_SYNC_FL | FS_IMMUTABLE_FL | FS_APPEND_FL | \
>          FS_NODUMP_FL | FS_NOATIME_FL | FS_DAX_FL | \
> -        FS_PROJINHERIT_FL | FS_VERITY_FL)
> +        FS_PROJINHERIT_FL | FS_VERITY_FL | FS_ENCRYPT_FL)
>
>  #define FSX_COMMON \
>         (FS_XFLAG_SYNC | FS_XFLAG_IMMUTABLE | FS_XFLAG_APPEND | \
>          FS_XFLAG_NODUMP | FS_XFLAG_NOATIME | FS_XFLAG_DAX | \
> -        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY)
> +        FS_XFLAG_PROJINHERIT | FS_XFLAG_VERITY | FS_XFLAG_ENCRYPT)
>
> -/* Read-only inode flags */
> +/*
> + * Read-only xflags via FS_IOC_FS[GS]ETXATTR and file_[gs]etattr().
> + * The respective flags may still be read-write via FS_IOC_SETFLAGS.
> + */

... and this one are very nice explanatory comments

THIS patch does not change their meaning it only follows it
for adding the respective flags.

Would you consider adding those comments in patch 2 which
changes the macro names and adds an explanatory comment to
FS_XFLAGS_MASK?

In either case, feel free to add

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Thanks,
Amir.
