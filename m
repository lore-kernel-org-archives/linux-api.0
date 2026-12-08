Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759647;
	b=zADhggyOtRfh6FQF21vPHkYqXO6cZTkP7Ypv1BSxo5tSsf2IKkzEoumpnsDbjRD3kxCM
	 QjglcPXP9Vr7bEliWqn3jTKJCkOWjjzCSmUK3V++nmy+bTXyt4tYQl6RVXqcsQRGwYUsb
	 QXzhbW9vEDigmZaHUHHE5UEXLiAMQmkamSz98xkF/3jNunJFdZsJ0XeVAsedO6w7zNokE
	 RNgeQfci3Isqgbmdz5Fgo+THs4c6T4dzuK2QR4kB1k1/InC8syY6es7Tc0t21ys/O0UwC
	 Ni2rPqubjEmuzPTXJQzNcwhkutXkGgxQ1H0z3K8e9DEAUb63IBtLNmI6G7MmVSI0QSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:
	 References:In-Reply-To;
	bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
	b=yCMDbjuB+MMnTj0y0h7XY2mBK7lNXQwKywCqg2phaRLP7AYOvJd3XmevmQJJ+onSXrRt
	 YcbywyRJJHak7ArYk5LsTqEqRbtw16ugNum+oflwSbI3kDWT8S9RUhoZKcJetfAMxowqH
	 00+IYQQNUjI7hC/M8X7yWfImoKVhGSbH8M+PaDQOYBQYzPVOk9LHqzFISDpG/dGlVQKJ8
	 KtLfSm+/IY4QWUGAIiMa7LpcIOHg+xW0CteuZ7RjF+bk5O4dJaWNjJUo7W5zBH1fSP4yJ
	 UmcLRNM/rn7rT1ffYFS24mc890dcD8fJ1Fw8N5UoroIbcAGi9sc0ZLwmEk/YRbNPoQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7530A606A333
	for <linux-api@vger.kernel.org>; Tue,  8 Dec 2026 19:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7530A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaPRil0N
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb61185057so723485e9.1
        for <linux-api@vger.kernel.org>; Tue, 08 Dec 2026 11:54:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796759646; x=1797364446; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=IaPRil0Ng/YAEvyYllfqek+eCSU70MLzzjPX9fyX556RVRKCQjVmtoYrYDyVEyHjsn
         BVZ4qtryL8xpJn9sGc0EFIwvk5WuGiT0IqeE/+e/bI2IHBDpt9jmDEiRIMa6SFYX4Wql
         Hst6kn/hgouOVo4mPXunW1lLMUC8a+dw/ZeU/UfurHZJpSgWvbesLhlLlV5WfDSgbZpt
         H784DmMvRIPGKJNmeSfqaNec2LFMgpfq987mJLg4JdWyq9W2XdokmkBjFeAZIEkKQ3pm
         CsvR9sWgvW+Q6OZSTZkdYE/pGVyJ2Y4chDu6IVAQHbB87J5+r7Wyj82Cq1pPoO0jm4xV
         fPYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796759646; x=1797364446;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=60Jtr6nVvsFQNpAYD+GdZh1Xcru7cfSDwxnpcfAoyY4=;
        b=0JGZFMYMmEQQvg+nx7rUZev+izPFFUXYpsI8eJVJYCclwAWBxtd/h8itnOW8Z+e2L5
         RlveIG7q5BPz9F53iq16IKmkIaxSwhbgvqVFDyv2k/QogyCaxUdICsHXspWocnzaY4mc
         Bu8xgdoxGVrnklgbuMgrqgLyflv3HYeW5nEMCLmjHI/TuhyVlvSktGzU4k5qAGtsS6oW
         y9jMOijqjjenyg3TlLvv9Fpypr+94lWzw9x6G/ln0MInnaA8NrebHhaDANaXxOAkylm/
         rURq8YuqLySu1xPa9VKAFrjQ2H/QM9uJPqN9iONUhrBVsPok8bZLhRW429LDGzum0Snr
         IWuw==
X-Forwarded-Encrypted: i=1; AL+hErGb9kj5dtbTU00ZWYtYjqn5UGVTX0YZs1Qpea+UtisjgL6bckJzEYIpODoSe2tj78T9el7zzWVrF/o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+P9PDo7oUrrADzcHqfl0E51e5kEZtgg1fb8Wg29mL+YvEMaHC
	8uMoUyRHdMcel7Lm1AcCJjPfkZZq8OtR2q8NRjIMDbUaeLbycv8/oVF4
