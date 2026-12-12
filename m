Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093555;
	b=K2+nlDi/gzv/Z6+CCTNG1cYHXa2KWnkx2t1VVYBG6/8cAp2Hk44Xtbr+d9GMO5GuSCYz
	 aGAubhncHQOeyh2iERonqr0bW7s4kipmYMmPgz5d9zbzLqBfJgnPUE2FhTPs1joDZZCos
	 CjdjcXmw+y6neKH9U/jg9GERJLZs+f1/hhx8JUMR887eTG/fDur/y5t6oJfigDcKQAREr
	 tSSFLfdd0Gd3FG/3p+OCYAMraDxw8yYFAEFWlrPj/btMqVS+z/I25uuUb7Yiyp3pxvcGR
	 Gqzh1Ji+jJPA3y35mbBlaJtiLNnWD4yJ5A0+W3ybxn8gftpAOZXOSsBwXlndvKlNlhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
	b=Y+ytVeeoGWCBUhfkHg9dMQW/sskAUOfV8VatswcI+2cewxtVH5a26UwHXY6FdiZOWKa1
	 tToP+HijvX3OlLkyheeCdYTUxdXkm35CAKLZ4rCr5nj5bAS5i9QgHOd2rXUkVXjPUUkY/
	 nKNR87wO4cntMbmV7hSM2euJQwftr1p5MBIlCKjVUDz+LTqJJVzKLyMCFbaBv91EXicpd
	 LGMhhnUJafAKjkQPlIlG6dNtgbMsqrHqRZOUlMg8bV1DOL+BxqknUATVdBcgtmVAQUkfw
	 NbkYBNzKAfHJlvbHp6PbR/s5/y5fj2juD/8UiriOQrdg+3NQYNBCx0JBBN0AX2Oc/cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0A5B606A32E
	for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 16:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0A5B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=la+ZZYwS
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1f1so1352282a12.1
        for <linux-api@vger.kernel.org>; Sat, 12 Dec 2026 08:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797093553; cv=none;
        d=google.com; s=arc-20260327;
        b=LmJTFiNn4le+QLOby7mAlP5lrPCUxJOQ7vaEZoukXHqnqr4PMe7PKnNwsyGtBDQ5HP
         TRQ88EKRSvgiRYaxkjxcMSLD8b1ZIeVdCrhTITknhHAVag0+vF3AXJ5cNZccCmVXHAXO
         jJxGLX4WOA5x2AipGeVEFDZ0luc7hLAgTvbKqievVn5zD08RClRbelnJu9vDzUEk/plW
         iB3p8OzVB+ZSN/Pgw494whcHsYqJucTfyi5kFKb5hj0XVt/4w5SB3VEN2SQsDqiPH8cB
         FyjnSHvHNscFIruxoTdLa3MArOCWyxv0b+/IA/jgGbf4VCN2Hw019vSacReWvwXT1PrN
         bhbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        fh=YBXsO9mkngVpQxUoh+hC/8k74O1oStzvTaUF5lbmsSo=;
        b=Q7ouCmElAWB+UQ/VRTsYSIMusYjoUwKyTxadxeDVALVHdmxzOfVwK2g1sE+F7tdQMA
         2GX9qnehOmNxVd5OdL+u1oY4Pv2NuIU5c8rTCdUXRGEg/qmwBhM7OTvcucnwABNhkVQF
         AwMl5qrmHO6FV98H4uRkBEKNXzey+K+UUn53uWFfajRY9a7fRsLs9p/rvr7onj/WubBx
         iuKFuiHlcEQpdmV0ig7HNIRCS2YKgDt7EmoKU9tW8/a4mhLrItEdUaVglGQ+/rd1qcAG
         yt78I2MK/TWiGIebyUvEp1gbsf2sHF6xeqYk4qJOiArnFz5I2qUgUcm6SG6/I4HxGa8F
         fDpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797093553; x=1797698353; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=la+ZZYwSoNSySr6wWppABvj6LMfu4WWn5NnxKjlRM0xQLL+iVTTSDYKVBcMeDXvWBM
         bz3f+BctxMLJk1rXiARz0TRSPlHY9O5xXe9d3vuy6Xs4SWFtICPuidowZ0rwnX/J+r/6
         1TwzykM8osBA9DdDAi6ICUwM9c1rz7P5mTWLe8LSHpt2kPt5FMGaugsO+PrGfoSpX4b0
         zvYJXOnTg6X9bNnSoZr/D60Q2AxmMTfOuy0SMKbVESPx1ZzI44gDwloGwUn9alDgHnpo
         fJ5Tp2YNAKOVPPnLUvxkqVC3V2qIL9T5GjgbAbNoPlC64hlsHU4xV0iuKK1Sl2dRnqru
         ZOMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797093553; x=1797698353;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ADiqp8Q8oIkNq0Y1YBDqpHDNdroN0uhjxO4Lxx+HINc=;
        b=S1rUQMaIzmFmAkmT95oC9/h3gl4j595OLUxvmpNTg2rD74IvRPlymvVg3WdBHTmNDs
         N/MC78WWTUHjnJD1Y5osdOCguo2pB6LIdlUBYRcuuiFqS+VFFq4sHY872+Tzl5zGLXmB
         MqytdAYTOdoPBQsT9a3QsMdDVRbWWVdi59zycnMlsqr1qeVkHFq5LV91pkKIiT4ojw+c
         TmzjUWizsxlUgLTtYxIunvnomfnHwQcTqzbGF7GL+L6VFcyRB5O0YKoD+EGdu+h61FoX
         iR4zUap49F+XdAuTyo2lHRcxaK76Ekb9hrte5XiNeFfhYayz9NgOTV7YDI/df9wZpv3M
         2lug==
