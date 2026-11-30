Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076154;
	b=T3FbR8sCf9ZoMy8/nKN5XK/PYFsurb2OOHS9jVA1E+9en6vM5Wp/p9CWB+6zaJyaWa5o
	 iwzBorPhYszFMn9Mz3BevaOuJo/1wVhn1o6MG9Ay+CqnGwFE2ew2drdmudvPVhU0HpwfY
	 pFUdRfR/9KYJPd+FZerQGi9j+ShzWtCKz3EvhvYDMrLJ/tMzxOvEobvEV1cqasoCYSUEI
	 HHnOmzywkXCzb0YvPAsz86iyUxqWlDpdJhykdipI0jiHBaxC2/2DYWX0TR/uHffvoBGKQ
	 WeMduqfPr2zpYmsivROKhpx4qJ7D12JTyl1NoJvltwWoi4AURsH/uZGij5s6S4mcFMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
	b=LNmcNVyRNhYza60ANVrDUL/9m4aqtgMYj+MuRbyifqmSLNfhG6XNT88oyh0NZYR7eMtk
	 RPfALwtDXPzXjNbhm5H9dblESzj7mBA6YL3Mc4P1INZsXQJb24Q/9CcwDE2gyWtpoWObw
	 2o8lCz/aulOG1CRo68XYv6mMA/CbLmb/YS1Dfsf8bs//bHWw0J9naAlUQ7fI7VHx8YkXl
	 cB2Bq7YIWQf1dKu6WiBqCc+S9l9N4wDj1H5W3ur0e0qXXa0ksOfuGw+NTpqYbS5b2lS+m
	 kGgz3Vu1B7ylR0gKJQZyItzASUPZ3jfY7oNnwmJPTgd1WOQzeRPu5MJPgIkbEJf4iww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDA3606A32F
	for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 22:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDA3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WxYV+r5A
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e09aa5264so6476614f8f.2
        for <linux-api@vger.kernel.org>; Mon, 30 Nov 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796076152; x=1796680952; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=WxYV+r5Akh1UgFcPEPH3AJe87Kk5EBKZZf0mZrZ54AxDyIAThcHOBGrRgI0DKPZFio
         yLJ+pjt1VO36RsUInUXZqMa8CYlpYAqiSyJMWq3osb3VnCja1psi46QpfWVv1uB9tA3y
         ZCb9HABhSY8cVbz/WZKMbk/H9OYjL/gMI8Dy0goV4yuGENep+Bnmr5TFDIssoFPWhKPn
         b5HBuSqfNnRArg7DCV0CREtZtV8GXsA7726vPJujxyreGWpkoeZNItUgAToojkc6YI8y
         HFZ6L7za97t8bozwQE/rxeCrYZBQRn1BJQS6jrA88Fw1Pck/StGHhWyiASKZ2hr7fBm/
         TzEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796076152; x=1796680952;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OXE3rkBbIvHLnxJ+C8YCSIDbP4pCkS2siPdUTpu3Nnw=;
        b=hS8qLWSdHBe8uMDJVRMab869u4r/dbb7Y9II4OsZIXrpHT9fRqoVYr4OyJyAfeKhVw
         hXc2YMOUzcSbypAiqRcup12P+XE5v/tJhlKY8iX7PF2KiSeQvwq6CW3vu+4onqoDG3nq
         EJCqLX6aj09Pb0zRkLQxvkYysrOSBdTS4IxWCthK6pU+iQN5lyB5FSG0sQrfO1CdkAMx
         BTQ8zEWC1j4zpuvSquYRRy+nPbk9nMXL2XTS0ucs/zY9AwBllTatnZkyJpVRZlzbcTX2
         09vUWFqbMjDbyklWi0CLSpN+d9G76E7S0SmaclnVAsKGBdDUyxMLUtFJNl9TpKy5tvOi
         bEfQ==
X-Forwarded-Encrypted: i=1; AL+hErFwmQhJHYY9ezaOZA6i5cGmO4BDJHVxiMbEODl40bQzUhMCfPtyXL5hB/w7h7bvtTOA7eDpfjg15VQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iBnKcMQ035jkv3NrYeebkwG7uzaBgKd5adfcObgAgyqUOCyMs
	TA0dqXUwj+GqRWVvtux+cnrkn99xBEK79JEhyKyqMZ+XLFZa57MPZw6h
