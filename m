Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348100;
	b=x+DHbHBI0hW9qFdq2iNODf6vga1Jrp480I+MvZxyEEzMdarKRszO2Aeqw9eoWDGqzEMU
	 0FEgP/m0hyChX57jeCYOmYpeBJWTFZ5WnOh6cDvcgE0pN+ftnYDKpT+6XeNbY+iX7BJnV
	 7CYOKLRrqowtKonU5sF/yHW27+LGTwitkVH5W+Z6MAZ+gfzMV45sktTeo6FewxvjM2jsQ
	 eSxaNgkOM+Uc64X8VTqcs5TSXU7hLrxjwlETSSGUNC+VvTeEi13untXeUPHenavfwgUW4
	 NFvONYFghwBsaYm3F1grjgiINshl2VkkstmsdKCthg2FDoq4RmDccrK5xEunxCvp6dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bmgbgpPQ5cVA1KqRgQkbChd44AKCzrnga+dJ2qSS4is=;
	b=RCmoTxz9dwm/wy8twwc1Nr+1gJwmMvkGBYjCh3wrT6qPfMaBaburcTgfPoIqrrAOF3hB
	 Bg+eMdcns0GfEYvkwzI64RYh4qkTA1ExgJZjvbuu4TVxGGp1ar9coW0LYZokuU4VUQeIF
	 W0XkZ3JgU4qIhBHYspVsIqByVYcSwe/g/X/hnyQkEcdVlSo42UElJhro+cwE3/ETAW68R
	 AH2qwQM6plgUZenyzMczfh+wZoUiJARJaAG8CCa56Rp41+shq6m6xcII+zU1WVtDHKPn4
	 94hEc7ONIqz/MXN/XaXu0sa6YipSKzSxrppdBO3wNBtr72OixX/LcaOjS7mGvXcgnOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--gnoack.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aitVIF4q;
	arc=none smtp.remote-ip=209.85.218.70
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF6C606A327
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 15:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF6C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--gnoack.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aitVIF4q
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c56131d881eso89829866b.0
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 07:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797348098; x=1797952898; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bmgbgpPQ5cVA1KqRgQkbChd44AKCzrnga+dJ2qSS4is=;
        b=aitVIF4qOuKPiI1nIsSWqHOJvw4DMEgj7IGoTczrvznxf1yD2CayW+tr+lW4xtNSc9
         Ksn6YokfliD3stGDJSo/knmomMiOZot5RuyDSEQHQPbhDa1FkqXY9QxrcgPFA8P3aePg
         YXGneqrUgmwi/9FO6NG3q+0izEbi8OWUkgfAGASKx75cPQyygYJ7nzmhBM/D25ZvP2ln
         qKerpPxG56eyTgQfucoRTXgvrK71VikyRdEeo4hRiS++KYW1p3azi5JX61WSAmSkP3jq
         zr0X9OqK/f57oR/t6axrdOMVJTVcr/SoZnyBfBGw48O2VnlGbGkdGVWvf9+JoWxOmEy9
         1KZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348098; x=1797952898;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bmgbgpPQ5cVA1KqRgQkbChd44AKCzrnga+dJ2qSS4is=;
        b=Oef1Sh506UjvjynaAYFpx8w3NJcZqTih3TuoxoYenT7q7Z3dsMAyQESpJJlhjaTJcn
         HuUWfMF2hxJgFm/xgJO/ERylnJ/Y1YSjq7ugI3WCNUkXnu2XixfTyNVJfIcCILjPV4pk
         E/9yp0/Tk0AH0zhANLIgDM1O0VCPX27bzNn2u+XU2mOGofl2BSbIdpYIU/dKF42D5s0u
         ORCBfpXWphl9z8WAdWsPeZWo7LT6wSupzB19FMsVkL208xqoEtwTK1RkHCr5ei8ioH6R
         CQFjcWy0r4cBgrSKVzR2yBqUz8tdsjYCB0t/8rEwC5bifv+UP0MaAuZbAf7hPmXalsBL
         foLA==
X-Forwarded-Encrypted: i=1; AL+hErF4zi5qm2P8EnU4edEyU4HGUsrC3NDlgipHmC+H6CIxvg7DKTj4+56FkZ3S/LPH+PkpW4h3xMAZoMA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+HHWv/+4KAmwJ+sGdd9YK6k1dYVr1cglN22V/tjWDvKhMQp15E
	hXoMy2oYYs70Mev+fB+97hJfOjUz6RV+AWULziHSvxgyunoFltZmKC+jdEm1L83+Ims6qPEMl6O
	DKA8E6A==
