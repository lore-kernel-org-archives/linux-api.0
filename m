Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070520;
	b=JQ6/5wVUI/rWdSP0dFIxt03tYpnlM07dFvHGZeB0KeXUxg7QeZmViqsaLTE1sTISqJ+W
	 NcquT2ppXumGcVirGqyLFES1uNnag2mdUeC0zKbo95b80n0BWs2EVbn7phdOTPwkQ2tpM
	 1Z4z56PTIRV6XVcWmP951ecqrY6Wej52/3HxW12m/v+lUjnecLTgdI5oGycHY9k5L3Mef
	 DkTLh3Lh1CiEREomUDjG2NgXm00OTBmzVG7ByehECVG9nqQjpFyVTwK9sGgIShBGvtMPa
	 rAM/A35wmLWtl1K2g9XsKkcaNRew2PjZ+ldinUlhj/F3SajTCDsTWxCYnMBHPyvgSPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
	b=sjUC6VwEPBH4sXJL6CSZ8ddeOH7gu92/n9xx7bMWEc20mo2dcFh9mM+SGCUlyV2HwnHr
	 6r+CMYs/ukE7ce7k0gtEMBwBvvQok4NukriqWLwT5cA6NixWnG70K2feGefeH+KHX5LJh
	 bxxUIOpbL57EZ4JKAsHEnPl34MdoVQPwliRfZUd9XGloNXEWZd8xuUYUhXDg+HqXuAPwh
	 2FqromtLO2IxC9rxJvseHyb8xHc8RF0zLN7KNbh6uMaETu95kMGsH8qWGhiCdm9sio8sz
	 phUjbHGOe330cHMkTY9A5JDhbM5dM7xN+snbT93N6bXguDOFNO1ocIksg/RFIFtBd0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewcYUQgU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF31606A32C
	for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 10:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF31606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewcYUQgU
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c55ca0025c1so330520966b.0
        for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 02:15:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797070518; cv=none;
        d=google.com; s=arc-20260327;
        b=sAeujNRMQgy7iv+S58WSRlDcABuzGUQRoORrs1zPckfhoge1HiXiEUwtaY/LSGDY/T
         w0jtf7WfNo3oRLcTp3lUjEhQtLdOq7vTcajylJHaDECej49OphqzZ6wavo7sJ/EVRXY+
         nSl+Lq15qftnsCNvA23ilktvPaEGg2bIdXublMI6CiykyG/YS5tLmxUrtlHrF74ddW8Y
         IqFRe0vkbAjuYdEl5PZOHowGljwkNB5jg5Ky2g2cCZXSifegNYmu6JsZNEb5mV7Pea7X
         MnsBJhh1XVCcKvcXkqez2UvRQ/lJrM34wueTJX4wYksFLp/rD2Be10RHAGim0OjhNrlg
         Lqrw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        fh=wBt+5NYDheRDpPSC1WCY3aedwuWxkNQrILQY9GaJKmM=;
        b=offuYkMAFUTsgq3Da5dRGC0hSn0R69DoD6T5v5xMAdZn+WWWsx48Ts3w2CFAePS2G2
         COBCWUP2S1aY0/c8vAd3JkgNEdevS9Hr/h5AT1x0Q1Ti2E98x4oqTJZ8S2izTO9nPoC9
         i9RmxIlxfe7MxlyG3Rq9VHZSDEmi+wR+4HZ4kynw4U7GDlHrT9xP68wCQLwBhckmWHU0
         BeRkopE3fEroEzDYFyOJmBZb97t29qDb0W+hgWMVJFeTvjdbMutYeaqqpd7BY/VtVHvn
         ykCul67cHfFXXzckT8eONZ8HGTfcwxL/W1PNH278X//HdLaOg5/F46D5lBUryOi7BLeb
         ZnYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070518; x=1797675318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        b=ewcYUQgUE5kkbhqVsphYEh7ggbFpMeICgAGH9O2d/eIDkqGVEJGuZ3p4LzqZ061m/K
         MjO7jnA4Gs9xC95wbYBlMIpr4oNEx9AXkbcAS3QFJRZ7qbJEO3TUpGvhA5XLfKVcgVPx
         HLMsj/c+EUdyYv/ktLIkXwGNaVN//jwNuXoSHcumj6xL2QDnzTJliGK0dYKLK9EVLptd
         r6WwDMAmFvpExSnwGmHwhqwxi8BJtXjsiX7nDo3CBlwTwNp1hjIRJWKhLEsoW4Z9FQCg
         dFetGUwxsgVZFrNO+pELZYbywnltv9NikN9EnAh6vGkIwKnevEDpfcmRTDGCvbu5WHaL
         EzMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070518; x=1797675318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        b=wT2NnT3XQFqSilkTG3wIW+b3RHEmjH5mY7Fd9TRsPsHWz9P/HsVhmL0ORFVo6WjIL9
         5klUsR0/C2ukuPQcYPX04olRZa62mNvtZRpR/YEbqgAj4J6x7XTtoSLh2yetAGViU50z
         ZEXKN+Oa+oOhzUmgeStvGeHQvSm7zi6h4EqBYwiY/8fMpNkYuC0FMRVfebtaJ1cR1vqz
         Zg/v12ucPbChf7wD8p+O8rSM1+kSDCS8JnX4oooiHoU3OwYOQ8yg9VOpFSjHEaCIT8oa
         ZIW5YyTSZ/aGCEPX/VLze0PR63FMn44egfKVwd4WGmhZbw2IMIBw/jTG++Z+d90LooRw
         xxCQ==
