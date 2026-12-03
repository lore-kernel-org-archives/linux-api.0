Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796341560;
	b=2NE2FIC8u2qkDSF8rH+6khEr0cBUddJTjMBtZZlXxPd87vfLr08eVlWm/BmapN3QPheq
	 /rqDOWKpE12DfxqTUWUZ1aY0ib+pkT8KTJPNzWoFXz8qqZk0vQD5Uk6+JhSEIgtqurN28
	 Okm9xrdU1YAJkUkCKqGTGpTw26yLAFT7XS7Zq4sLEnMqid8cnIPRrE2qqb/lHdOu0PGPA
	 0FLThbzL6StpurlDdPxamyxkarAfuiLmy5vt1vgOtVfuhgvyDVPKaEjK4oOB+pjb7UMHt
	 YiC2E9mn+gNSOzObUTzAq/y+mpwPud/Jsyr1kMXm3lbFOAxWomKxuAGvG5GM+zavrIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
	b=Px0tfE8A23Kq9O7whXpdsRbFT8rpe/digUSImt0kbpNwyQ25zevPr+gKWp+gvfZAZ8Ji
	 zPli1ffDwYrjiA4Xkm2vvSD9+9CKcjPWLoWnXYAFQMR2W3rBCVE9E+c4Nk8rKPBYlvWwo
	 63r9LN+fDu+owoxvx088XawVPROoaiKVcEPNFk1ioMmv3bXkEP5OQ/z9eegAqaeY/InJd
	 atmjs9ItE3RYQAci7zNfIEbod73FNzs751glQhehh8NJwx+a2TqMioIKWw9fC8vM9wkYp
	 ZTxgyPEVa7JuAMcczGx15mvHf/VaA+zXEYvc1uhmDYspjF9va/IqbbsJc7epgXX2L0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pA+j+cC4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E08B6606A334
	for <linux-api@vger.kernel.org>; Thu,  3 Dec 2026 23:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E08B6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pA+j+cC4
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c515369b627so63348266b.1
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 15:45:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796341558; cv=none;
        d=google.com; s=arc-20260327;
        b=A0O6RTboCaAzmcYG9nuIMy0hVEBnzGxAYlR8wS4kTsmlsNy8fH/VlvXzKK3qLjyioV
         XEZX3ZmFg2flkWijpCQXJ+Hf4UvPGQZYoRSbhu6pwFeKsVM+hqQ09pVGNbRsa8mLbLIS
         6OsvhVGCq2lS8LSvTuLzLlWsFNBj5ZW/TEC0nw3lk/+xX6iqEUx8shm/7m9t1fMIn7pw
         jguvRLkPS3IdfqACvaA5pMPuVS+YUzvs4++emvAKU0dIP830xHF9WEp8WC7huaFJbN4X
         5vFktmdFlUvbnZYgMA8CLfDJ7MQVqVebn80eXqHaG2LXiOMmtCzHHCg5P0Pq4hq0CJ2m
         w+bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        fh=AwYABEiHuPUbeJfM+xm8LqmPjPQDml2+2Hli/da/PUs=;
        b=DnuUikHkOiKicWqm+Y7uA9bxct6H6h/pNpPmhdF5+JbVAr7LLBA5HWb8+saPtFQqCz
         UTnhUKFM6fpDfNqT5DeMSbKdr0r1aa5EwnQ3Oaw5frdGkZB9AMwY2qTGDu1fJa47FYJr
         j11Y4HcwPGo8iK0vVTCQKTQCnc5X2t59W6gBT7iA9kwtEbHXuy04YhJZbQt+rKKnmhWy
         q5iL6cnocYo/bm1Uq+FJQZBuVI18AX031mjshlki7HCecNLqkv1AdtdB6FoQj0iaskDA
         J0VDN8WVWP/X+mueC6Kz8suh2Aatw9Olk8zSSpSe+7Ne/N48N4ad8fuY3zeX88iW+2WY
         SCug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796341558; x=1796946358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        b=pA+j+cC4Gpn4j+6FROj5NtdbsO/5/VG1OZ8Yw+9rGzNG1uNl4NcU4Q7swj9USluQbs
         Lor5y7LPQiNeSuvMrWN15ncBVOK3449YeDv7UBb9C/SS1HOlEytUYy94c7IRzVizv9ih
         mxZTPK3d4uI1gbQ1RgwaXF7BR2Eb9dveMPfZXFXkQkXiMMHEvQDKFc+Vx+7G1g9EgJr9
         rEOLQ2YTH38S3JnoHCitLcN5mK4HIJ8zmav3gFNuSR3gUQja64cUUXVJoimeDM3hv5Tr
         047yiqIf73YIx/C3Yd1GSI7VWYNH1CDjFum/46M2t3qPnbnImYlAWufqJO3jr0QNqxvO
         qW2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796341558; x=1796946358;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVPzGc7CaCALOHJ0ZrKI7tBE5uUWRqOrpicyv2COOo0=;
        b=CV019q4prVRChvmCqc6SGGe7TcHmHzJui6UJjdPTHGcmY9VL0jEqipQcRDqsK7pebX
         cYoJ2PknmTf3AlmE35wNGpNhTU+ohbEebq8pFWaiaEkA9rQzDXlYBeSuBr3sasrs7t/4
         odkyjKawVEL3/E0wV/I9SiopSACJ1rTT2sdAq2nLy2UYWKAW2EHRZ6AReMWEjrGkPQWx
         rWhdnnT3KY8p1fFEOmjT9QBu9TD8FEqMRVwAxN0ltlW5pD7ymz0t+oCaiTpZtvw1x9tf
         C4gi0NtugDca4r335jwU3YRhAOKVHgZ4ZgXjZFWsfVxv++zy1w5xkcwP4xAKDgJrg+Di
         tvfQ==
