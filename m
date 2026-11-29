Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990957;
	b=BhmE0nKVPk4u3t/HfzuEnsivdN+ca81ln/18RPFjM2lWrvorwk0AA+DT7UUwFiyOb62v
	 AaQWLxBfEISqTphAbBwpUltHKowg7/vEhwZ5FnlllOqHNkHRDLvF8PncvhbfgMkjYQTe1
	 5eHXx/47i6XoD7fUZ8i7/MpyzCesoXCwlTvVo9b3EaK9sG36imT89Nj65X1tVqppGC4EZ
	 4gx+E5xpPnJVOosHkFreRuwp1zitIGwvndcSMh6K6wNWJ+nloGE/dF4abGDzX7Cj3NiSv
	 rjyxnUteSrn71Tj/PLvL14j1ULmsomu1QJ+HNANAIwSidcfr/E33B4/JKcPKRQIgL8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
	b=nsfp5V/mj0XQkPhKXK0SgXyPcRPaJsv/wppcOGPnLAUUXsMkY3GW/VxGJMbIfDQuW0ok
	 QERUQ4Sdyz+rZe7wVdmExsjdu1wBzrYya5XTamxclJVurllAje/KT2kXP2cH/R3cvtODB
	 CmncWkV7LwBNGEf7giTGz/ZUhzAmydMLVLKEJxyUPwtk8SAGdL12aOtBLUmXVMmI/c2z8
	 TvzYiPmuJGXYXG8AJBg6CeyN5j8uak0ylFZ/vdW6YNv3/nCW7bTiTociVS/HQjjmfVf+k
	 7USmODyHGsKzPm7fJnph509eL3XgnMmZAr0xI8BUUUl/ltHGQNwnTEt2pL/Uy3+6+ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8B1606A329
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 22:22:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8B1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0HoyBHa
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so6894180f8f.3
        for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 14:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990955; x=1796595755; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=s0HoyBHaorChJt8CZI3dS/c5vN26l0neITWJhWonFIKutLYeMpxvHGhW3Oe9ltfOo1
         Iw7a6N46Fv0iZrQk6Q/mP2CXY7TlKyWlH8QV4aDjSAEBqUJtXZwJX0UFB6PCHbG6yLbf
         qEtTCMG7n2whGWvvvTQWkrv/z75Ry2VT3y86BDGQG01fGayJ8F8JX3Li2vOm5JPzR0km
         nfscz5t+yNpiej3OSxyFuAEvHXDtj9Bh+Yb2bi5+2XI/4nJK7JkAjDme9vkFxAClkDzk
         XEo4L2KsipDMXkyVYNfhU0PfJ162LnrDCXCUSz+pvD1Aigg/SSDV/0uQmAeFqm6YO2yi
         jY4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990955; x=1796595755;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jcpzS657pmVnQBL0fPvr0ZxLbJEY98NHiAOIT25HXVg=;
        b=MjAOhDBFU3+CLXdNV7MW8czXx4sPPA3dref6j/epbRSdmS8c9zx3phz7ZSRWvQvcB6
         UZ/DIJknMPeVuGKPTxJ5xiDX/rWtXvuYfXdAltcTX249jmmETW+BmpIV51Z4NGqB7Ias
         6rQO6djDj0mEGZD3W53KMeGdZKwTko/55Zmsn3zoaQc2oK1UyoEEEffaihmh8kzfb/X/
         kjcupCu5tNj5gR5Cl2sr2XyNaPWk3SggIaR0u/6Su4aGQ61Gi+JHm+NqpPvrV3IvPPY4
         2oMEwctD1LZWcjl/xibb0eTU/YIgOX22T8L4pYfeAQ4PPICOHJeI6w2IcEfJQMWJp2Xl
         4vWg==