X-Forwarded-Encrypted: i=1; AL+hErHXWsBqnAvuDfhQy5JPFc/swqlUiKbl9RTlS4lpxIadldAQHpBcS7733nDbWQ8Q83Hnkue3Z1EGJFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGumQR3EGrHscKNzvuiLGAGx5uT14Um3MGhH8qAvQYPWGeQLHe2
	b1ZQaCMwdb1PDipafQ5+WlBwwzzyyoNhljOOPJ2kW0bLVfXizeQ3t9tsXxQ4dO7rUCqipzESiat
	0CyUzVA2GmwdcdNJK76BPJLTYc1bW2xA=
X-Gm-Gg: AZFdTZfRkA6DWVd/U9lbmb8a0L64ItcFcSSWwoU/4vmW69Mf0Ffyuz2ibxjDaRSHpXf
	j/wTSuOdOerJfs7yieq27raC4csYUvWvQCIiZNVCv4ici1juTAwtiF4VOey6X5lx55IRXfiljCR
	DUmhnJlndheT0B9CnOFc0JNIi3Y7cD/zq2l3ilSCRYvJZlbemIH2ekKeWzfUbROcgH+i5/lQNCj
	cditHrqtPQV3+n1N/T7paB9LYX7tz5xbVnE4UWiFnP7rpMRe8+wHXes1N6Vubvy0jy3bfycceE6
	dhXvTYyq/DC0DCfXv4geWpDjGMs4mq51C+rpVeK6MsY3KcwBBq9LQr53+2GvCJgahLI+oibByb3
	1rX/kO4v9UcVkdLYjechBjmswtI3/FtjOaFGmg7I+sXg4uLkLqPid0SLbeeTI5w97szu2ygZN6X
	XjeEsq/VYOWvB/8AMCtYMpT5U=
X-Received: by 2002:a17:907:c1e:b0:c52:5dca:6417 with SMTP id
 a640c23a62f3a-c55f397ef5cmr35550966b.23.1797070517763; Sat, 12 Dec 2026
 02:15:17 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com> <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sat, 12 Dec 2026 11:15:06 +0100
X-Gm-Features: Aa3M54ozgl9CsULpABh_o-zG2sLuxFCjpsdypqSfTOoIl-OsmUMFqT4V3BJLaMc
Message-ID: <CA+=Fv5R-OmUyHoUZbA9N8qGRTdgGDXr5OoqxPCGp1MR6ktMbMQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/8] uapi: serial: define framed transmit message ioctls
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, "David S. Miller" <davem@davemloft.net>, 
	Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, 
	linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-api@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-alpha@vger.kernel.org, 
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-sh@vger.kernel.org, 
	sparclinux@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi James,

