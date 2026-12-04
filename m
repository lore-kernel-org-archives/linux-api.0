Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796375945;
	b=2RCI3p0HSJAnElbCCuD0aeoh24qD5Qp3jvkxp4ZwfcojGN3fqHF9r3qXeKoQbfIQ9Rds
	 zOed+CO8oKMEg7qNoUZOhwGcXGdLehvd9mR1DOiboAWZnbakWK84R74x4cRMesYI+Ol4I
	 Ogy4zmLKvHta/BqXs+/DVuJZd+sRSswLyRG1SrNYnELrSfIQFWKhEWDCYXeGiBmWtIrUV
	 k/eYhiFCzFMCuAN9him1qh3YUoXVTDTHoMt51ue1P98iBQKnoBjZ767Ed52qM39h6ArEx
	 S/fG2rG1siJtq4uX13POA2t1Ei9smjPIlP5HPKgr9z2GTASzKhAF7xcxxe7koePePGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
	b=T5gAWDWtyc9vo2wM8MYXlNAryGANMWcsub33ieTx74/HGIU2EU9f0oyeom4i7gPrl+0S
	 x4oEqKzfR4ibAOShU2UFm/VgMK/qq48XeYsMxR/Uru3HyaDTvee/KkXOzGLBNJQS5PCUo
	 Cwg/F40Rip7gjF6oXkcyn4tnbFl0oIxJh3GHWYc+2V1gsco6VMa2i0fJn7KULwcgzqwN+
	 pcOb3BACIP7FwyMUFhritYvT39vRl8kGvMJCosb/LN92crBmxAp5UDnr388H7GUcOlIk1
	 H6auVw3owjesAfklu4/eQ09v2le5/8End7rjg1frqT0YneP+K8NtEgIFJFHGqawQ7GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2520E606A33C
	for <linux-api@vger.kernel.org>; Fri,  4 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2520E606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1042518a12.1
        for <linux-api@vger.kernel.org>; Fri, 04 Dec 2026 01:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375943; cv=none;
        d=google.com; s=arc-20260327;
        b=RH/8d7aQq6+VkroQVa/Cey6meLxjmxJUr90A1DDSstz/VKe/CAmmD8hKrlAbs9G0Aj
         SMUBz1+3XjDJFLOGz+Gps+qWOO/6QKNC84G+Idso9rqOIUcaO+HW4drclGuF3TSxrxaw
         E3Mk9qOcaDSdzU+NfonKOpSgrRa8YAE+WhauUtsN+Q9E9apIgYwlf/jrwuH3MgWgJO/c
         2odgYjb36SMpCgLYfqsn1V97u9vdZrBfPh/s+ULqjDkQGeqjKeVhgmwz6Kj48SDkAw9d
         xBxj/NACSqGdrYPQYYUYMSt0aAGNp2DbYuyD+Y+5RpyXq7IFaWX6c5bzPEmOtikv87gR
         +E6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        fh=1GYcruyZ2pke+33rSunIPsigDkxx4yfdn+QHpsIFoI8=;
        b=YMYD6U1ZM/IF1Q3Je6kgfCkRdWs8o9HLKDnuvN6rtqb4wtDZ6nqsHSy3+dA7lby1gE
         uiV3Pc8C0mxtJgFQmDT6/9Vyu6JkMaA4YW/7hvGdvOTTrLtulUCFlWLetCHu9lrrgZNN
         HxiRO47LhcgUIzN6Mpr3e2Q2Y+qUtl1tucwXkVuc8CDcpgNklczDWibwU2YfCPoWgkIm
         JiSU90M76us/hFs/yo+1IjyMdOakAOl3UyLnaLMleOw6ZkPbNBcu04yzy/cuJ3IE/HQg
         5DnFbifXpMOo0r/s9oJ+GeSL/0zrgpfwKw7FNHtNVONnjBDTrVA0+/8sp9PvHsDAdodx
         Y1cA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375943; x=1796980743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=g2UGmHPrL2NV/nC1A+aTMhwmNrTeaC1UIUEXXPGppxxZgwcgPkEMUOb3aebHnpiJ6E
         Ah6aqY8xHjXCAbmgX0X7+wJEIt5GnXZp2tmE9Nr8nvEttVK9Oc9SkD7OMcQcfCwAtt9R
         9Rn8oZZNN8qthtghpg2b1RbsRCySGhYrirptjjzh8p5IOcTg7mTKCTGKaV5FL2EfQsht
         d5ymi1W1LCh6TWZSZWn5F1fPVbALCEd9vqPADrzdvs2HjrdeWencQqezcWbYa8SnJndX
         jt89JK2IUYNS6m6sopUAcZDWB27Grb/dtfxM8xznoasAW7RiFZGXQLnfFtiZ172UuvH9
         KqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375943; x=1796980743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=juwHKLD6oskXmGzn17GDexTJX7j9yWPInOZG03TH0KCQku1/GHOSZJ07n/3cz9Hc4P
         f6jmSY9n+n3UhZ7d7N1LU/xWqCxH7zPSCx1K+bc3KJZcwMkju8Szd0Cw+EzD55Nhqjkt
         n3W9V2tZrsTj/OxHDaYn7XrhIza0Xkyn2LdxVPIUfb1letayxzaMpBDwgibXM3g2FBO3
         RuLCFXYzUNtMEG/27aSEeQWW/ZFy52TvnAaMSyggvnDA9MG14RoQs0KfgcK1xneAfaoR
         1qnHIAqnh54lowldEO9LRqc5DgTFZUINgx5rkwag6nrqVRwRsXfK+fyL6cxgsJCvKJOk
         X9Ow==
