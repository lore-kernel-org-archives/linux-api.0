Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452452;
	b=Ho3KXdwp2xgPMn9vFLYORUNJAlxZFkwosadKSOdGqnKanAipU4p4XRwOBTWHDqfFzfHz
	 U6XrAGkMpMuKm1dg5uSVYN0BC/WeHGZ3ai4NHKyM6sEO9mxc24bcOJ1Uj9+xlTDwzEOnE
	 ekBysUNxlp5TSm8NaeBnlPGCNQNreDVlFqS8NKGTXFQ57dkPyXGWhFGOw0v+2q03LtCky
	 Rj4Vto7jJJQnciXpA8qEQVzLzjR5okqs956mlviC43g5wdAm1m/AAYdIhqHFIgbQHRCSv
	 G5XqeRsacyYgDFJ/2jYO5a3akEP/MXCpBVjB3tmT+7tdb9N3r/et0DUVAcVAUejRkjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452452;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=XiYdidOBXeMz6ATsAmWZLsx0k9e6mEpmEME70AQJNEQ=;
	b=pENC9710Gm+v1kipYalu2Yk0dxpZXl9ouh1fBGCCYKyvTt0NGO/Vj3mfcZ6sNZcEcx/+
	 BcpMeNx4rVqwL8ECSeFxSrwaOZ4ImdDG3WiiTAAQGBTMI6KV6FRdFWP1b8ygPPRmp2p6c
	 +E3Y3DIcTxT3eY2No5jLKGWQ3HxrvppA+SNeXWaKK2LLsVVOvRPu8J4c1aexLgudQ40/b
	 lLBGGUdXeBjTfV0bV/1jEPMtpy0bG9DHqcZFlu2hl03rYlrE4OvF2gEKD8nirYJzcDKof
	 ij4E3jFgwe7Jo6K/WzA09epkq3BV/9w/dmZsaCfbhzy5Yp3ugOWs+zPMduF+zGywxXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b="mIfUU+u/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="nwIs/jG2";
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 210C0606A339
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 20:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 210C0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=mIfUU+u/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nwIs/jG2
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 8ED08130067C
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 15:20:48 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:20:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452443; x=1797456043; bh=Xi
	YdidOBXeMz6ATsAmWZLsx0k9e6mEpmEME70AQJNEQ=; b=mIfUU+u/7kw+/F7he+
	8DC0S3yAlhY6u6RGr2ogPV5eosYnUQiark2GFS6HYzB2IdzVc9Je9C9Yt4eOn8ej
	ykynu0HRWkx512NpwSeQCmXlt9+UykPKvs4TtXIngC3UvauZ8b4VoRXoqmH4ag5m
	hmNLVW63zt6Y54zUOzrfS39LGNo9GWqEmD/o51ofOfJ1KjKgGBEPlkCGk3SnjHtE
	AJ4pGezBrFZiRQDB15TZ4c9iBkxh+3KmM/J8wnVX9ZXazMG8MvK6MGBy30kAcAZl
	iUZGVQ8n7efCkXgS5mQBz2JomZtlCRfaPU0lnbsr5yxWZMe9mtI3kPZeJnHVOCHp
	7xQw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452443; x=1797456043; bh=XiYdidOBXeMz6ATsAmWZLsx0k9e6
	mEpmEME70AQJNEQ=; b=nwIs/jG2mYJxaoC9KlCqhin6uWKywtOCUCgrlWR1bmis
	tT+OtW1m9eBSV04jgEoWB0bqimrmFcoIpoweUwSVaSlLgPOColrpcqQqIIn69/L7
	2o7234mnDtTpMv20CWeCUtGxGYToouux05zsjFHh/09N8Z07yF103e8DT5JnjTsq
	25Lu60EKR+KLVOyCCizXyS6+5OURgAJz2px2Zx5fAg4VtQvsDcegT3aYGoSaJNKs
	hgl8nKvsMRRWXd+qC+wzCIWNjplu+v4zvE7eJvQ0vPKuAUB05FdwC2414/c83LGA
	RWdBIzMHhswbGzTp9efOqlbhYk/8zQK5JQlSG50YzA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452443; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ltMWKPucnxBYrdP/eXjVDl6NRxVS2LBFOa31O6zVEt6//DK
	a3RTi/eO8gK+O1bAe3n/udTTXr+/FxCUhHFbLvIx0CjUMPcPZuFwNMqWsggSjolH
	HTtcR1EtxESXo2fC1oILQ+elWS/kF5+Kqr1Fu0NCLvmUcau6sZWPiFahz5BLVIr9
	Q9QJlYXgtAAQ6RvWEGLg6s5oeM0KZynB/T9NfRpxfzlUN6gyAdqaO+XM/w8D3MiT
	hQKowuCYM6Z3g66qajmXTo0C9w0j6ApXNm6zresjMhqMioitQGOCfYE+DGQX6v5g
	mUgo7ETTXF5W8ElTdBL//VBhxt/ijuoiB2yq1Xw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:lSJGwFlWcsaUEA8EUaPP1KfSiEErPFXpGeAnZHvqJB8=:jKrOu3KxrLNRLgt80ZNY3xRhkUxd4eVtNp+HSDcIE9w=;