On Thu, Dec 10, 2026 at 8:28=E2=80=AFPM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> Some serial protocols treat an idle interval as an in-band frame
> delimiter. Ordinary writes cannot express an atomic sequence of frames
> with delays measured from physical transmitter completion.
>
> Define ioctls for submitting ordered opaque transmit frames.
> Each transfer has a post-TEMT guard and an optional minimum duration from
> frame start to its completed boundary. A capability ioctl reports the
> supported frame and message limits. SERIAL_MSG_CAP_RS485 indicates that
> the driver can preserve the framed contract with standard Linux RS-485
> mode enabled.
>
> Use aligned 64-bit fields so native and compat tasks share one layout.
> Reserve flag and padding fields for compatible extensions.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  arch/alpha/include/uapi/asm/ioctls.h   |  2 ++
>  arch/mips/include/uapi/asm/ioctls.h    |  2 ++
>  arch/parisc/include/uapi/asm/ioctls.h  |  2 ++
>  arch/powerpc/include/uapi/asm/ioctls.h |  2 ++
>  arch/sh/include/uapi/asm/ioctls.h      |  2 ++
>  arch/sparc/include/uapi/asm/ioctls.h   |  2 ++
>  arch/xtensa/include/uapi/asm/ioctls.h  |  2 ++
>  include/uapi/asm-generic/ioctls.h      |  2 ++
>  include/uapi/linux/serial.h            | 42 ++++++++++++++++++++++++++++=
++++++
>  9 files changed, 58 insertions(+)
>
> diff --git a/arch/alpha/include/uapi/asm/ioctls.h b/arch/alpha/include/ua=
pi/asm/ioctls.h
> index a09d04b49cc6..cb2a003ddff0 100644
> --- a/arch/alpha/include/uapi/asm/ioctls.h
> +++ b/arch/alpha/include/uapi/asm/ioctls.h
> @@ -109,6 +109,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  0x5453
>  #define TIOCSERGWILD   0x5454
> diff --git a/arch/mips/include/uapi/asm/ioctls.h b/arch/mips/include/uapi=
/asm/ioctls.h
> index 16aa8a766aec..9afdc1872f86 100644
> --- a/arch/mips/include/uapi/asm/ioctls.h
> +++ b/arch/mips/include/uapi/asm/ioctls.h
> @@ -95,6 +95,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T',Hi James,

The full v2 series built with Alpha defconfig and booted under QEMU.
A userspace test built against the exported headers from 1/8 checked
both ioctl encodings and the structure layouts. Both ioctls returned
EOPNOTSUPP on the emulated 16550A, as expected, and ordinary serial
output still worked afterward.