X-Forwarded-Encrypted: i=1; AL+hErHmd1JEH/YLoSyGkxFZtvrpeSW7t4nWL077X8G5liA7uiMs0VtOsEcRRTcca8gPhg5EegZdmnkXxao=@vger.kernel.org
X-Gm-Message-State: APuU4Z+UUpCAvJLFfBNu3DEooPLqvTx7zPG4FqCrayQ6+i6LZxeIxtJV
	9Smcp5cqWwQF8Q5nFcVtT/JXJL1SGHhWJ8IbSd1tSoa3UvqMKlZdSrb5kTZ6eXI5yBzoq+r2plf
	Wc5vSIcsb116TqoxxWoP6akRMDpvWElA=
X-Gm-Gg: AZFdTZftorJBXho5+BCu8ceECJZlEGq5mUiaALVFEtXYp6QmGdMCqqDq6wiFGPC4UOh
	IPYGzXwjaWxfp4jp0eBH//BS3+Zl0bLwH3uAWstu98VHANKHcYse4v46QB19ZCRoM5YcpvbAaaj
	StFteeSRQAASlc69NS6gq0ou9ZIVXvUBGFW3fVMI2W05wNdCWVXdnTsCQj1/1Bi2vUxVeF4FdtU
	gWI6MJB4HzWKPZvRVaKx1iSHqT6JzEKfkWQaLIVQa0T4YTpnXuEhUT3hFKgqcmWaeUNlNpsptvr
	3tJ6GTFd7+rFPMPIlKnoQgFb92gTSYos/JDhWJocphrzDZvXLpzFpNtl9SydkfJ3b1MWvAn3LZ2
	ZhcLAnZiB4bFku3HsP9HcmH7zLNLkqXtxWZLmEDwfyS4Hh7Rj3ZB7eYjW3T07QHu6KLyjAw==
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id
 a640c23a62f3a-c52624d20a6mr12024966b.42.1796341558133; Thu, 03 Dec 2026
 15:45:58 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com> <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
