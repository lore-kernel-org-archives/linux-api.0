Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342886;
	b=h+LNdkPcFPBd8/szC1XaOqr985jIEkqsdMXZDCL164kProjc5OrpLw/yTEnKerRTPBrk
	 BsYvqw8sb9TBZc8KLO3OuCw8wV6ynIdwmcknDh9cwXVn2XoY+ePuMa/f4IR3t4McEoVYH
	 YS7bkujusIKlUffEz69DJTgnS/JcuFx8RTEHkAt4MzcfBli7/WycqVYDo1pLkmyYQu+A2
	 rdBlAbNowB4h4Ty+QQ3u6kCdeq9KFE4hNHLBsIBFyYuffbbo+EilTJ1CxXxJ3sttMGDKL
	 cGVgLmi2DumgVlFKgPboui18OezmQJ9dFbqsDIb+hVP6pWwcxaZGFm75J2Icc7Z0/lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:X-Mailer:
	 References:In-Reply-To;
	bh=xvLIQjajPr+KoOVi4xorvcXmrJtrJ9CM6fejSu22d64=;
	b=fDaqP5v4CL9N+B42dcrTQlOctwvTUfFBz3HtTgPXcdiJ+rt30PT290TGAflxetII+gFY
	 Xz7LBQ44/UCeoCNqvyyngIr3lTKqZVvObvUmzNm2ddpKVWIlXaZPZWqLnPEgwjn8xD8Q5
	 XS4yu8l0bTkNuZIS42oD/aFXmSczGOIWZeDV7bTh3/rCNJOqURj1SCTx0xuD30+JUz4Vm
	 k9fwgevE2x5NguV7FAq3E7tujc7H5NApir31F74t6UW6Honq3LiLbYTRBHoEui22/Jn+A
	 gImy7izwjEQrZ4DHA3jqNRNdKSE81sNUlg2HDTIt+PgMgLfj6zKKPIW1EVYAteVc7Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8wBb3Ty;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7AC606A32D
	for <linux-api@vger.kernel.org>; Fri,  4 Dec 2026 00:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA7AC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e8wBb3Ty
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6057b333so1461695e9.3
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 16:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342884; x=1796947684; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xvLIQjajPr+KoOVi4xorvcXmrJtrJ9CM6fejSu22d64=;
        b=e8wBb3Tym3Y4sbR084I6d+nsxh1HIweWLgG21AJxIpl/s2BjcwvoGFuGMQR9rSXeY3
         iNJ0d6nuj6aF9vTgxOgm61sVqharg4N/99e4+Reqq4EO8mjhf7Atpbmh0Lkx4YA7yZjH
         b+tDh8pjrPyq807dizUcUmMIAJKTpSn0ZBcoNtfcFU1oKpsAWrx0NZWwhdk6B0ZYhmEE
         jJYs7uhOCPnjMSyNIQOKDAH9MA3hAoa7/b8/BKwEKX71wpU+aoAX96yPUa71S7F7Glje
         VcXH87TwnNeV/zq0ms3yVYn9Ir+H3qtwfjaDQmnlCcsGv7ukdJUxO8xVSTHuA6MIrLVj
         BOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342884; x=1796947684;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xvLIQjajPr+KoOVi4xorvcXmrJtrJ9CM6fejSu22d64=;
        b=kjD0AGqsI9jQf3FW9ENwNDgAkMCYRjHy66kXlWw2Ys/SoLjbdh4JOPu+uQjLRhgKi7
         hg5loHJKBXTwq/+hp4VvWe+t3kwzzN6Xl6VUAytONyTh0lc5ciOZGdrTUMLNjfH+wN5q
         DAh8TuRFJD2Z4ItrB7eJ5nWoJj/gWB72W0bQAyku6cESbOBDJzY1V788D03uxYQ8C5Lh
         ejYB12qNWjFt+JF06xh99cSB8KT8mAWrDwE2nvOkIeU/AZRGgRG9229veheTbPdr+1Sy
         DJQvZsNprB1p9lMzoENYh/rwuWasNhjf7PTE08p+0fgeDvd3sXtLGRDKFaU3KBdAylzE
         9CyQ==