X-Gm-Gg: AZFdTZcntpUewwi4L5qOzXTCE1hSdry3k2DM6KZso+pWLfs8jeFmLE8k1OqsMter/Vc
	+/fMBYX75xr4lGS4pPqYtbuq6cm8IXTVNoYEUXN8+utmZOcp35XkVhMBvgF1XQKgA2nU67XZ8n0
	o8k5GfDbT+pSSYZgJoyy/5jhTBQTmYQ2LmvOEXW52A+1qfdqqhWtYjiFXDDIIM87s7zlDjMER58
	WH85jefLpOnu7tcyjRDq+8nmo9yNHjQY6CcB1wMpQj1yoVSkfSKm7t89WALmPAZKSbzZSajd6ly
	/Zk8cfAxI6azCHZnNDwnO/KlwhVmAD9Twd0NU39wse2ve1TQqml8LzhROoPeJnpKkiqW0uQBcOM
	AXC7mMhYadig/fSz85F0QnsWJH0ccfMzWM4I/GUcomcD6VuK1I4Of6Y/7aO37gq7qNUSY4oSpC4
	G/kE+KPWyi2H6JEGkWmk3rUs1cYo2MpIsKwjGNGzY48KqSNHCWuR+uhqP20jlCNjnGmItkFes7V
	gzQA2HzfYViE6mC3b3VNwYHh8JU7xMhkLhsvriIYGsLTo4PQxs8GSPhGe21OOpjK0y9/ZD6fQEh
	yYMcoUfCGKG9E9PznbQkGVjIAQ==
X-Received: by 2002:a05:600c:3489:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bc0ecc5628mr7053525e9.2.1796759645540;
        Tue, 08 Dec 2026 11:54:05 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm870728f8f.19.2026.12.08.11.54.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 11:54:04 -0800 (PST)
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
 boundary=2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Tue, 08 Dec 2026 20:54:01 +0100
Message-Id: <DNFM4W2RM276.UN05XYTP6XMG@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Theodore Y .
 Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander Viro"
 <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>,
 "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J
 . Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Amir Goldstein" <amir73il@gmail.com>, "Miklos Szeredi"
 <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?= <pali@kernel.org>, "Lauri
 Gates" <lauri.gates@gmail.com>, "Christoph Hellwig" <hch@infradead.org>,
 "Dave Chinner" <dgc@kernel.org>, <linux-btrfs@vger.kernel.org>,
 <linux-xfs@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <ntfs@lists.linux.dev>,
 <linux-nfs@vger.kernel.org>, <linux-api@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v3 3/5] vfs: add COMPR/ENCRYPT xflags from
 FS_COMPR_FL/FS_ENCRYPT_FL
From: "koraynilay" <koray.fra@gmail.com>
To: "Eric Biggers" <ebiggers@kernel.org>, "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261129024233.2361718-1-koray.fra@gmail.com>
 <20261129024233.2361718-4-koray.fra@gmail.com>
 <20261207213003.GF1010416@google.com>
In-Reply-To: <20261207213003.GF1010416@google.com>

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Mon Dec 7, 2026 at 10:30 PM CET, Eric Biggers wrote:
> On Sun, Nov 29, 2026 at 03:42:31AM +0100, koraynilay wrote:
>> Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT to be used in the vfs
>> _masks API upgrade for fs/ntfs ([1] and newer versions).
>
> Do we really need yet another way to request the same information?  To
> check whether a file is encrypted we already have FS_IOC_GETFLAGS,
> statx(), and FS_IOC_GET_ENCRYPTION_POLICY_EX.
>
> Also, the proposed documentation for FS_XFLAG_ENCRYPT also says it is
> for fscrypt,

Yes, sorry, I missed that detail in the flag table, I'll fix it in v8.

Thanks,
koraynilay

> yet this patchset makes ntfs return it for NTFS encrypted
> files (which are unrelated to fscrypt).  If it is intended to have a
> filesystem-specific meaning then the documentation should say so.


> - Eric



--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxhgWQAKCRDmj22qf5IG
XObXAQC1EML+WkIwRSIwpunYTDXuZGtP61IEuCtVSlgtWrUdRAEAr0ykZyqSbM9m
yXV2fYhSqXGPCMdejOai0l1IFTTvzw0=
=WXzj
-----END PGP SIGNATURE-----

--2ea4b8d13b4ce70997e9547ed147f43c423abc97959476626c2fea22d5c1--