X-Gm-Gg: AZFdTZevqH1jXT3gXi6KY5LhHRAvnC7oZBcxNV0gqMU6bf7R1lIFNXVZwmW8PgwopG+
	VUg7pAxoWunbit+JxfftPNYxjV5aqgtAepHbbmF0Nlcc1dCXzS/bF12RjF3uCQYvxaYRmJ5oXNb
	LPyPtKdpGfbEm9/Fv0yELqAXW0u63EC/393IR1JsMZzqfPoqKrJYHtd81SVHyDF029s42DR+bRk
	QXbIYS+w3SdzcWhG6//d6hA21zw+NsgfZBimdGPJvzx6dBeVHB9RStacjQvLwqRucT0g/TZ8exl
	exsS49xLExm4b54yxcsVE2M8X0lfRL5xMltaoLu0TNL4DnlCMaqeBQghH4Bu8WsxlOklAjphr1K
	bBbEAt4J9Qhj97ejAW/vBgzoxFWCw1jhezJdMUF4z7bedIGOShFlnM9K78PKmdhkEz/YceGz3vL
	OOfUBmHJK+kEO+2pb8U152SJ1yPnTFBCduTQ4WCt2CXYdRaSzTOdgaVYgsT3uDXovC44LrXdSUk
	KoYO90CA49uHy5V4xmQd/TfntDIH6q1jxN11bMrBVaCUDejNYXDKEUo41j50ZJRxHTJ+IlipphC
	s5b0ntspwT5eON16omnqybZnQg==
X-Received: by 2002:adf:e189:0:b0:4b7:6a63:89b2 with SMTP id ffacd0b85a97d-4b76a638a20mr45411239f8f.20.1796076152234;
        Mon, 30 Nov 2026 14:02:32 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa397asm67690706f8f.48.2026.11.30.14.02.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:02:31 -0800 (PST)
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
 boundary=c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Mon, 30 Nov 2026 23:02:27 +0100
Message-Id: <DN8VUVEJQ98V.76UKE5S7N78E@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>,
 "Christoph Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "Lauri Gates" <lauri.gates@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <DN8RMUP6F5CI.2KSDF5TMCRO1X@gmail.com>
 <20261130194435.61572-1-lauri.gates@gmail.com>
In-Reply-To: <20261130194435.61572-1-lauri.gates@gmail.com>

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Nov 30, 2026 at 8:44 PM CET, Lauri Gates wrote:
> On Mon, Nov 30, 2026 at 07:43:54PM +0100, koraynilay wrote:
>> Hi, can you try with this diff and setting both get_only_masks and
>> has_masks to true in ocfs2's code?
>
> Tested. With your diff, FS_IOC_SETFLAGS sets and clears all six ocfs2
> flags again, so the may-share series can drop its VFS patch.
>
> One case broke: on a reflinked ocfs2 file, file_setattr() with
> AT_FILEATTR_MASKS now fails with EOPNOTSUPP, setting or clearing
> NOATIME. fileattr_set_mask_to_rmw() fills the unrequested xflags from
> old_ma->fsx_xflags, which then include the read-only may-share bit. That
> bit is not in FS_XFLAG_RDONLY_MASK, so it reaches ocfs2_fileattr_set(),
> where fileattr_has_fsx() rejects the request.
>
> Could you fold something like this into v4?
>
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c
> @@ static int fileattr_set_mask_to_rmw(struct file_kattr *fa,
>  	/* RMW filesystems expect to not have any globally read-only flag. */
>  	new_xflags &=3D ~FS_XFLAG_RDONLY_MASK;
> +	/* Nor xflags FS_IOC_FSSETXATTR lacks, e.g. MAYSHARE. */
> +	new_xflags &=3D FS_XFLAGS_MASK | FS_XFLAG_PROJID;
> =20
>  	new_flags =3D xflags_to_flags(new_xflags);
>
> PROJID stays because the code below reads it before stripping it.

Right, that can even be folded in the previous line when using the new
FS_XFLAGS_FSXATTR_RW_MASK (or FS_XFLAGS_NOMASK_RW) by just clamping
new_flags to that macro.

We could actually also remove PROJID there, since the if below checks it
against fa->fsx_xflags and not new_flags, but semantically it's not the
best.

> With that line added, all my checks pass on xfs, ocfs2, overlayfs
> metacopy files and ext4. Tree: v7.4-rc1, v3 1-3, your diff (zero
> rw_mask returning -EINVAL as in your tree), the may-share series
> without its VFS patch; x86_64 under QEMU.

Thanks,
koraynilay

>
> Thanks,
> Lauri



--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaw3ycwAKCRDmj22qf5IG
XCDwAQCawhmQb9wokKU2YhXgBRuRWN6CMAo6ZWyio553HzU5DgEA3127OOeNtVXi
Vq461+7bbvacx+20C/0RHLM5icY06Ac=
=2lYE
-----END PGP SIGNATURE-----

--c348fa0987ca80cddb39361e7cb788f86b963402a8960419a6c31dbecf54--