For the Alpha UAPI change,

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus 0x44, struct serial_ioc_message_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  /* I hope the range from 0x5480 on is free ... */
>  #define TIOCSCTTY      0x5480          /* become controlling tty */
> diff --git a/arch/parisc/include/uapi/asm/ioctls.h b/arch/parisc/include/=
uapi/asm/ioctls.h
> index 74b4027a4e80..7e6ec9049266 100644
> --- a/arch/parisc/include/uapi/asm/ioctls.h
> +++ b/arch/parisc/include/uapi/asm/ioctls.h
> @@ -64,6 +64,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define FIONCLEX       0x5450  /* these numbers need to be adjusted. */
>  #define FIOCLEX                0x5451
> diff --git a/arch/powerpc/include/uapi/asm/ioctls.h b/arch/powerpc/includ=
e/uapi/asm/ioctls.h
> index b5211e413829..063d65e17bf9 100644
> --- a/arch/powerpc/include/uapi/asm/ioctls.h
> +++ b/arch/powerpc/include/uapi/asm/ioctls.h
> @@ -104,6 +104,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  0x5453
>  #define TIOCSERGWILD   0x5454
> diff --git a/arch/sh/include/uapi/asm/ioctls.h b/arch/sh/include/uapi/asm=
/ioctls.h
> index 11866d4f60e1..483d634d739a 100644
> --- a/arch/sh/include/uapi/asm/ioctls.h
> +++ b/arch/sh/include/uapi/asm/ioctls.h
> @@ -97,6 +97,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  _IO('T', 83) /* 0x5453 */
>  #define TIOCSERGWILD   _IOR('T', 84,  int) /* 0x5454 */
> diff --git a/arch/sparc/include/uapi/asm/ioctls.h b/arch/sparc/include/ua=
pi/asm/ioctls.h
> index a8bbdf9877a4..ff84d0091f23 100644
> --- a/arch/sparc/include/uapi/asm/ioctls.h
> +++ b/arch/sparc/include/uapi/asm/ioctls.h
> @@ -29,6 +29,8 @@
>  #define TIOCSRS485     _IOWR('T', 0x42, struct serial_rs485)
>  #define TIOCGISO7816   _IOR('T', 0x43, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x44, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x45, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x46, struct serial_ioc_messag=
e)
>
>  /* Note that all the ioctls that are not available in Linux have a
>   * double underscore on the front to: a) avoid some programs to
> diff --git a/arch/xtensa/include/uapi/asm/ioctls.h b/arch/xtensa/include/=
uapi/asm/ioctls.h
> index 6d4a87296c95..f491ba1907eb 100644
> --- a/arch/xtensa/include/uapi/asm/ioctls.h
> +++ b/arch/xtensa/include/uapi/asm/ioctls.h
> @@ -109,6 +109,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  _IO('T', 83)
>  #define TIOCSERGWILD   _IOR('T', 84,  int)
> diff --git a/include/uapi/asm-generic/ioctls.h b/include/uapi/asm-generic=
/ioctls.h
> index cdc9f4ca8c27..0e665b5f7ff8 100644
> --- a/include/uapi/asm-generic/ioctls.h
> +++ b/include/uapi/asm-generic/ioctls.h
> @@ -81,6 +81,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define FIONCLEX       0x5450
>  #define FIOCLEX                0x5451
> diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
> index e6f61538fc28..309a91ea73c7 100644
> --- a/include/uapi/linux/serial.h
> +++ b/include/uapi/linux/serial.h
> @@ -187,4 +187,46 @@ struct serial_iso7816 {
>         __u32   reserved[5];
>  };
>
> +/*
> + * Serial framed transmit message interface.
> + *
> + * A transfer describes one complete, opaque frame.  Drivers advertising=
 this
> + * interface guarantee that the frame can be queued to hardware without =
an
> + * additional idle gap between its characters.  Timing values are in
> + * nanoseconds.
> + */
> +/* serial_ioc_message_caps.flags */
> +#define SERIAL_MSG_CAP_RS485   _BITUL(0)
> +
> +struct serial_ioc_transfer {
> +       __aligned_u64   tx_buf;
> +       __u32           len;
> +       __u32           flags;
> +       __aligned_u64   guard_ns;
> +       __aligned_u64   min_interval_ns;
> +       __aligned_u64   reserved[2];
> +};
> +
> +struct serial_ioc_message {
> +       __aligned_u64   flags;
> +       __aligned_u64   transfers;
> +       __u32           transfer_count;
> +       __u32           completed_transfers;
> +       __aligned_u64   completed_bytes;
> +       __aligned_u64   initial_guard_ns;
> +       __aligned_u64   timeout_ns;
> +       __aligned_u64   reserved[4];
> +};
> +
> +struct serial_ioc_message_caps {
> +       __aligned_u64   flags;
> +       __u32           max_transfers;
> +       __u32           max_frame_bytes;
> +       __aligned_u64   max_message_bytes;
> +       __aligned_u64   max_guard_ns;
> +       __aligned_u64   max_interval_ns;
> +       __aligned_u64   max_timeout_ns;
> +       __aligned_u64   reserved[3];
> +};
> +
>  #endif /* _UAPI_LINUX_SERIAL_H */
>
> --
> 2.53.0
>

The full v2 series built with Alpha defconfig and booted under QEMU.
A userspace test built against the exported headers from 1/8 checked
both ioctl encodings and the structure layouts. Both ioctls returned
EOPNOTSUPP on the emulated 16550A, as expected, and ordinary serial
output still worked afterward.

So, for the Alpha UAPI change,

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus
