Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796577347;
	b=cx6xis9WUlur0C9Uu37fs6nlSNsBoQ9AERKkNOPpvUvqLBSuw5lPEgA5JQZSqvyYY6oq
	 GRKD8hJ+LYu8TqO2EDby4YWahMbTlVJ9eyhHAhEUKv1UftYRp2DUiT4GLPGpmwtG83/0l
	 ryZayLYCZZQOwYQ1Pm1NWtk/x5hsBMrr+ek7MWhksfi5imWgAu/va6zqh//0mSKIo9GFx
	 HgZ1gvZd/VdO7aOLFI2s3HPVh8gCjD2n/LuYnUB0XNXtcgysLznrmoyuspZB1xTSvizOV
	 qiCNplvEaqylFRBOhjbr6sBVRNhhuMSk/z8jG1WP2/UNqZjzvhH6NulA0ILSXbzxfpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
	b=5dlxIFqC8YGc3yMD8US5qq1PynlyS7VW3k/kSCoDo/2sFasH7Fx9MIzPPia2bXcZRuxA
	 Xdj5fvIi77oisOdktriNSB5A0/X+msGtqSIwusFO9pSGt0P5S66X5WctyvVQVpQyBG5xv
	 +lFwqF/sp1L7R7aUZpYpEfSnHoPwOEHD40mCheLDlbxTVFTgXu2pvn7Fh/WP1NCm1Y+D4
	 BMpUi7yh4bSzR4v/labnmVtR4tpj0OROu7v5rj6jHX6NbQFnkVM8ouxfMftEGfXvtCy2w
	 7JfAkmD7xZrdSyzYv4fTXzP2bi+dtc6SukaG+vcXHN9f+j1sPfbx6hpxPJnYv468G6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wy+1GQlF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA22606A322
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 17:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA22606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wy+1GQlF
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so3322467a12.1
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 09:15:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796577346; cv=none;
        d=google.com; s=arc-20260327;
        b=J4cJpq6fOqfJTZJrdojG/mMCTivtu0VNg1r92uSANqTUociZQWOjo9Z9hIYGZ42YLq
         fn1WS6GgOShPBH344bEaemtUo5C6/JkAJdECI7J6e5QR8RJ0HhWG1Eo7xGwaDbjCXdHu
         cDQ7baDofWxqzQaLHevn93C65dOIi+gW69sgZSeErAQAxnyjxjAj0OojXiRfMi6wl8+7
         NzEo42lKkvmhPtN5vgv+6Imt9FdSzGcz1E9dRMuK8baHDeHXoTYVaUHggtN6eJrTtyd1
         QghHlm/K40KH0/8RgKFVueiewBIjYyeY3RZzTAfUQrEEM2DIYOTess6BQzFLQ3v9mG+F
         9DHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        fh=gn47Ootf7rz1VsM7s7J7ix6F7htHa60D+z2lJlCQvx0=;
        b=aHjVlkpw2E0UnfDvEXnVTFtQ4QzikjsxptMPj3HfFefcgeDKnIAK307TXN/x3PLj+E
         7MACGd8oyvWynrk5AHU6mxrDXcyoqaGWQhusMv5KKKlyVjZTpHiJ/hPE2encBSC3EvTc
         gpOl0eCsRJcXzqX8d4blHNHtg+2zeoPfCVSZ0FR/xEHzmexbAYPP4gBbcZT/bMI9uQKo
         TDVEJBuxgp2jLdijjL+1mLqRcb0JVLa9ve+R4vo9jZ7nQCYPwGPrHwYbLhpkznu+VMhP
         VDRPJShHJLl2VnP0n3cQ13zt0EidVi0Qbg8wGxrSsyeUFxTI1PMlq5QV8kDTd1JLoQ+I
         EfWg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577346; x=1797182146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        b=Wy+1GQlFtnP22VT06xCrIJhajv0RFSmXHPxSf145uGKpb+3t1bFSW7xxtf2Ys24ZCW
         tXYdm7qEMaGMmeZ50vfYY5n/MxSxqZ3jvtA64s6HvbhIsqgjnJBjIgF7lYTchttxsuUD
         mVupgY2vkhZWF7zNZOLU+6dmF23l/6qZ6Uo1Kq9R3yIBfoUW3t465Q5pzClc86OaOTFO
         +wObEqpnVs3TWmQWcYfwnXtEpHLgxcJxSmR98b6T2epKBP+/ndcO+bIaGygyoTc6FwXi
         NM17CzI8keX1LboCaauT4NCZl7T9r7bCgWTcyH24OKgBQEVUwVsy/beUSk7U0ML8FblO
         JpfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577346; x=1797182146;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JHCpiyWrjcepGYMKrqIIzcS5qHnUalUHGsguWh6fwHY=;
        b=hYAcWT5Ju97fwzoVLj2s2Mp/97/a5EACDYjTa1FKsXDy73i9Lzcm7i+M5+JTSuba70
         X9ByMbIEPKjDPRB7gXN3TVdUwUpPqr9jfJAyZT81MR5yKQG/AwmqTcH5yqMEJB0EYJFE
         dIuAbqKg9rcjw/5y4JtBxtUtNYci+PaiFtDYfa/iZ+M5Gn1VBkbVCx7bivPHyJCjLtDS
         DP6Czh01sPFwGZM7efY0YdyDuikML9W8GsJbD+9wMa5ytfWqrGBCST4E0mh9y99ap7mk
         ExXzxdS2tVEz5eXmuFA4Q+BRzRfRJWrXglU5+xmSviZqvHlrTAwstq1H+YLvvwICKWmM
         6yyg==
