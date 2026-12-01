Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128255;
	b=WP1CQ67mMrO79aQPCZO//bvvxiypchhRFd6AmRVQOfKUd+nxsd+HVPIiL53GkRvCn2DF
	 U2/tZg9Kc8xl7mYwhj0aJSp6jeEaWgjQ0DQhEJZZ8vYFCWGXidVhY2bTkIuhY2F8B2N1U
	 TwyV0yr5KyBvCK+zzbEZF6PyCxvT7iifUu6MswNuBSn5hQtaD5WAcvNYZevI+MucvqZBy
	 DZ6q5x/ggM1DJhj+sBN2HiAgDKgVZgRtqGs/KdQkQoHMWGcl1glEn5CVog716t1nrIwob
	 LTu7Rg0Xpre0wI4784+rWe+6EHuUizswTB1h5zwnQRzK8St1DMEK5Vi7582gda3ng4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128255;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=bysfblIXKzpbTemuPD/dHXiZo1tVuzlHxR4QwVi8gR4=;
	b=jhQfsS6RHJnLov8JVE23JJ9qZdaIq+2E84W9rh0kMUC5/TkBqCc/FOMabNV2BKc/5jwd
	 NY6KNk5TeITZRckMd0NR7SdyJChERqsKqZW++4mgNdlOWShkYCRkprx9YJBVSrIjE3yDg
	 nQbdVSQDTWA6ylHduihiJE1GMNnFNLhXKvv//UXPJ16QdKXZUXfzNRlY1IwsKJGTYsfss
	 s+LtuPNeIBQgmhIkazTyyH/Feoxi3SvUfbP/abrjH71x5ncnf0Set+aNE+y9h5/X+oySS
	 2RO+1jXvXtBs2zNSue22+dtfmqHuVOIPs+YJfAkEQPCJcZEFwykBoMtJTQUz56qTU9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUBkc6ij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30BF7606A32C;
	Tue,  1 Dec 2026 12:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUBkc6ij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 757DE1F00898;
	Tue,  1 Dec 2026 12:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796128255;
	bh=bysfblIXKzpbTemuPD/dHXiZo1tVuzlHxR4QwVi8gR4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=dUBkc6ijGgDEHMVeECxeGwDnkbjOqPs2yqmdYYLhHOM+Lh9tCFQDb1KK7go01+qrR
	 s+bUFGwQo3T+ASvSOH0cjCtJxeaca+2++zpGwfuuzZ99V2Ppmj/YnxuIDl/HPl/eyY
	 UmyjaSg05F1RzJs9M11HF3dB+wawtZ5rWgBkCUQNOs/yVk78/anaWmtuytJZ14o8YD
	 hHwecaFH8Q8hGc5kwgS7wnp4IxqjPtmDvGw1F7AK10bJOB28MlAjAz/Nsnbx4hHzYd
	 /rxGVRpS2QgKhqWv2siw5DZk//cz5KGRgm6IUTQzvvxfMZETeASHJ7Djkzn5wFEG+4
	 6QcxhifuyKOZw==
Date: Tue, 1 Dec 2026 13:30:50 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Niklas =?utf-8?Q?Hamb=C3=BCchen?= <mail@nh2.me>, 
	linux-man@vger.kernel.org, linux-api@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>
Subject: Re: man 2 unshare: UNSHARE_EMPTY_MNTNS
Message-ID: <aw6z_swma_wh6fOa@devuan>
References: <64fb02fd-0ffa-4311-bf21-a3211e9d599e@nh2.me>
 <av-DinDzrAeN_1mU@devuan>
 <20261127-rundlich-geldkassette-farbaufnahme-62856c08c80b@brauner>
 <awl-h1Kdc61JccWC@devuan>
 <20261201-mehrweg-seeufer-kureinrichtung-5ddf3fd1111e@brauner>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jkj7cj2kf4j4tsv7"