X-Forwarded-Encrypted: i=1; AL+hErHT/j4lu8AnppuCl/uoTCKICEpbh8Yju66qGXY5X6AmSOZx8XtZczpwk71EPurdfIN/zVCUn+CHIA4=@vger.kernel.org
X-Gm-Message-State: APuU4Z998jr03Pq1NjPtVLri0Zls0Q37EA34uXC+13kEnClUELna+B0u
	RzjNj7o3A7DyyJ+D3e8phHMnWU0CnGNRsz/h5Qspg34MlZ5rNSYsBd6O
X-Gm-Gg: AZFdTZc9sW8Yaq44XqgWQuJQijbtsEBe+mP89TCtEGBynamXo/htru9QwnPdytMVkLt
	bIzglZ/4TbIyQnB+x4fFbWUWTEmhq+Ss5/wIMm+sJ044CWSGftPWvn4u3zlbWU9OhsrV7W5f1Vh
	JqcoRRxUHzXY+bJPa16AhdT/hlvxN/Z1z50GvRI/vZvi+/DmIzOcQ4QpPA+h4KZqmpKhd56B0ih
	GcsRv0mHqDAREzxUeBB1NAHf61xsH4GqSMJ8bIpbmFhthwXJSQGO9eWZNwoyuoWOhoDUEWbb1I5
	f1R0yHDdV4vF6JgoKFgEhX7ULNZ0XmjtkS9Z+jlPGn9swuNZ/LAtXIY2TSuClK/hlC0Uye1O+y8
	lRRAxj2Pq17VsqWK2ceuOUIuo7hjUzrPqsppg33ng8lCPkW2+9ZWf5Fz+9rwdAQCoL1QgnzT5mL
	yNM/4CwcW7tFON6BEpE6H2Stp+d8kqQnJatgyfafIbTHRG/jdsV9wrBht60QnNM2hJiK/5ow5FA
	yawU4MD8e+L07Hx/vOkNFRB0KPboEhIBsW7v95HiKEMWIF0sedLeArjT1jtoQp3/+oqwh3Yclbr
	UBArBZuZst687SWAqbOVqe5B72mo3JOuXU6aO8OPwWDAuHI=
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr66472767f8f.6.1795990955122;
        Sun, 29 Nov 2026 14:22:35 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm59213157f8f.30.2026.11.29.14.22.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 14:22:34 -0800 (PST)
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
 boundary=3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 23:22:30 +0100
Message-Id: <DN81NODDHO4S.UOA1QW8CH6AQ@gmail.com>
Subject: Re: [PATCH v3 2/5] vfs: add xflags masks to fileattr API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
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
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-3-koray.fra@gmail.com>
 <CAOQ4uxi_c-8Yu=X2xGow-Z0pnT0z5Qg6ioGg+hJtiz+jVakG8Q@mail.gmail.com>
 <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>
In-Reply-To: <DN80U8EGA94O.3CSQDV5GXEV75@gmail.com>

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8


> diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
> index 9a8de4190133..a5cbec020f16 100644
> --- a/include/linux/fileattr.h
> +++ b/include/linux/fileattr.h
> @@ -64,7 +64,8 @@ struct file_kattr {
>  	/* selectors: */
>  	bool	flags_valid:1;
>  	bool	fsx_valid:1;
> -	bool	has_masks:1;
> +	bool	has_masks:1;	/* struct has valid masks (get, only out) */
My bad, this comment should be only /* struct has valid masks */, since
it should be true when the struct has masks, not only on get.
> +	bool	use_masks:1;	/* equivalent to AT_FILEATTR_MASKS but for in-kernel =
calls (set, only in) */
>  };
> =20
>  int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __u=
ser *ufa);



--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawylpgAKCRDmj22qf5IG
XJ7BAQDo/S+5K5L/ZtrxHQzfeFPlYRREfbbpOAYiHHjqKRmPtAEA+BHoa2iu4SYD
GQj9TCbhCh8CeNW24x8sbsE+At/d6QI=
=byti
-----END PGP SIGNATURE-----

--3949763890f9c2821032fe180842fdafcaafe7a3d81ca709abed5d46c00f--