X-ME-Sender: <xms:mvIia-xFebpznol4cYyyV_Q7z8LrE2t2sxM_a6aDY-OaDgoDk9QqtQ>
    <xme:mvIia1Ghk1NKG3PyoCozkXzTfYnD8mMbTRd_V-BztpfwSEe7esEjxNgOEnS_8PMMe
    ql9b8Udfwu42JOSBBS9s5K6LCspvxE8jZdVtjQ1C-NL7cUBEJm8Pws>
X-ME-Proxy-Cause: dmFkZTFhLD3mR6dZyKc/ansS/oq4AwnjqV3Y5T+Flqu8BprF08QMrM2bBhq9JeNd7OjIqN
    1F4Ud0kX4gqnv4sdOr1Dw7fy+uLFEUY3Dgx/QXVOWKA61ItienW6T5HUApbOm17IrKZg19
    sjamEblVL07sGWKQIEZxWJpIa6xtC+vytFD/8u2Pt4DgjUC0x9nu/qpjNefmVS0vwkHoPq
    lz8TyabZg+uu/DbrnD+yr+u5xbHbOTmGn/H9E8mOmaBG/HTm3WcJjWi6YXyvF1aHNWKdV1
    FQtdfu8vADGWU0clnOhr95NOiItWz3wFuiiW1pV9luFDHyfH0X3+B/3UoSiLjiy/doJTrr
    PncQJd8ZVUJTsOkqdhj4aEkTpO7ThU4ujSYL0niWJM66WiMh7WDVdDZmu6paQ3cMJ+qmzb
    TheYEOPdDeK84dB0BEJaLqmk0W7XiMwQcBcTFnurpdk7XxuI4jb35uC6j4FE2Q8ivTWkoh
    ec5Ir2K/FGSsfzDyrw5O9uuXRAn82YMbWHLnMOHFI0Qcz3hn3+ehPM3WJApdqSK5+AHwv4
    pynn9o4EYy6b/fioKLOu7X1UDbrXijhK7y29ajhebse/Iz8OISZcH7KbBWBsQ4HyehYe57
    PRTw8vY6t46kj5ZBUluo2/FXIgG17y9Q5TgpQDJOtXaUFnAmgBGMNFSZYInA
X-ME-Proxy: <xmx:mvIia8HVZUHo_MZWOTyrREb8Kyek98tjpj-AqS5h5sD5mX20j2QuOw>
    <xmx:mvIia3ZvBO9TOJohN8tlUQBbiI0z24ZWWG75WwIIDIzxcd9T4WSCMQ>
    <xmx:mvIiawPBOkm5f9mR8LFf9IozOKiEks4P1FhK5uw6ZIqxGGdwDqS6Wg>
    <xmx:mvIia4zL2YU2QxOFST_ggygT3X_JIrT6b504WveHnhDtzi5GzxYeUQ>
    <xmx:m_Iia70E2pNQVq8wMtT6GU8Mkn6MbpWv8XDMknTUs625yanlleHsirPz>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 6473EB6006E; Wed, 16 Dec 2026 15:20:42 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ag91wvT7BWfZ
Date: Wed, 16 Dec 2026 15:20:22 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Christian Brauner" <brauner@kernel.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Jan Kara" <jack@suse.cz>, "Jeff Layton" <jlayton@kernel.org>,
 "Chuck Lever" <cel@kernel.org>, "Amir Goldstein" <amir73il@gmail.com>,
 "Miklos Szeredi" <miklos@szeredi.hu>, "Aleksa Sarai" <aleksa@amutable.com>,
 "Alexander Mikhalitsyn" <alexander@mihalicyn.com>,
 "Jann Horn" <jannh@google.com>, "Kees Cook" <kees@kernel.org>,
 "Andy Lutomirski" <luto@kernel.org>,
 =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?UTF-8?Q?G=C3=BCnther_Noack?= <gnoack@google.com>,
 "Colin Walters" <walters@verbum.org>, "Paul Moore" <paul@paul-moore.com>,
 "Serge Hallyn" <sergeh@kernel.org>, "David Howells" <dhowells@redhat.com>,
 "Jarkko Sakkinen" <jarkko@kernel.org>, "Jens Axboe" <axboe@kernel.dk>,
 "Eric Dumazet" <eric.dumazet@gmail.com>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@gmail.com>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 keyrings@vger.kernel.org, netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io>