Content-Disposition: inline
In-Reply-To: <20261201-mehrweg-seeufer-kureinrichtung-5ddf3fd1111e@brauner>


--jkj7cj2kf4j4tsv7
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Niklas =?utf-8?Q?Hamb=C3=BCchen?= <mail@nh2.me>, 
	linux-man@vger.kernel.org, linux-api@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	Jan Kara <jack@suse.cz>, Alexander Viro <viro@zeniv.linux.org.uk>
Subject: Re: man 2 unshare: UNSHARE_EMPTY_MNTNS
Message-ID: <aw6z_swma_wh6fOa@devuan>
References: <64fb02fd-0ffa-4311-bf21-a3211e9d599e@nh2.me>
 <av-DinDzrAeN_1mU@devuan>
 <20261127-rundlich-geldkassette-farbaufnahme-62856c08c80b@brauner>
 <awl-h1Kdc61JccWC@devuan>
 <20261201-mehrweg-seeufer-kureinrichtung-5ddf3fd1111e@brauner>
MIME-Version: 1.0
In-Reply-To: <20261201-mehrweg-seeufer-kureinrichtung-5ddf3fd1111e@brauner>

Hi Christian,

> Date: 2026-12-01 12:02:18+0100
> From: Christian Brauner <brauner@kernel.org>
>
> On Fri, Nov 27, 2026 at 02:08:04PM +0100, Alejandro Colomar wrote:
> > Would it make sense to create new UNSHARE_* flags for all the existing
> > CLONE_* flags that make sense in unshare(2)?  That would avoid some
> > possible confusion.
>=20
> Sounds ok

Thanks!

> albeit a bit silly since they're just aliases for the same

I'd say s/silly/redundant/.

> bits but it makes unshare(2) read consistently.

Indeed, consistency feels more important than redundancy.
It'll simplify documentation, and reduce chances of making mistakes.
I'll send a patch adding them.


Have a lovely day!
Alex

--=20
<https://www.alejandro-colomar.es>

--jkj7cj2kf4j4tsv7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsOvfoACgkQ64mZXMKQ
wqlfKxAAoJ1Yd0aUhAYnRWlLkREP5ZCb68PbUTE9ub+/Jp/y1uYJ71GaCy5vjHIo
06lboJPfXP1BjbyF20lZY+dNwbB5uHUxcGkc7b0VAfQVpjCZQCOVPGVm7gV4aBgh
r/9HaeisZPihuxgxGFfIACAsYx6SQL+n6o707Vzkxo0oT/9WCMS2BBizf6fCb+FM
+eJoUMogykLRrRxrS0PpyHmAjQ/XH2b1Tt4hPepVkxdfRxOfTplRxqbgDiqkSfu2
RpcPTt82oPPMLDemGXVBDNSGchTLHyIQM6FTw0t0Ila0eq77IU70NR/yKnquSBhE
dL5/B7PVzBCuqp3IC33itnamduVJL5yvtM/cxD9OzrIJKjV6k3PyiVAAd7w7hMrS
7CdwZ7hEqBmZpqLLvsyujf32tzj9DJ4AtXHlmZhk+iBI3+AmE5B6nwXT2O1eiP7j
89GUl43SJHwiPnDI3P4Vei/j50Kry+/GNCWdKgYVRh71wXiO6ET2AdAkL+IPwds0
GV9r650iWB1PjGTelvwv1eHPHB7PjJZL4/4gdzoORtAiOdMqRXm/9OMgf5kvAs5d
3pbCDEU/Lyp6ujeMbIj0Ij3nU9jiZIrTHtGz3kCF5a2cJxCmg52CLd+pOOf0sRAP
nnRCOvYKhw1Qbh1eeK4pQTvY3S+ewMwgpiuIJaDU05YUZq7Blow=
=4naE
-----END PGP SIGNATURE-----

--jkj7cj2kf4j4tsv7--
