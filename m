Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466656;
	b=cyEINBV7BbDtRLgdCo4kE41s8hDdFAHWtPlv5lEEkmfl5A391bImPl8GfjkxxzlkO/eV
	 fuo7mF8X5UkTS2gzD8CWl2C/E4Z/zoWsKNlZYwYzTewZucbJnAdSAF+AGHDXamAnGnmQS
	 v1o2kd60x4MO/5GkUWDV3Y0aZv+4nZFjy/tniWLiir46/j3DQsEUUvZWiFj8x4Ho9sjlv
	 3OhcK9Cddju5jVOEKdHWoiCzWAnISnQw4iEDR+NeBm4KfaUSibGSP7SgPPTvOq6CYr5Yd
	 s02zANzRuHCeKpr2PBxLIgcJaaYRF2ZYYfIiob1bbv5Q8xLpvlJbgGW6nIMLizJhHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466656;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gUjFqVRV0DcmRHrASLGB9qVqW+FETwIb/9LwTlQyAf4=;
	b=01vFgxb6lv3LuhnbaoLESM1LeuUccP+wzQjq0euKGdr65jcDLvqSiZWnkyj3Gbis6uUR
	 RLUYE1mt06tG+p8z27vgF3miGfM8Rv6QEUxTKiUckHnLvLBDEh3pabxJuM1vuInbLsfne
	 87tAJQjgwXa7z8OkJFc36sw56yD++j+2s/IODaVucfsT8Gfn7jFwaNUspqbnsjKq2+bMQ
	 ZfwFJwJavWZRrgN+yMKsnzMK/W91Bj7lfKRKXw6OJJAWZX3GkaX5H65twaMpaSqPHUiAq
	 Sf5XKY/IgAeAH2HKAnS7hWZBUWq+NBnb4FMpasSgU7F4SnnJgx9k3Rm+LZLV0YgKUHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGwIqYks;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8F18606A31D;
	Thu, 17 Dec 2026 00:17:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DGwIqYks
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEDDE1F00936;
	Thu, 17 Dec 2026 00:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797466656;
	bh=gUjFqVRV0DcmRHrASLGB9qVqW+FETwIb/9LwTlQyAf4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=DGwIqYks76QvaVwJwgnQZGwRm1oT6YWTEbRUKWLrfVQxJRrz7kIrJAxQP7TkxmDQb
	 aH7S3S/wZ02KsMef7DWDUBvTO1kWwWnTxa4iytLncpW8ECmpLpygLRu+YJzl2q1lSn
	 nw1uq1EsQu0IXc6rqmGCLw2DpX5wZGPrTEL6G8Yuwg14hLd5SRf2yuBfNZjQQW+6Bp
	 SKti1Kk7679ggjHe6IhY6oPiMX1LW7YoiMSM6xDf42PbaddFfd43DNNB4RjOvfI1tc
	 smEEQN1QT/efy4U5pSNAnILxV1m++AZIDNNw7JWr3KdXD5n2d73Cv/KYd6t9zlyaZ3
	 k/jDir3wS7y5g==
Date: Thu, 17 Dec 2026 01:17:32 +0100
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Alejandro Colomar <alx@kernel.org>, 
	linux-api@vger.kernel.org, linux-man@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>
Subject: Re: [RFC v1] include/uapi/linux/sched.h: Add UNSHARE_* flags for
 consistency
Message-ID: <ayMpdvm18OBwi0FQ@devuan>
References: <331f241755a20df4801e3545514c1dbdaaf908ba.1796128105.git.alx@kernel.org>
 <20261214-ankurbeln-quecksilber-intolerant-f70f76f59976@brauner>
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
	protocol="application/pgp-signature"; boundary="63kj7qhqabut2fuq"
Content-Disposition: inline
In-Reply-To: <20261214-ankurbeln-quecksilber-intolerant-f70f76f59976@brauner>


--63kj7qhqabut2fuq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
From: Alejandro Colomar <alx+linux-man@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Alejandro Colomar <alx@kernel.org>, 
	linux-api@vger.kernel.org, linux-man@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>
Subject: Re: [RFC v1] include/uapi/linux/sched.h: Add UNSHARE_* flags for
 consistency