Subject: [PATCH RFC v2 00/15] fs: add seals to open files
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

v1: https://lore.kernel.org/all/20261214-b4-ofd-seals-v1-0-568b92b95aa7@=
bacik.io/

v1->v2:
- Added F_OFD_ADD_SEALS and F_OFD_GET_SEALS instead of using F_ADD_SEALS=
, as
  Jeff suggested.
- Kept F_OFD_SEAL_ALL, but in a patch of its own, and F_OFD_GET_SEALS do=
esn't
  return it anymore.  Jeff and G=C3=BCnther would rather not have it, bu=
t a container
  manager that passes files to something it doesn't trust should get new=
 seals
  without having to be updated.
- Only the process that opened a file can seal it now, instead of everyb=
ody
  with the same uid.  Otherwise a child could use it against its parent
  (G=C3=BCnther).
- Dropped F_OFD_SEAL_SEAL, which isn't needed anymore.
- Added FMODE_SEALED, so ioctl(), sendto() and so on don't have to read
  another cache line if the file doesn't have seals.
- Made mount_setattr() fail for a sealed directory.
- Made getsockopt() fail for SCTP's options with F_OFD_SEAL_SOCKOPT, bec=
ause
  one of them connects the socket.
- Said below that fchdir() and so on fail for a sealed directory (Andy).
- Fixed what I said about Landlock below (G=C3=BCnther).

--- Original email ---

Hello,

If you pass an fd to another task, it can do a lot more with it than you
might want.  It can open the file again through /proc/self/fd with a
different mode, do any ioctl, fchmod() it, connect a socket to something
else, or leave a directory with "..".  There's no way to tell it "this i=
s a
handle, use it, but don't change what it is".

I want this for cells [1], which get their files from whoever creates th=
em,
but I think it's useful for everybody who passes fds to something that t=
hey
don't trust.  So this adds seals to struct file, a bit like those of a
memfd.  Each of them takes something away from everybody who has the fil=
e,
and nobody can remove it:

    F_OFD_SEAL_REOPEN    opening it again through /proc or an empty path
    F_OFD_SEAL_FLAGS     changing its flags, except for O_NONBLOCK
    F_OFD_SEAL_META      changing its mode, owner, xattrs and so on
    F_OFD_SEAL_IOCTL     all ioctls, except for a few that don't hurt
    F_OFD_SEAL_BENEATH   leaving the directory
    F_OFD_SEAL_ADDR      binding or connecting the socket
    F_OFD_SEAL_SOCKOPT   changing the options of the socket
    F_OFD_SEAL_ALL       everything above, and what we add later

A sealed directory still works as a dirfd, openat() and so on just can't=
 leave
it.  A directory that you open with it gets the seals too.  But fchdir(),
open_tree() and everything else that turns it into a path fails, because=
 a
path doesn't have seals.

Landlock and seccomp are for tasks, so you'd have to set them up in every
task that gets the file.  The only things that Landlock remembers for an
open file are if it can be truncated and if device ioctls are allowed.

FreeBSD has Capsicum and FD_RESOLVE_BENEATH for this, which are on the f=
d.
The seals are in struct file, so dup(), SCM_RIGHTS and so on don't have =
to
know about them.  The downside is that they're also for the task that ad=
ds
them, so if that still wants to do any of this, it has to open the file
twice.

struct file grows from 176 to 184 bytes.  That's still three cache lines=
, and
a bit in f_mode says if there are any seals, so nobody has to read the t=
hird
one for files that don't have them.

struct cred grows from 184 to 192 bytes, for a cookie that says which pr=
ocess
opened a file.

I'd like to know what you think about the whole idea, and also about:

- Who can add seals.  That's the process that opened the file, also afte=
r an
  execve(), or one with CAP_SYS_ADMIN in the user namespace that it was =
opened
  in.  So an unprivileged service can't seal a socket that it got from s=
ystemd.

- /proc/pid/map_files, which F_OFD_SEAL_REOPEN doesn't cover, because you
  need CAP_CHECKPOINT_RESTORE for it and tracers use it.

Patch 12 has the details of what each seal covers.  The selftests pass w=
ith
KASAN and lockdep.

[1] https://lore.kernel.org/all/20261105-b4-cells-v3-0-bc9095937a84@toxi=
cpanda.com/

This is against vfs.all.  Thanks,

Josef