X-Forwarded-Encrypted: i=1; AL+hErEOdOwDA5aKU2p0g68kA84mCRpCrQiW57NMudN5TIxER2BddYN70qc5iLFDhfoaQMxonSdXWAupZZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kdDuVe4o/AyRdl7kebtn3MbvBk4YblihMebN+ZXhmOAfJMMMt
	9xLt9DUZjVO4MTfbrPvM824mYH+mHXcmMf6yjYTSs0CCLVNEPczKWQhL
X-Gm-Gg: AZFdTZdG4E4tMUVAv1Xe4K6miGlTNk31He8oxRvCTbpZxHWAYm5GAJ7BOiMbEmTHD76
	kZL5VKclhU9jIS7NtOofEeAAd4cZxm/RATWuYnLC4J2nOooUXH+EAMyCXUopviwH/LDvuFDsRPi
	WVCZXrt/LAYTGNwQLLChqYThWNqvnG9oEmSBdzXYjpfMat6cjiHg7LQ4cniA/Djs/GBjG7WgOqo
	NUTxzVo4Ut5T8leG1+uR5SniDlzJHzWQ76u5iA91J0ASpN68sIfLF4euPjpBlD5YH8BY/iCDqPj
	N7mf4o6PClvOOAz6yDQczYN4bX9fjGuXPGaMzxJ8HCSAIVLxKE1pbzC/pUY0xTviytOowhdz/la
	GlWNdeLoCVzI8k68zQGE8n3QsTQ+c1JQgdmPqpOs1zn7t2cqupv0h54aLNYlWnd7Q9RpV5VINFj
	SL7TlnF4REB6REZYv3mlJlVx6k+8HFOZY0DSYdKj+EBMvZHuhMLrA4+5AtzHsZOttMdxccxNbxD
	iyJwEFrrjhpBgjec3JWMwD+DuObWD3NE5YcViaAtPmzDYXnHREaQPgJUhzNQrD85b+eVRpTeX/U
	dM4jDWS4X37OW1AyUyaPLmgh2A==
X-Received: by 2002:a05:600c:3547:b0:4bb:7e4e:de69 with SMTP id 5b1f17b1804b1-4bbeb8bbfd7mr4138495e9.20.1796342884228;
        Thu, 03 Dec 2026 16:08:04 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm9436845e9.0.2026.12.03.16.08.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:08:03 -0800 (PST)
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
 boundary=60514c57eff70d94500c183e211aa5ada7f2155d491074df85a5d4329f9c;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 01:07:58 +0100
Message-Id: <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
To: "Amir Goldstein" <amir73il@gmail.com>, "koraynilay"
 <koray.fra@gmail.com>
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
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
From: "koraynilay" <koray.fra@gmail.com>
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
In-Reply-To: <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>

--60514c57eff70d94500c183e211aa5ada7f2155d491074df85a5d4329f9c
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com> =
wrote:
>>
>> On Fri Dec 4, 2026 at 12:29 AM CET, Amir Goldstein wrote:
>> > On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
>> >>
>> >> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
>> >> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
>> >> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmai=
l.com> wrote:
>> >> >>>
>> >> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
>> >> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@g=
mail.com> wrote:
>> >> ...
>> >> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
>> >> >>> >> ++------------------------+--------------------------------+
>> >> >>> >
>> >> >>> > Still very much not happy about this section.
>> >> >>> > How about merging only some of it with with XFLAGS table above
>> >> >>> > For example:
>> >> >>> >
>> >> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode |=
 Flags mode  | Description and Constraints                           |