Message-ID: <ayMpdvm18OBwi0FQ@devuan>
References: <331f241755a20df4801e3545514c1dbdaaf908ba.1796128105.git.alx@kernel.org>
 <20261214-ankurbeln-quecksilber-intolerant-f70f76f59976@brauner>
MIME-Version: 1.0
In-Reply-To: <20261214-ankurbeln-quecksilber-intolerant-f70f76f59976@brauner>

Hi Christian,

> Date: 2026-12-14 12:55:14+0100
> From: Christian Brauner <brauner@kernel.org>
>
> On Tue, 01 Dec 2026 13:37:15 +0100, Alejandro Colomar wrote:
> > These are just aliases for the same bits from CLONE_* flags (except for
> > UNSHARE_EMPTY_MNTNS), but they make unshare(2) read consistently, and
> > make it easier to document.
> >=20
> > User-space doesn't need to worry about implementation-details concerning
> > bits shared between system calls.
> >=20
> > [...]
>=20
> Applied to the vfs-7.5.misc branch of the vfs/vfs.git tree.
> Patches in the vfs-7.5.misc branch should appear in linux-next soon.

Thanks!

The unshare(2) manual page mentions CLONE_THREAD, CLONE_SIGHAND, and
CLONE_VM as being ignored in single-threaded mode, and invalid in
multi-threaded mode.  Is this correct?  If so, I assume we don't need
to add UNSHARE_* flags for them (I didn't add them in this patch).
Do you agree?


Have a lovely night!
Alex

>=20
> Please report any outstanding bugs that were missed during review in a
> new review to the original patch series allowing us to drop it.
>=20
> It's encouraged to provide Acked-bys and Reviewed-bys even though the
> patch has now been applied. If possible patch trailers will be updated.
>=20
> Note that commit hashes shown below are subject to change due to rebase,
> trailer updates or similar. If in doubt, please check the listed branch.
>=20
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
> branch: vfs-7.5.misc
>=20
> [1/1] include/uapi/linux/sched.h: Add UNSHARE_* flags for consistency
>       https://git.kernel.org/vfs/vfs/c/bbbd23b32717
>=20
>=20

--=20
<https://www.alejandro-colomar.es>

--63kj7qhqabut2fuq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEES7Jt9u9GbmlWADAi64mZXMKQwqkFAmsjKhwACgkQ64mZXMKQ
wqk3jhAAu9AkyQfb5cLeONISO68vrFuJXT5E2yRT3iyPAaEUOk/0E/4uKkg9UX65
+XFxcy85YbWtgBOvH3qEdIycZQkGPMJM/cKPzxHjqJPTxB5Hvwi6uybdpdCoL2jc
Bk93gtYLyUEU+Q0Obco9QqBq+zeeIrD7uYSu0I2W3krCMlgXUxaFukWezzDkAwEO
uDRLyzan3i6ADbVQcwMYrtcHB5KNofLEUtoVgarMWu9U5G2hwu4NpB6AtInVPUOx
mvoq8hToXYmEb5+SErN6P91kx/Dir6SbzYuplpQ8gTzAlb4M9ise5yYxEIX/8YXb
BT5D9NEmjH6pbTGmGqR3MHWt8IzgvSVYu+Ta4Ee6bUDRZ64ba1TqFfRht3ncnYN0
Ymu51DjqaYwt5eaIu4O45ifFUKHCCMN8et/7HpizGmP4+t+YYu0hfbwGqOPA1Jdj
Sa1MWMfDICDgnF4KqfMFRkx6538LNc/KXFt+sIlEnWYaFWiAHaUFRR9++nE1hMHh
u+wg/X7q1geXeS1CiJsK8XXkNt0lLPNvEzRWSbna9pbySqfkB8vWhOjbhwv1t+RC
sgnhEDonJxFyMy7fc5TtpetWZSspiRom14olZUh/B8EF6FfBBTqOwbC/Al5KJOVC
fL04RbWh8EcqXjeKr1rm+zfvhop9N1aqqzTPzaSvnxlNMnB4Gjg=
=Phk5
-----END PGP SIGNATURE-----

--63kj7qhqabut2fuq--