X-Received: from wrri6.prod.google.com ([2002:adf:fc06:0:b0:4a3:6d62:8107])
 (user=gnoack job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:5190:b0:c55:a097:ae23
 with SMTP id a640c23a62f3a-c564b7c6002mr240438566b.15.1797348097160; Tue, 15
 Dec 2026 07:21:37 -0800 (PST)
Date: Tue, 15 Dec 2026 16:21:34 +0100
In-Reply-To: <20261214-b4-ofd-seals-v1-5-568b92b95aa7@bacik.io>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io> <20261214-b4-ofd-seals-v1-5-568b92b95aa7@bacik.io>
Message-ID: <ayFa_gNSr8VDK6lt@google.com>
Subject: Re: [PATCH RFC 05/13] fs: add F_OFD_SEAL_IOCTL
From: "=?utf-8?Q?G=C3=BCnther?= Noack" <gnoack@google.com>
To: Josef Bacik <josef@bacik.io>
Cc: Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>, Kees Cook <kees@kernel.org>, 
	Andy Lutomirski <luto@kernel.org>, "=?utf-8?Q?Micka=C3=ABl_Sala=C3=BCn?=" <mic@digikod.net>, Jens Axboe <axboe@kernel.dk>, 
	Eric Dumazet <edumazet@kernel.org>, Kuniyuki Iwashima <kuniyu@google.com>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Jakub Kicinski <kuba@kernel.org>, Simon Horman <horms@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-security-module@vger.kernel.org, netdev@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 02:37:50PM -0500, Josef Bacik wrote:
> A task that's only supposed to read and write a file can also use it for
> all the ioctls that the driver has, for example to reconfigure a tap
> device.
>=20
> Add F_OFD_SEAL_IOCTL, which makes ioctl() fail with EPERM before the file
> system or the driver sees it.  IORING_OP_URING_CMD fails as well, except
> for sockets, where it's for socket calls.
>=20
> Only a few ioctls that don't do any harm still work, such as FIONBIO,
> FIONREAD and those that isatty() needs.  Some drivers just look at the
> number of an ioctl, so FIONREAD and the tty ones could mean something els=
e
> to them.  So only let these through to files that are known to have them,
> and add file_is_tty() for that.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  drivers/tty/tty_io.c           | 12 ++++++++
>  fs/ioctl.c                     | 52 ++++++++++++++++++++++++++++++++++
>  fs/ofd_seals.c                 |  3 +-
>  include/linux/tty.h            |  3 ++
>  include/uapi/linux/ofd_seals.h |  2 ++
>  io_uring/uring_cmd.c           |  6 ++++
>  6 files changed, 77 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/tty/tty_io.c b/drivers/tty/tty_io.c
> index 150052f6d9dbf..fc16d9f8fa10e 100644
> --- a/drivers/tty/tty_io.c
> +++ b/drivers/tty/tty_io.c
> @@ -739,6 +739,18 @@ int tty_hung_up_p(struct file *filp)
>  }
>  EXPORT_SYMBOL(tty_hung_up_p);
> =20
> +/**
> + * file_is_tty - is an open file a tty?
> + * @filp: the open file
> + *
> + * Return: true if @filp is a tty, even if it was hung up
> + */
> +bool file_is_tty(const struct file *filp)
> +{
> +	return filp->f_op->unlocked_ioctl =3D=3D tty_ioctl ||
> +	       filp->f_op =3D=3D &hung_up_tty_fops;
> +}
> +
>  void __stop_tty(struct tty_struct *tty)
>  {
>  	if (tty->flow.stopped)
> diff --git a/fs/ioctl.c b/fs/ioctl.c
> index b3a9eee7f1d73..95b29f8e41a0f 100644
> --- a/fs/ioctl.c
> +++ b/fs/ioctl.c
> @@ -24,6 +24,8 @@
>  #include <linux/fscrypt.h>
>  #include <linux/fileattr.h>
>  #include <linux/ofd_seals.h>
> +#include <linux/termios.h>
> +#include <linux/tty.h>
> =20
>  #include "internal.h"
> =20
> @@ -590,6 +592,48 @@ static int do_vfs_ioctl(struct file *filp, unsigned =
int fd,
>  	return -ENOIOCTLCMD;
>  }
> =20
> +/*
> + * F_OFD_SEAL_IOCTL only allows what is known to be harmless, so that it=
 also
> + * covers the commands that somebody adds later.
> + */
> +static int ioctl_sealed(const struct file *filp, unsigned int cmd)
> +{
> +	const struct inode *inode;
> +
> +	if (!file_sealed(filp, F_OFD_SEAL_IOCTL))
> +		return 0;
> +
> +	switch (cmd) {
> +	case FIOCLEX:
> +	case FIONCLEX:
> +	case FIONBIO:
> +	case FIOQSIZE:
> +	case FIGETBSZ:
> +	case FS_IOC_FIEMAP:
> +		return 0;
> +	/*
> +	 * Some drivers only look at the number of a command, so the rest is
> +	 * only for files that are known to mean the same thing by it.
> +	 */
> +	case FIONREAD:
> +		inode =3D file_inode(filp);
> +		if ((S_ISREG(inode->i_mode) && !IS_ANON_FILE(inode)) ||
> +		    S_ISFIFO(inode->i_mode) || S_ISSOCK(inode->i_mode) ||
> +		    file_is_tty(filp))
> +			return 0;
> +		return -EPERM;
> +	/* isatty() and the window size */
> +	case TCGETS:
> +#ifdef TCGETS2
> +	case TCGETS2:
> +#endif
> +	case TIOCGWINSZ:
> +		return file_is_tty(filp) ? 0 : -ENOTTY;
> +	default:
> +		return -EPERM;
> +	}
> +}

FYI we are solving a similar allow-listing issue for IOCTLs in Landlock as =
well,
where we allow "harmless" IOCTLs: See documentation for
LANDLOCK_ACCESS_FS_IOCTL_DEV at
https://docs.kernel.org/userspace-api/landlock.html#filesystem-flags.

=E2=80=94G=C3=BCnther