---
Josef Bacik (15):
      cred: add a cookie for the process
      fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS
      fs: add F_OFD_SEAL_REOPEN
      fs: add F_OFD_SEAL_FLAGS
      fs: add F_OFD_SEAL_META
      fs: add F_OFD_SEAL_IOCTL
      fs: take mount_lock in path_is_under() only if needed
      fs: add F_OFD_SEAL_BENEATH
      net: add F_OFD_SEAL_ADDR
      net: add F_OFD_SEAL_SOCKOPT
      fs: add F_OFD_SEAL_ALL
      Documentation: describe the seals of open files
      selftests: test the seals of open files
      selftests: test F_OFD_SEAL_BENEATH
      selftests: test the seals of sockets

 Documentation/userspace-api/index.rst              |    1 +
 Documentation/userspace-api/ofd-seals.rst          |  267 +++++
 drivers/tty/tty_io.c                               |   13 +
 fs/Makefile                                        |    2 +-
 fs/autofs/autofs_i.h                               |    4 +
 fs/exec.c                                          |   13 +-
 fs/fcntl.c                                         |   52 +
 fs/fhandle.c                                       |    4 +
 fs/file_attr.c                                     |    7 +
 fs/file_table.c                                    |    1 +
 fs/fuse/dev.c                                      |    5 +
 fs/ioctl.c                                         |   61 +-
 fs/namei.c                                         |  144 ++-
 fs/namespace.c                                     |   21 +-
 fs/ofd_seals.c                                     |  111 ++
 fs/open.c                                          |   15 +
 fs/overlayfs/params.c                              |    6 +
 fs/proc/fd.c                                       |    1 +
 fs/stat.c                                          |    4 +-
 fs/utimes.c                                        |    3 +
 fs/write_streams.c                                 |    3 +
 fs/xattr.c                                         |   11 +-
 include/linux/cred.h                               |    1 +
 include/linux/fs.h                                 |    5 +-
 include/linux/namei.h                              |    5 +-
 include/linux/ofd_seals.h                          |   26 +
 include/linux/tty.h                                |    3 +
 include/uapi/linux/fcntl.h                         |   16 +
 io_uring/uring_cmd.c                               |    6 +
 kernel/cred.c                                      |    8 +
 kernel/sys.c                                       |    5 +
 net/socket.c                                       |   95 +-
 security/keys/process_keys.c                       |    1 +
 tools/testing/selftests/Makefile                   |    1 +
 tools/testing/selftests/ofd_seals/.gitignore       |    9 +
 tools/testing/selftests/ofd_seals/Makefile         |    7 +
 tools/testing/selftests/ofd_seals/addr.c           |  366 ++++++
 tools/testing/selftests/ofd_seals/beneath.c        | 1219 +++++++++++++=
+++++++
 tools/testing/selftests/ofd_seals/config           |   12 +
 tools/testing/selftests/ofd_seals/flags.c          |  414 +++++++
 tools/testing/selftests/ofd_seals/ioctl.c          |  436 +++++++
 tools/testing/selftests/ofd_seals/meta.c           |  589 ++++++++++
 tools/testing/selftests/ofd_seals/ofd_seals_test.h |  371 ++++++
 tools/testing/selftests/ofd_seals/reopen.c         |  607 ++++++++++
 tools/testing/selftests/ofd_seals/seals.c          |  523 +++++++++
 tools/testing/selftests/ofd_seals/sock_util.h      |   68 ++
 tools/testing/selftests/ofd_seals/sockopt.c        |  473 ++++++++
 47 files changed, 5985 insertions(+), 30 deletions(-)
 create mode 100644 Documentation/userspace-api/ofd-seals.rst
 create mode 100644 fs/ofd_seals.c
 create mode 100644 include/linux/ofd_seals.h
 create mode 100644 tools/testing/selftests/ofd_seals/.gitignore
 create mode 100644 tools/testing/selftests/ofd_seals/Makefile
 create mode 100644 tools/testing/selftests/ofd_seals/addr.c
 create mode 100644 tools/testing/selftests/ofd_seals/beneath.c
 create mode 100644 tools/testing/selftests/ofd_seals/config
 create mode 100644 tools/testing/selftests/ofd_seals/flags.c
 create mode 100644 tools/testing/selftests/ofd_seals/ioctl.c
 create mode 100644 tools/testing/selftests/ofd_seals/meta.c
 create mode 100644 tools/testing/selftests/ofd_seals/ofd_seals_test.h
 create mode 100644 tools/testing/selftests/ofd_seals/reopen.c
 create mode 100644 tools/testing/selftests/ofd_seals/seals.c
 create mode 100644 tools/testing/selftests/ofd_seals/sock_util.h
 create mode 100644 tools/testing/selftests/ofd_seals/sockopt.c
---
base-commit: 534b41ecc78558cd4c5bd32b4f92f8ba20666eae
change-id: 20261214-b4-ofd-seals-491a8522e764
