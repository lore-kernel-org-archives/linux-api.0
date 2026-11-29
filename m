Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920461;
	b=QjF0DvGny2BhGkk8pkyisMoSlI59Gvm2QOmAAvFvIKEtCpLOzRTB2wkgvIezq0WhtOKI
	 K6MXwMqZ42J1cb5fE+YwXQ7po1JfmwhgcuQLslXXHX8DhwWymUR5pOnqwLm2LOVpwo6nr
	 n0kPFweTRYL8mmPd01eBKpiPYXiEcANWBs2otrv5LSS0Uw3xAoVR9o45Lh2WMJxabed1z
	 uvzyECq2SO2xmzEgT7bprF7JXi1YVz+e5TbQ9XG/JHE+Y8rFRr01OJCYK/LC70PgSrnLn
	 Gk6RkLsUp+xiRn2cCfHLMf7TFHzbOytOEbNjGffrnkg4FirWEC8Snb569JMY2vJnsuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:
	 References:In-Reply-To;
	bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
	b=o+CQtzaAxTBCRSKdEcC2C7apCcSsxPZQ/G5W5OSyYGGnXj7R1OUEMVJU+w1u53l69e5d
	 +B++Vt9j1hqQYnUZAnuD2Y8oh/v2QCHAIhtP4D9QoYu82RXkQq9mHXzN60z008v/Bzag7
	 xLm1zRpnHmdj0xZRbHasm5x+1vuL3DqkgDeAXPfqBGjm8DiNCbt7PuwgZrq3auskfhqCz
	 6T9Qot6M+lvaZar2W1zoIJxpW9f5SpPGjc2xR+08j6LGm/+w7bn94Z30ChgBm4cuhwcV3
	 +HWS+oFQPtZDPVZ/YMRQQHXl+NuOsE3r5DsKMhGd4RyMr9T0E4fo+ZJBGh+/uLbDFGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="td3/sl7A";
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B77606A329
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 02:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B77606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=td3/sl7A
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso44501f8f.3
        for <linux-api@vger.kernel.org>; Sat, 28 Nov 2026 18:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795920459; x=1796525259; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=td3/sl7A+WXuvoEEo3h2Z9rc6FUdbuWy0Ivlw2vEzRaO7nupoRNHidLn23X0Jx/IyX
         dAyrka2FGwvYNYJQLyzdeL9/vUr6f98tPF8fsCcwR7iuJoFfJHldLROzB94/CDglD1Wa
         MSx6XCK2UHna/xJVwHUG/YbJY9qKXJXiIX+qBzc+gPkrSBxvt/cjPpijFYK1sFXB7KqP
         5GKNjtsIi2XpeqXNWZyukNIscIVYzxQHgDZ8k/Gag/BFS4bk9HX3glHC0fu+MC9JZ171
         jm9crWQfiRn+ults2Jo8ZWSUhdaQ/91LFzm9iEIEZnhmaPz9eRUmzoX3OgiIxDQao6Tj
         Bocw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795920459; x=1796525259;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Msa9y+Lnurq8s3XHO9Afqc1ZAea1R/WIFQ63LMjBK/g=;
        b=dUVTOSAiOTXmVkz5EL92ayeElFy0YXhWtH7PY5KdapPK7Ebck2JLYpNUIk3WAwwL39
         WENjZmjSoXX9ULPjXWHiiv6/6SCa53f527ZGWcJXrZPtU7+AQAIweM0Svdx/3QybHqWZ
         3qBN0HO7srTeb6EfnRT5yPm0mk/PX3CiZnotk7xeqxQezRzW5wg2aMcox0MCzwy2n2hU
         UNekyvWgIL1G+kHddVAVM0diUd7pYP/ErExXy4wm+dPwhb2c3h6ox8q06YYQ8Lj3z9mJ
         sgT4yLO9aL2wnsQEhUy5uL5faXbWKT+tHcuqigGz1j5v7xP8Q2hvoVYg2BUIx1AL/a0j
         KU3A==