>> >> >>> > ...
>> >> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Ca=
se-insensitive lookups.                             |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Ca=
se not preserved in directory lookups.              |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | P=
roject ID value flag (VER1).                         |
>> >> >>> >> +|                                |            |        | Upda=
tes require ``init_user_ns``.                     |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Co=
mpressed file flag.                                 |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Enc=
rypted file flag (fscrypt). Read-only.             |
>> >> >>> >> ++--------------------------------+------------+--------+-----=
--------------------------------------------------+
>> >> >>>
>> >> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a colum=
n so we
>> >> >>
>> >> >> Yes.
>> >> >>
>> >> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) a=
nd have
>> >> >>> only 1 table instead of 2?
>> >> >>
>> >> >> One table, yes.
>> >> >> Writing all the flags there like this and their hex values:
>> >> >>
>> >> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
>> >> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
>> >> >>
>> >> >> I think it's just silly and has no place in this doc.
>> >> >
>> >> > Hmm, can you check how it looks? https://koraynilay.neocities.org/v=
fs-masks/fileattr
>> >> > (don't mind the unclear writing in the note above it, I haven't rea=
d it
>> >> > manually yet)
>> >
>> > In my eyes it is ugly, because it looks like a page from a spec, which
>> > is not what
>> > this doc is about, but I can get over it if it means so much to you.
>> >
>> > How exactly is this:
>> >
>> >  | ``NOCOMP``       |   -   | RW  |  ....
>> >  +------------------------+-----+-------+-----------------------------=
--------------------------+
>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>> >
>> > Less informative than your expanded form?
>> >
>> > As a design/overview doc, what is missing to you when you read this?
>>
>> A way to see, at a glance, which flags already got converted to xflags
>> and which not.
>> While I like this because it's informative, thinking about it it would
>> be pretty useful for the
>> > Please document the rule that a filesystem should accept masks on set
>> > only after all of its writable FS_*_FL flags have xflag counterparts,
>> > because FS_IOC_SETFLAGS of a flag without an xflag will fail with
>> > EOPNOTSUPP. Until then, use get_only_masks.
>> part from the first email, so developers can see how many of their flags
>> need to be converted and decide if it's worth the effort or not.
>>
>> This way they don't have to grep around and still not be 100% sure (or
>> they just make their LLM generate a table like this).
>>
>> > As a design/overview doc
>> Personally I don't mind if it's in this exact doc or not, but if not,
>> where would we put it?
>>
>> (I am also totally fine with keeping 1 general table like this
>> >  | ``NOCOMP``       |   -   | RW  |  ....
>> >  +------------------------+-----+-------+-----------------------------=
--------------------------+
>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>> and have the table with only the conversions by itself (like in this
>> patch).)
>>
>
> We are talking past each other.
>
> I didn't mean to remove any INFORMATION that you included in your
> docs, I just proposed a compact format for the same exact
> information that was in two bloated tables inside one compat
> table, so I ask again: what information is missing in the table
> format that I proposed?
>
>> >  | ``NOCOMP``       |   -   | RW  |  ....
>
> is a non converted old flag entry
>
>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>
> is a readonly converted flag
>
>> >   | ``BTIME``          | MRW | -  | Birth time.
>
> a masks only flag
>
> What information does it not describe that you want another table or more
> columns to describe?

Ah, I'm sorry, yeah I understand now, that makes sense.
Basically it's "concept" "xflag support" "flag support" and if someone
wants to see the actual macros they can just grep the concept string and
find both, right?

Thanks,
koraynilay

> Thanks,
> Amir.



--60514c57eff70d94500c183e211aa5ada7f2155d491074df85a5d4329f9c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxIEXgAKCRDmj22qf5IG
XA/CAP9KxHGBWzO8lIEUpj//6Um7zbWyE4lhZycdT8cflK741gEAvN6YA31xmFoB
MNYI1z2WRnK87DyAv07tS4H84RkxCAY=
=lSOO
-----END PGP SIGNATURE-----

--60514c57eff70d94500c183e211aa5ada7f2155d491074df85a5d4329f9c--