In-Reply-To: <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:45:46 +0100
X-Gm-Features: Aa3M54oh-XtkiZ1_9Zkzi2rBbkLLsuDm--NOTqF8TrfU_sBCQq_9nBJma0TYwFY
Message-ID: <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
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

On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Fri Dec 4, 2026 at 12:29 AM CET, Amir Goldstein wrote:
> > On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com=
> wrote:
> >>
> >> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> >> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> >> >>>
> >> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gm=
ail.com> wrote:
> >> ...
> >> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >> >>> >> ++------------------------+--------------------------------+
> >> >>> >
> >> >>> > Still very much not happy about this section.
> >> >>> > How about merging only some of it with with XFLAGS table above
> >> >>> > For example:
> >> >>> >
> >> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | =
Flags mode  | Description and Constraints                           |
> >> >>> > ...
> >> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Cas=
e-insensitive lookups.                             |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Cas=
e not preserved in directory lookups.              |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Pr=
oject ID value flag (VER1).                         |
> >> >>> >> +|                                |            |        | Updat=
es require ``init_user_ns``.                     |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Com=
pressed file flag.                                 |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encr=
ypted file flag (fscrypt). Read-only.             |
> >> >>> >> ++--------------------------------+------------+--------+------=
-------------------------------------------------+
> >> >>>
> >> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column=
 so we
> >> >>
> >> >> Yes.
> >> >>
> >> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) an=
d have
> >> >>> only 1 table instead of 2?
> >> >>
> >> >> One table, yes.
> >> >> Writing all the flags there like this and their hex values:
> >> >>
> >> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> >> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >> >>
> >> >> I think it's just silly and has no place in this doc.
> >> >
> >> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vf=
s-masks/fileattr
> >> > (don't mind the unclear writing in the note above it, I haven't read=
 it
> >> > manually yet)
> >
> > In my eyes it is ugly, because it looks like a page from a spec, which
> > is not what
> > this doc is about, but I can get over it if it means so much to you.
> >
> > How exactly is this:
> >
> >  | ``NOCOMP``       |   -   | RW  |  ....
> >  +------------------------+-----+-------+------------------------------=
-------------------------+
> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >
> > Less informative than your expanded form?
> >
> > As a design/overview doc, what is missing to you when you read this?
>
> A way to see, at a glance, which flags already got converted to xflags
> and which not.
> While I like this because it's informative, thinking about it it would
> be pretty useful for the
> > Please document the rule that a filesystem should accept masks on set
> > only after all of its writable FS_*_FL flags have xflag counterparts,
> > because FS_IOC_SETFLAGS of a flag without an xflag will fail with
> > EOPNOTSUPP. Until then, use get_only_masks.
> part from the first email, so developers can see how many of their flags
> need to be converted and decide if it's worth the effort or not.
>
> This way they don't have to grep around and still not be 100% sure (or
> they just make their LLM generate a table like this).
>
> > As a design/overview doc
> Personally I don't mind if it's in this exact doc or not, but if not,
> where would we put it?
>
> (I am also totally fine with keeping 1 general table like this
> >  | ``NOCOMP``       |   -   | RW  |  ....
> >  +------------------------+-----+-------+------------------------------=
-------------------------+
> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> and have the table with only the conversions by itself (like in this
> patch).)
>

We are talking past each other.

I didn't mean to remove any INFORMATION that you included in your
docs, I just proposed a compact format for the same exact
information that was in two bloated tables inside one compat
table, so I ask again: what information is missing in the table
format that I proposed?

> >  | ``NOCOMP``       |   -   | RW  |  ....

is a non converted old flag entry

> >   | ``COMPR``          | RO | RW  | Compressed file flag.

is a readonly converted flag

> >   | ``BTIME``          | MRW | -  | Birth time.

a masks only flag

What information does it not describe that you want another table or more
columns to describe?

Thanks,
Amir.