X-Forwarded-Encrypted: i=1; AL+hErEWxNtHMjBYSCcPIw2utEkhbhg25Lm3Ds/v8E/ENpgfJW1lYIUXf5lVLZ7mX/IGWWSTZwMXzdIem0g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wE9lsJ+wbWw1p6AR8FGmcZbj/vcwZ1rr+GFQiO1p97MBlWuyx
	Qoo+1A51VVmRqrcAaKI+/+ni/01ZwApARKaPFWCsxGSYDMd2MFpBixHY
X-Gm-Gg: AZFdTZerpaQFyiVXpvFTZP4WHEO+7FeUX1AIPsX7mF6TE1xPvfl2/BVbsmPNkkAp7BX
	/JuoJMg7A8yaNKZEAY4IrkSJo14A18sN6Ps48rxLAU+JtsQBMbr2e09IpagWhypeAL4f0P/EKI7
	jRGe/U/QiPKAZXjH2xch+AI62sHAV1QhEE7N3UZYvi2GwjLDAotYP0ULCNsxtGh5u/7NK+uaRQa
	UBEYjLeogCPXytLs5pIOAfJ5P5FJbt4BWQsnYblIb/WypXlyzh/29OXjA9YLM+8n8LBaa0zuE/0
	KQpN12IVI7qPysL1s3Fe2xqWJ8FrPQUHl/fD8fvUvuMM3OHfvXfAD2R0LDxBWb6E7tmjCK70kl2
	E48urvxVa8c2nRXY7GNhI/bB+DssTg+Mqu9st56dvR510hEElhlRabvuIutWk+LaUDzNFKrnUZY
	pGoAQBapHtW5FOtjR9ioWtV2u3eJ6fb6OM4w/eSHOWI3spnFqBMNWuraYcUPOYUmUp+L5KKqja3
	BCJXBGx4qOUeYIZW4qTXS0YgcfXmIP22uWIFeGdJ9Ze2LyZCC3Ocuf8tH/+Mp2Ts0slwsJoCeIG
	gAszYk68M1PMcXgk1REhCmhs8qkKXv0IGxJlTzhIFmDyLSDpz1sU4nIFlfAYlj5fRyvSHU6efrn
	BvbY=
X-Received: by 2002:a05:6000:188b:b0:4af:e519:cce8 with SMTP id ffacd0b85a97d-4afe519cf4fmr48254184f8f.34.1795920459360;
        Sat, 28 Nov 2026 18:47:39 -0800 (PST)
Received: from localhost (93-38-122-106.ip70.fastwebnet.it. [93.38.122.106])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm64385658f8f.14.2026.11.28.18.47.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 18:47:38 -0800 (PST)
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
 boundary=2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Sun, 29 Nov 2026 03:47:30 +0100
Message-Id: <DN7CO169EDVY.1EYSF07L5VNGK@gmail.com>
Subject: Re: [PATCH v3 0/5] Add f*_xflags_{rw,ro}_mask flags to the fileattr
 API
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Namjae Jeon"
 <linkinjeon@kernel.org>, "Hyunchul Lee" <hyc.lee@gmail.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Eric Biggers" <ebiggers@kernel.org>, "Theodore Y
 . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim" <jaegeuk@kernel.org>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Christian Brauner" <brauner@kernel.org>
Cc: "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Chuck Lever" <cel@kernel.org>, "Jeff Layton"
 <jlayton@kernel.org>, "Jan Kara" <jack@suse.cz>, "Alexander Aring"
 <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, "Andrey
 Albershteyn" <aalbersh@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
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
In-Reply-To: <20261129024233.2361718-1-koray.fra@gmail.com>

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

...
> [4]: https://koraynilay.neocities.org/linuxdocs/fileattr

And of course I had to forget something.

https://koraynilay.neocities.org/vfs-masks/fileattr
				 ^^^^^^^^^ correct link for [4].

> [5]: https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs
...

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCawuSQgAKCRDmj22qf5IG
XGkRAPsEQIKTw9jQMSOJEVyq+lWPDBymiyIaGRxCy4XCrSCNhAEA6qucYhcj65pp
AV+gigiVTqiLvrc72bQitX3xl08o9AQ=
=/3QR
-----END PGP SIGNATURE-----

--2648e8354ef50a834f504b04ca2401bdf82b4ab542bb085c44555fe89b44--