X-Forwarded-Encrypted: i=1; AL+hErGmgPp+VE4oUkCbSA5Ppsl5KeN+Kv5hy9CWfHlU57eD4Eiicd9eJtuA7CTvOB/zUxEOrtnVYWtJdfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMn6Rbn8vIeyFGMS2T6ZM9X5f2EICAYpyuk5//Eg8EV8gHzV+g
	2bMd8Vxi3aR9045/ehi1vHcOFpQxmrjlJW7css+ESfisjs5Dx3FtmnAkSA5w5WPL2irPrTit/jX
	GMPI84Hjk1SnJ1oYPi0IXd3DQYJY3D8Y=
X-Gm-Gg: AZFdTZfzL9crKjJ+pND/y9LrZWygyXVC2lWw/bmhtC/LaIKeJnyh8ABlUshiwrChFgB
	XItTjs0MDsNiMb2fxAsHqSojSOV6etfKIK7cxX2KvA7cgbes+xZn3/kr1pZnRrpOl+Pv6jizAIV
	rFdwqP7+sU86+cHCq9523FGy67qHJuVkHEdayABpB87OlVyHWK1AA70V2coYwVeGONbSeVOIRaN
	GgUWzRsNTHul6ZMW7jEk+b5skgXkWTJiHx2gH0WpSHyRwpMUSEps2gbQAUusIPRWEeG4qZJWktf
	28vP/nQ+ucKnMwUAvZ8SnIriuLmP4l6EKqBfLPhvO9KsUazhizom5pXb0QVNuck8beMVq5ega64
	28Wikr/eCoMMAy3r/wiu7wZN+q1bNTAIgkTsPXhGil7jZBM+R4jHbEEYl1rjz+lbzS3NiTg==
X-Received: by 2002:a05:6402:3716:b0:6bb:6a9:b1b7 with SMTP id
 4fb4d7f45d1cf-6bcc0bf952amr3886839a12.6.1796577345348; Sun, 06 Dec 2026
 09:15:45 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <CAOQ4uxjZwCwy+01wVG6M_zStJdqva1NXkePMVkknzzN8h4tWxA@mail.gmail.com>
 <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
In-Reply-To: <DNDPQV97FOG7.P4FYT2OKHQYQ@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 6 Dec 2026 18:15:33 +0100
X-Gm-Features: Aa3M54o9AvVoCNH6cv9_eQwrNDLaeR_gpkq1pr3kezJURnnpBfbsdq_MejYlfAY
Message-ID: <CAOQ4uxhoAFGTdE3TBihYuR7jfLjqAMpZ-4r_jBf8GhoQCQ8F7A@mail.gmail.com>
Subject: Re: [PATCH v5 00/12] Add f*_xflags_{rw,ro}_mask flags to the fileattr API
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

On Sun, Dec 6, 2026 at 3:18=E2=80=AFPM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Sun Dec 6, 2026 at 3:01 PM CET, Amir Goldstein wrote:
> > On Sat, Dec 5, 2026 at 3:24=E2=80=AFPM koraynilay <koray.fra@gmail.com>=
 wrote:
> >>
> >> This is a follow up patch series stemmed from [1] and [2], splitting t=
he
> >> _mask change for the fileattr API into its own separate patch series.
> >>
> >> The series extends the fileattr API with xflags masks by introducing:
> >> - fa_xflags_{rw,ro}_mask fields to struct file_attr
> >> - fsx_xflags_{rw,ro}_mask fields and has_masks / use_masks / get_only_=
masks
> >>   selectors to struct file_kattr
> >> - AT_FILEATTR_MASKS at_flag for file_[gs]etattr()
> >>
> >> These masks have the following semantics:
> >> - rw_mask:
> >>   * for filesystems: advertise which xflags they support changing
> >>   * for userspace: specify which xflags it wants to modify
> >> - ro_mask:
> >>   * for filesystems: advertise which xflags they support only reading
> >>   * for userspace: ignored
> >>
> >> This allows userspace to not have to do a RMW cycle when using the
> >> file_[gs]etattr() syscalls, avoiding possible race conditions and
> >> simplifying their usage.
> >>
> >> The series also introduces the missing FS_XFLAG_PROJID flag so that
> >> programs like chattr can leverage the new mask API. FS_XFLAG_PROJID is
> >> kept out of the legacy FSX_FSXATTR_MASK and defined as part of the new
> >> FSX_FILEATTR_MASK group of xflags that will be used moving forward for
> >> any new xflag (like the one proposed in [2]).
> >>
> >> In addition, FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT are added (as
> >> FS_COMPR_FL and FS_ENCRYPT_FL counterparts) for fs/ntfs, which is
> >> converted to the new mask API as an example. Old programs will also ge=
t
> >> these new flags, which should be fine since xflags were made to be
> >> expandable.
> >>
> >> Documentation/filesystems/fileattr.rst explains how this API can be us=
ed
> >> by both userspace and filesystems along with the various semantics (it
> >> doesn't go into *too much* detail though, since that would mean writin=
g
> >> the code itself). The rendered page can be found at [4].
> >>
> >> Please also check the specific patch comments.
> >>
> >> The series has been tested with custom xfstests [3] (generic/816-835,
> >> xfs/611, xfs/673) across NTFS, ext4 (project quotas), XFS (project
> >> quotas and extent size hints), Btrfs, and F2FS.
> >> Note: these tests were written by gemini and not manually checked,
> >> before sending them upstream (if needed) I'll have to review/rewrite
> >> them manually.
> >
> > v5 has "conditional RVB" from me on all the patches.
> >
> > Good job!
>
> Thanks!
>
> > I think that for v6 it would be good to upgrade this statement and take
> > responsibility for the correctness of the test coverage.
> >
> > Fully reviewed, fully tested series is a good candidate for merging.
> >
> > But also an invitation for more reviewers that arrive late to the party=
 ;)
>
> Yes, I can do that.
>
> >>
> >> IMPORTANT NOTE: there are quite a few bugs with overlayfs
> >> (generic/832-835 above) when using a masks filesystem, I haven't
> >> investigated them deeply yet since I would first need to understand a
> >> lot more how overlayfs works, but the robot's report is in [5].
> >>
> >
> > This comment is (hopefully) stale?
>
> As far as I understand (aka the bot tells me), for the bugs reported in
> https://koraynilay.neocities.org/vfs-masks/overlayfs-fileattr-bugs:
>
> Bug 1, 2, 4 and 5 reverse direction are fixed.
> But 3 and 5 forward direction are still present.
> ("only the mixed-layer copy-up edge case generic/835 remains until
> overlayfs gets full mask support.")
>
> Bug 3 should touch only ovl code, while 5 needs some VFS part too:

See my reply to patch 8. Overlayfs should not report has_masks
for now. that will fix bug 3.

> "So fixing Bug 5 requires a small VFS hook/flag (so stacked filesystems
> defer mask conversion/validation to inner vfs_fileattr_set() after
> copy-up) alongside the overlayfs changes."


As far as I can tell, Bug 5 forward is not a regression and not
specific to masks. It is the same issue as rsync between two different
filesystems: attributes that the target filesystem does not support
cannot be preserved.

Later on, overlayfs could do better with masks, by advertising as
writable only the attributes that can be set on the upper filesystem,
but that would be an overlayfs improvement, not a VFS fix.

I don't know if we should be adding this test, but since it is not
a regression, it would not block this patch set.

Thanks,
Amir.
