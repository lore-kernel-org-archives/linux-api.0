Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796559570;
	b=LPMwr0sRiG9pUO++Wp3OSjU/I3h7VAngL75Ah7Wr5vOmK1bgSK0K04RiLzcuiGYfeoPV
	 R6PzotJsmngBRyY7ji7LGSK6qL01P1Dhsf5F5mH0xrFPHD1pNU1RfWwO0GzZGyvOSe3oY
	 j2zrd7N0LlF86rHRhk7FrmsOBWuMKSjACYrTliZEdM8RXACD91q5YVGfKpxO6AqDDpflw
	 6yojBJkGHp+GbHGUdr7yG0OIeHteFWUkI9+Nh9cLsoZQA1m6Ger7S8zU+ciEOa4vEWuP2
	 AX2Q5RIP/TprW/tS0PNrXXaGSMf69PlEn1gOZ0HZQPb5pBmF95a9p3tJ7zwFC80YiRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796559570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
	b=g/rXYguvpzNF1L4s5Hj3shs/HW+g6huVfPtJ2xZSra6UwvTFBKWjUXiqGbaFHks8GkdM
	 RcwkMwygcMmfe63tlt1mUw9i1ZWM0ZpAUZwYDHZJERcqSijOUjcq5g1PMTXdctM7SZSKq
	 yNftvh7mvnx2g4je8F4iO/sNXs0rZjDjAPMzAd2F8Hm8bn8TmQXbt8zVFQsN9sHXpeXoW
	 vazmpQJweEMLh8fvIJX97ZYTZlxT586pU+Hi/UpKDf6s1/zp9TpVzdboGbH0gjhTBnUO0
	 L5TaD9WxzRA1iH6Twqy47jn9FpoX5PWbIYYFiEAUNlfRYptAVg5PiBAV6RboKOLGu7Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B96D606A321
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 12:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B96D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVvsu+V7
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso2990762a12.3
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 04:19:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796559568; cv=none;
        d=google.com; s=arc-20260327;
        b=EpM0RkjG8eOdCbPQ+YwfC7J6trgiHLN7pwX8y3qNzvBCcxMvOEvGPmAYrTYeIwZv2G
         1UIS0keNkuMzoXh/vrhI4Bk/qU1xXyjFvVT5OWjYskeSPUD1UbMC19QBR26iT7HObaNR
         yqOyX6FGhSHk1ALebnNatmzgfI9qGGwjJ40U5UgEgUPsG89RScxhH8XaLVpqy35j/k7Y
         1iX98xygk+fvRduV28Oo6ynnBIK4KQUVnDEB5aCTiy5lFVoLa35L1BCrV80OXep6hlOt
         8f6903gd2iDM1OipSAF97yh2f4OfHCNuxpqDU7srW3M793S0i2RA446LRBdbkoZWHCCl
         YMiQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        fh=T25itHE2ZvvoQXVXRQB63Mw9OdtbIjAEHlsIc8cCkgo=;
        b=B0xYXWb3UwMeDEopE9jtexRsTMZN2k8Game6sDjWGe7a8cZ6PkTnXbxUfQsOxyg27w
         rIU+01IusdplrzSEa/lZOjoecLLbQgddYT/H238e9D95zLA33XDjf7KJGyVcClo3ylbT
         Zm824zeFH/4tG4Ec5Q3Ni5DOiX8sCyWG/67PVb2Dl8i4L0MST/VjW78fR/JcyPTpkT1r
         er4AhZm4IB/XYAFoj/cgXzjcwPTHqCOR1kJDEqGKYPkC5EVNuj7GHmdUEtfkCvxHwooL
         48KTycPS/520NdsEmO3pYXUSwTYhyWQChjcLvONjPdS6iUB9rqqZwHVQA2Y7ETGv6LgG
         5rQw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796559568; x=1797164368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=UVvsu+V7TENASsy+gY1aA0T4imbu/LUgWcsFneQzXGfg6zzA2S7YEpZ3zAFXmAe+33
         COQ4wooeonXO9fyEq8L72LW9rAgl1BUXenfFaiNPxyKt0+l76fS7wha/PXh/bB868Sc/
         z+y576R4VgIev2zlmcwX/LRm630G2Mvd2qRdPtAHV3Zwrv/3nAzwM4EzoEk97Fd4ARaa
         hxR195XNERSLIpD3UZpkWYlLBgTaPAtgqA+TVCM6PskIfMwxyS3TkWn7h0GikLjKeJ+U
         HFZzCrCTs4iR3zCu1GFVj51mfu0+IRBHRNeivDZrbqVYQNA2Nn0s6TCYKJVyrnRm9Coy
         w8Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796559568; x=1797164368;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dCkwRh/8twJjUwO1T0DyomBW2E9uIV7MmPWhVv2CJwc=;
        b=e30HUf50lhMMu0uD540fnDoVPWRyfpXtVEfHwZ48izMTiKtKbJ811pGaGtmX0BG2Cr
         6OrMBrhLGYCgDiTEYt3Ga8c/vnbPmp9U0yvTI2bNnBNf+xjBkLrfCENCcIq9wjtttgz7
         HnEudJBtSTVrkY0nk1tTvhoD991TKQvytWPTr6e1b4jLMUyNX2n6zZzJULbxtkDppEQo
         zO/mD7gOOjhTPDKrZyiyr/QaE1N/4V30FbsJ0/X1BAve2T+2wJJtpOAkaNBbFIVA9pEU
         DwvT3fRSWY7oQZOdGZf5gP7RewVRTR/oXgIB2olEG5/l3ALT6mpr2aYkukkeHc+9fRx1
         WlFQ==