X-Forwarded-Encrypted: i=1; AL+hErHpcIMEkvLAO7RCedbbkPy/H86yMngcC6Exn6+LGq40XW1e15R3T1RHZZbP5Hw8wQLjed3thacD5t0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiHKx1VY+HeDCzNySZcXj5o1QnlnpXRG7PJ3MLizj51ryeiid5
	+4U4kArZLaAs3cBh9qZuu/AGPTqqav8w1FpAK26G6k5d2fjjGPoo0WVIZVXxpp+4dHC1zVgwKzK
	i8aMFFiFsn2NP0pCartKRvC98qBGQju8=
X-Gm-Gg: AZFdTZf3NYB5QA8NX6J0OevFL1PB6j9jkyjQBw1M+vwtSM/GL89H9PgISN9R7s9rLOL
	DKPdshnIhVV9AdM0reWb+fKVLzgogUH1pSW/aetDqoNWhvqfLCJgWqYcdpWdQr4UW/sNRA/jdQ+
	jmaggdhj99OWYtCP0NQV4jB2mhtMb97RUZNAKHTLZkWRgLlZ/mDen+ETJ+UcQFH+LxwxwKVxqrj
	MdCkd/4oBK8F65L6YggrPPh4becrwF+VC9StdCQE/SZVFKbLzVuGjM03FB+WTisUp4h0T4ysnPt
	UqnJeezWbN3818XyAdX39UNTilUtomMKSQBt4f3saqfvInmE7JtqQ9CLWFuDtGJOrBOnWIoiV52
	NRFF9JdKXFnCbceLwpVW6yQNc7tWLGWlzXg5He3oJQagNYCKy2WLFtw/whPgzS/euYUXAvg==
X-Received: by 2002:a05:6402:90b:b0:6b7:b872:27a0 with SMTP id
 4fb4d7f45d1cf-6c3c58fc3e1mr638174a12.21.1797093552760; Sat, 12 Dec 2026
 08:39:12 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209143951.211723-1-koray.fra@gmail.com> <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
In-Reply-To: <f55ec025-dad7-479c-8fe4-747a298d8906@app.fastmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 12 Dec 2026 17:39:01 +0100
X-Gm-Features: Aa3M54quFMqeV_uvHpb82bOvzbqTD8kjieoRRmgl3VYHZKxMpwonLI9AT0-cEo8
Message-ID: <CAOQ4uxi5Y3_jgt35JiVkAFOEmKnL0e7Q4Z68_tTkZRTdRBDoEQ@mail.gmail.com>
Subject: Re: [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
To: Chuck Lever <cel@kernel.org>
Cc: koraynilay <koray.fra@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>, 
	Hyunchul Lee <hyc.lee@gmail.com>, Paulo Alcantara <pc@manguebit.org>, Jonathan Corbet <corbet@lwn.net>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Miklos Szeredi <miklos@szeredi.hu>, Eric Biggers <ebiggers@kernel.org>, Theodore Tso <tytso@mit.edu>, 
	Jaegeuk Kim <jaegeuk@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J. Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> These posts are getting to be a nuisance.
>
> The size of the change logs above suggest this series is not
> ready to be merged, let alone reviewed.
>
>
> > 2026-12-09 14:39 [PATCH v8 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-08 17:45 [PATCH v7 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-07 23:51 [PATCH v6 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
> > 2026-12-05 14:23 [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API koraynilay
>
> We have a standing policy on linux-nfs@ that states new series
> versions should be posted at least 24 hours after the previous
> version to avoid overloading our reviewers.
>
> Each time your series is posted, it triggers a bunch of LLM
> reviewing agents that consume tokens someone has to pay for.
>

Hi Chuck,

For my part, sorry for not noticing the linux-nfs spam, but for the most
part, I think this is definitely fsdevel material.

I did ask Koray to slow down a bit and do some offline review cycles
with me on github before getting back with v9 to the list.

I do have a request specifically from you though.

I have prepared a cleanup series to sort out some of the mess around
the semantics of the api and the new CASEFOLD xflags [1].

The main point is a change of behavior I wanted to run by you.
Moving FS_XFLAG_CASEFOLD out of FS_XFLAG_RDONLY_MASK
so that ext4 etc could set casefold also via the xflags api.

The fs where CASEFOLD cannot be changed already deal with chattr +F/-F,
and now apply the same rules to the xflags api, so a user trying to set
it may get an error rather than having the flag silently stripped by
the vfs.

Below is the full commit message of this change and a link to the cleanup
series.

Do you see any problem with this change?

Thanks,
Amir.



    fs: make FS_XFLAG_CASEFOLD writable via the xflags APIs

    Commit 3035e4454142 ("fs: Add case sensitivity flags to file_kattr")
    added FS_XFLAG_CASEFOLD as the counterpart of FS_CASEFOLD_FL, but made
    it read-only in FS_IOC_FSSETXATTR and file_setattr(), "keeping the new
    xflags strictly a reporting interface", while FS_CASEFOLD_FL can be
    changed with FS_IOC_SETFLAGS.

    There is no technical reason for that difference.  FS_XFLAG_RDONLY_MASK
    is meant for flags that are read-only on every filesystem.  Whether
    casefold can be changed depends on the filesystem: ext4 and f2fs can
    change it on empty directories, while on other filesystems it reflects
    the volume or mount state.  Those filesystems already accept an
    unchanged FS_CASEFOLD_FL and reject a change, because chattr writes back
    all the flags that it read, and the same applies to an xflags request,
    which the VFS translates to ->flags for them.

    Remove FS_XFLAG_CASEFOLD from FS_XFLAG_RDONLY_MASK and from the flags
    that are kept from the old attributes on an xflags request, so that
    FS_IOC_FSSETXATTR and file_setattr() can change casefold wherever
    FS_IOC_SETFLAGS can, with the same rules.  In the UAPI header, replace
    the block comments of the case handling flags, which say that
    FS_XFLAG_CASEFOLD is read-only, with trailing comments like those of
    the other flags, and mark FS_XFLAG_CASENONPRESERVING as read-only.

    A read-modify-write of the xflags passes the bit back unchanged, so it
    keeps the casefold state as before.  A request that sets or clears the
    bit, which was silently ignored until now, now changes casefold or
    fails with the same error as FS_IOC_SETFLAGS.

Thanks,
Amir.

[1] https://github.com/amir73il/linux/commits/fileattr-fixes