X-Forwarded-Encrypted: i=1; AL+hErFFt8+2SNIrd+ZfJOw4iDm7Tny8PQP8BTI5vm+zTYlGuInKYDkpd/GDxlaCk5g9Q9t4T06nMO0Zh2I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2YqJ5MfHm4MPybLBnN9Uj16QPUbxMGlJux8kwIThzFQfuVNCJ
	crHdV2aHPzd7KzDdewXHgzJWWy9ImGcECHs5GMsz//Kjsi58SqK+zN918op1RyJNbsjDm8icZoB
	DbLILPNVw7PVJj8+66d0VYVdWpUhJU54=
X-Gm-Gg: AZFdTZertYpBu+JmKSfFysdjPU8TC7fQrMchCDTWr9p3SeeJRhOKj95gKmsrJ6eg5mM
	Plebo4eUeyJjWU7yMxCDWeMQZTRty4k9FRbXb+hAYV2eTdywh5groFJ+JwY8kP6PXOzrku/S522
	/x9EaLZQY6tFijR05MPvo16rqntbUtJQEPN3X9cEEnLQvwi1ZonxgbelT718Er/LQg6TK9LxOVi
	YWJ7LTq173/Sx00asrK2A+2IJCyfFbh3/4JYISXu8tRTS3WXcqesOWHsnCI0+57E3A3Bs+JoZhg
	84VagUzmXLZyjNeVKf4oH/zO1gVmK/70+4+FXsNgWHKoDjircNKQWj22hyqQVd+5Ojc9b65r2TZ
	6iLQGbgDoZ+ejF3ATz4zDcmQSyhewnW/kZgBDpM1jfs6+eIw1rSb/6dse0cDt7uuNHxdvm2LBcz
	Au5q63aPC5+B6jz0M=
X-Received: by 2002:a05:6402:1f09:b0:6bb:2a86:1a31 with SMTP id
 4fb4d7f45d1cf-6bcc0c4d0damr812737a12.13.1796375943139; Fri, 04 Dec 2026
 01:19:03 -0800 (PST)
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
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com> <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com> <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
In-Reply-To: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 10:18:51 +0100
X-Gm-Features: Aa3M54oG9cD7ZXaSqKq3H0vdKsrSGJldKr5NNkZxC5hXQ5N1LIsJOv_pv39dmzE
Message-ID: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
> ...
> >>
> >> We are talking past each other.
> >>
> >> I didn't mean to remove any INFORMATION that you included in your
> >> docs, I just proposed a compact format for the same exact
> >> information that was in two bloated tables inside one compat
> >> table, so I ask again: what information is missing in the table
> >> format that I proposed?
> >>
> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
> >>
> >> is a non converted old flag entry
> >>
> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >>
> >> is a readonly converted flag
> >>
> >>> >   | ``BTIME``          | MRW | -  | Birth time.
> >>
> >> a masks only flag
> >>
> >> What information does it not describe that you want another table or m=
ore
> >> columns to describe?
> >
> > Ah, I'm sorry, yeah I understand now, that makes sense.
> > Basically it's "concept" "xflag support" "flag support" and if someone
> > wants to see the actual macros they can just grep the concept string an=
d
> > find both, right?
>
> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> What do you think?
>

Awsome!

Things to improve:

1. The order (by bit order) makes no sense.
   I suggest to order similar to your seconds table:
   Start with BOTH, which are likely the most important,
   followed by XFLAGS only, followed by FLAGS only.
   Those are arguably the legacy least important and when
   a legacy flag is converted to an XFLAGS it goes up the
   list because it is obviously important.

2. MRW: Read-write only with masks.
   I know I suggested the name, but now it looks a bit like RMW...
   It would read better as RWM (Read-Write only with Masks)
   and would look better in the legend.
   I am indecisive about the desired internal order in the table for
   XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
   being the last in the BOTH group, this order also happens to
   place PROJID just below PROJINHERIT which is a nice outcome

3. Some flags are implemented by a single filesystem, e.g. most of the
   XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
   ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
   please do that consistently for all single-fs flags, so readers know
   which flags are generic and which are fs-specific.

4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
   attribute and has no place in this table.
   The "Reserved for ext3/ext4" comments in uapi fs.h are historical
   bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
   JOURNAL_DATA are real attributes, describe what they mean.
   EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Thanks,
Amir.