X-Forwarded-Encrypted: i=1; AL+hErFbpJXEhGxSRJItYN80AvHmMF7pKb5Of5FxQN7xp4B8qK7zNddSes6FHMrj8DI8zgw2IV1uKRs8dmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhhRrXXdlCqobPAE7ItnN6/S6WdeIOk622ldIW3SxnFQ1iEhWK
	0NKGxj3S2vxyoSDVg9ZtWvjVUbihKxSYB3ktrm0ev6H5vqFook8XjMsdl31pa5jtt8L2bc2yxPR
	aAl7fLNJewFDjQpueY0gyQFcY6YOU85I=
X-Gm-Gg: AZFdTZeiAnJp1S5Q4BQGnpv7+ux1qo41qbTW+rv1HTfWT0/sT8xwML2n04F+3eskuzo
	U/8F0QBQCf9qGFd0L+bX7zxlvOx9QKKA7SFadBkIyE4B9g0wiVduogbHBEbokNNfz+9ZXoSejSZ
	vC0MR+KqPNVkH5PVVPi4UpmOyOWbeg/3QkFllm8DusXFjreeP47yoM73BqCN8XYgISQIT9eLsOI
	JKTinGn6hlw06QJuULDsZD3ZiK04eU2t6zvgOfGY9zDKI7gR2E3rSt1KRRTX2mjrmh9rgSOldYo
	yCdD7FpiluOI0QlD7cBr7aGYjzEpPqvUvOO2ONrzN4dPoqNxlcqlxcctkwa8jKs+FisCNvG592a
	WtcP6o9/hiu5I4oKIPKFL8La4dKvE5xxjnWlfXNL0Iuly4aDpYgZcNcSd6AvskLjOtk2m9l8=
X-Received: by 2002:a05:6402:1d52:b0:6bc:9242:fa82 with SMTP id
 4fb4d7f45d1cf-6bcc163db13mr3738075a12.34.1796559568332; Sun, 06 Dec 2026
 04:19:28 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-5-koray.fra@gmail.com>
In-Reply-To: <20261205142411.164484-5-koray.fra@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 13:19:17 +0100
X-Gm-Features: Aa3M54qt4cDok51z--rXmiZUfWmxMeYRWty-a7l5nSyem--5QseD-PMRatuN0iI
Message-ID: <CAOQ4uxj3aP3pc7hhBe7FeQvcAuhq0HpHqKjudLYfEQT553actA@mail.gmail.com>
Subject: Re: [PATCH v5 04/12] fs: switch fileattr_set_prepare() to xflags and
 refactor projid check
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

On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> In preparation for the addition of masks to the fileattr API, switch
> fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
> xflags and refactor project ID value check to be cleaner.
>
> Signed-off-by: koraynilay <koray.fra@gmail.com>
> ---
>  fs/file_attr.c | 30 ++++++++++++++++++++----------
>  1 file changed, 20 insertions(+), 10 deletions(-)
>
> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index 77e2f1bc22ad..c1a0272f1a83 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ -74,6 +74,14 @@ void fileattr_fill_flags(struct file_kattr *fa, u32 fl=
ags)
>  }
>  EXPORT_SYMBOL(fileattr_fill_flags);
>
> +static u32 xflags_to_flags(u32 xflags)
> +{
> +       struct file_kattr tmp =3D {};
> +
> +       fileattr_fill_xflags(&tmp, xflags);
> +       return tmp.flags;
> +}
> +
>  /**
>   * vfs_fileattr_get - retrieve miscellaneous file attributes
>   * @dentry:    the object to retrieve from
> @@ -201,17 +209,20 @@ static int fileattr_set_prepare(struct inode *inode=
,
>                               const struct file_kattr *old_ma,
>                               struct file_kattr *fa)
>  {
> +       u32 changed =3D (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXAT=
TR_MASK;
>         int err;
>
>         /*
>          * The IMMUTABLE and APPEND_ONLY flags can only be changed by
>          * the relevant capability.
>          */
> -       if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL=
) &&
> +       if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
>             !capable(CAP_LINUX_IMMUTABLE))
>                 return -EPERM;
>
> -       err =3D fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags)=
;
> +       err =3D fscrypt_prepare_setflags(inode,
> +                                      xflags_to_flags(old_ma->fsx_xflags=
),
> +                                      xflags_to_flags(fa->fsx_xflags));

Why is this needed?
fa->flags and old_ma->flags are kept in sync with fsx_xflags by the
VFS in all paths,
including the masks conversions,
and fscrypt only cares about a newly set CASEFOLD flag.
I think this hunk can be dropped and xflags_to_flags() can be introduced
in the patch that first needs it.

With that changes you may add

Reviewed-by: Amir Goldstein amir73il@gmail.com

Thanks,
Amir.
