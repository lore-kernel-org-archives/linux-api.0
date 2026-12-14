Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277077;
	b=l2l/kIWupcwtkoNrB4BaUXcZAkfYshCB741cpq3yoJ9WAJkdyOtCAJqEJhZZQ8N0N1kY
	 mUdpwvhHroC+LzeQUDtp2OVvBmocfz2qrReLEHNPk2qV0rBtLOk7A0g+Yz9nxxmeAggd8
	 jFg098ZnxjK0Mcu5eRe6rSSDsMaMNeYfZ47AlyCuZRyNI5C5fYHOIXv13iiizAM957PTz
	 lR0qPBKhY07RewCk6RrKZk9B4iL9LcImPFWqf78kj3/evSDzI/yL3kYrZERjRPWMciGb6
	 CK5KtAi6+tiG/QrFlaTpXS80bGvcpwAlU4X7VD6suAF3LfizPHaWIjAxSRxCLeuloDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277077;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=rbWeRrGOeFmybb50I8GvotjF2s4O7H5hRJggOc2Eets=;
	b=ZTk84x/XiD9AvMYQ2GiWt1baPNTVW9l+ZfyQNEgfPNbqvB/7JdTRtSrCkS8f9F6oEAc5
	 mRYObPlN4vr28QzFSvw8ndtWBUAjxOXpvODaKGY7aNbO7P/JuqT02AkWXPoz6ebr7VTo7
	 y7L1FZ8R187nxrCTlEWd+v7egusjSl1RgQ2K2r8lnZOcLhxmBRsrb+hSeELcM/rHxCa9k
	 mYfOBy4BOn+9K5ejm+IPFOPQmjngKb6q5mgOkjK2XiRDHMhxlf/cAFG85KPKwzMBivJ/X
	 Y5agb4+0doFQP2eQpm7h5xUrXbiTk5qndoImfo7KRTW5c+dG9BYoL0nj4wn0qUhYOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZtwGtIao;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hY0XMOV4;
	arc=none smtp.remote-ip=103.168.172.142
Received: from flow-a7-smtp.messagingengine.com (flow-a7-smtp.messagingengine.com [103.168.172.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E400606A32D
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 19:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E400606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=ZtwGtIao;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hY0XMOV4
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.phl.internal (Postfix) with ESMTP id 7260E138032E
	for <linux-api@vger.kernel.org>; Mon, 14 Dec 2026 14:37:55 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 14:37:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797277075; x=1797280675; bh=rb
	WeRrGOeFmybb50I8GvotjF2s4O7H5hRJggOc2Eets=; b=ZtwGtIaosF2PWDIlIC
	wLhWv7W+ZpwqzJ0jT57mD4wnjdwbGG3ar6JxuRcbmmALcFdgDsEognDOO4dyAEnd
	1b9YnL82bvTVWYgAGj4dW7fP4KVi/3sYkiut32KDkOb5yVVqqAAaXN24WqnHn13q
	PgGiTdC0kbghyzb/TXZ2G3Ya0WHz0w3MRnERL1FkxvC/d/2xjg6oD+7wpJew62Un
	j6LhEWKW3qozYY/Uap6tIPk13tsItGmZYT/4DqcRzmaqJPa2iX9oeyp6JGUrOiTU
	2Uvmm1mh1EBLdEpuRUDndN20UfmD/b6Gg8v0otwY7heVA8ZfrBO2m5LvWBNu5zza
	uEnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797277075; x=1797280675; bh=rbWeRrGOeFmybb50I8GvotjF2s4O
	7H5hRJggOc2Eets=; b=hY0XMOV4iNJ4FTwypqc/qog1tjx9WWcXAwBqobl/2E6i
	VZ5DjpeyeWpk0I1HP6m+Gn+Whvu1bA16Wj2vk+T41XjWNXO4R6mx0Hj7kNi3oVdF
	vkKl2+S5D7hCf5CaynX2hkPcZRjvDUVOUY3pmiDzrPl/9vgEw9r9wAthVag2MMGa
	uQj0an5HXLZn1stUJ/pX3AgvoffKgZ2Th0gz+KgbRW7WesgEK/Cs42sU7mKw/r4/
	1EptsDIE90H/QZtJ4byfQghrpwkXOXdLArBTGpu7fneTlGiUDZEUdt7Y8XmXgWE/
	bXJQS3sf5GeG4xhZka6dA98DAN1hQXF76pwRfT+cgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797277075; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lu0Gd+xeN1elmgJpxhsvn/ciMBOSaeE5YD9FrtWePbF6KwW
	qIxnoqXUqmvUQpBL2JuKRYHgNoX/KoAySV7G4BQGedGxm30zpuVAEm1tIiW2ctbt
	GNJTEwrW8LYVb65cxKlZ6K+9UrrVcIbn/o4wg/84LgX+sRzDv4Ts4gnDbv0jqgW0
	JIAoeshh0p7tM5HoeO84torx8hjqul91HWLE0uOve3dNy7pVinxIJT8U6lZ+tnIi
	iOml8isQ8hFm4kyFzMqTh1ZcMoIuOoekIVKzr3RWP4UC1vvzg0A7JzF9vPkHxjWU
	b5YvfHMyCCHZh7AzbccaXZijFNb27ks35wt7gwA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:O7wgmH2XgQcdCW7Y2ddwAgSzwBVTzKZ38AmqUx4lCIA=:yRSTLqHEaC479iPx39jhQ0XlEzD5adL4ezpyAMyKC+E=;
X-ME-Sender: <xms:kUUga6uNqxU0C8eNDVas1WmUrWJAy77PbNDYjfP21vn7zADuTcNWkA>
    <xme:kUUga6THhRpKGLmVoeQUu3G9uJ2LkoCwWYhALzO2ArpZtU3ywcIAXmrZbfCjqbAvb
    bf5ef7JngGLZX_Q1UafGXjVaTtLQT_b4u0yp5mu23Gy5loQLkalZC1K>
X-ME-Proxy-Cause: dmFkZTEWvRVVS5Sb4EmbgsuNF7SwqrM4FgqQkF4MjAYn2pdQgmypYurncb1mGXih4m5ECC
    IMlun66ugk25MhX4l6Gb9zixI2+H1CZuFBMKhxjXTz7J+yuYOcwCLcRUM1xyRTJX/jM4MC
    Uvu1Qqp9yGXISHlQWgUFIOT3SANiMO5M8jpQHkhC8gn0nslkKfaFRNATCFAJQrUa0PC3nR
    LW7Y7MZ3+Hfxwvsz6688A+N3T/TUh29ebOW74Z9ie2JUTXhCQqjcwiTSPBLWis/mFxXqji
    4/JmSQVX8HNSb7+IefDaxhWkNP1wCQ287jk98t0hvIRr3LCdeOANtWsG4V/k8MxeAyHjrG
    g8zU5JdETc9nj9JyX/Xw118uBNl7ppphv2ds9oaIoTTcrU19sizrIXi8iomcS6dGZwDZQO
    ROLL1723QfkeXHTA54rFQsVEiNNf6DIlp9asL1Y1p9uOd2+jb+f1Sr84f5DsLmpSEtKg1v
    di5XOyjF02wOEAHNrUqHJlmpA5DiziqwijQ8oIu95RUmR0fTksk0l9akZ/XIOpbu3/gl5g
    ESezxxSeGAjOpbWxU1AbUSt/O3b7aMR3ZBt4B7mSjfjxVtKutdbuRgP4Cran+FVhSj3F20
    FJz+CWTIOe/1Qq0b9PHbwKiF7pUqDv8y9gYNv4kC68rh9dXbg/VdHWrbx1XA
X-ME-Proxy: <xmx:kUUga_xI_DWcQA8IvGUYcyAvrvlCeBPYYnn9SCuutwuNXrlequQfBA>
    <xmx:kUUga8mwwEAuUr9ugcnOzTaHEqXjZ_owEPG4mH-GCFrZ-LAh6NcWdw>
    <xmx:kUUga1bT-VScMVpMyaSRRG2z_YpmJZrywLPvQR7V1f3a9wd2B7ftGA>
    <xmx:kUUga2EiE-dRACI9sI26TCvWnZ8xXgrzwaPLOwqubUfHmcgCowkPhw>
    <xmx:k0Ugaz6I0JNNlg2GoVB-S6smWFYkDzousHfHqJELTtJRwkVhCd2SPil0>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 597CBB6006E; Mon, 14 Dec 2026 14:37:53 -0500 (EST)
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
X-ThreadId: AB-iJVyrODcZ
Date: Mon, 14 Dec 2026 14:37:33 -0500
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
 "Jens Axboe" <axboe@kernel.dk>, "Eric Dumazet" <edumazet@kernel.org>,
 "Kuniyuki Iwashima" <kuniyu@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 "Willem de Bruijn" <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, "Jakub Kicinski" <kuba@kernel.org>,
 "Simon Horman" <horms@kernel.org>,
 "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>,
 "Jiri Slaby" <jirislaby@kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-api@vger.kernel.org, linux-security-module@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io>
Subject: [PATCH RFC 00/13] fs: add seals to open files
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hello,

If you pass an fd to another task, it can do a lot more with it than you
might want.  It can open the file again through /proc/self/fd with a
different mode, do any ioctl, fchmod() it, connect a socket to something
else, or leave a directory with "..".  There's no way to tell it "this is a
handle, use it, but don't change what it is".

I want this for cells [1], which get their files from whoever creates them,
but I think it's useful for everybody who passes fds to something that they
don't trust.  So this adds seals to struct file, a bit like those of a
memfd.  Each of them takes something away from everybody who has the file,
and nobody can remove it:

    F_OFD_SEAL_REOPEN    opening it again through /proc or an empty path
    F_OFD_SEAL_FLAGS     changing its flags, except for O_NONBLOCK
    F_OFD_SEAL_META      changing its inode, like with fchmod()
    F_OFD_SEAL_IOCTL     all ioctls, except for a few that don't hurt
    F_OFD_SEAL_BENEATH   leaving the directory
    F_OFD_SEAL_ADDR      binding or connecting the socket
    F_OFD_SEAL_SOCKOPT   changing the options of the socket
    F_OFD_SEAL_SEAL      adding more seals

There's also F_OFD_SEAL_ALL, which is all of them, and any that we add
later.

Landlock and seccomp are for tasks, so you'd have to set them up in every
task that gets the file, and they can't tell it from the other files that
the task has.

FreeBSD has Capsicum and FD_RESOLVE_BENEATH for this, which are on the fd.
The seals are in struct file, so dup(), SCM_RIGHTS and so on don't have to
know about them.  The downside is that they're also for the task that adds
them, so if that still wants to do any of this, it has to open the file
twice.

struct file grows from 176 to 184 bytes.  That's still three cache lines,
but now ioctl(), sendto(), lookups that start at an fd and so on have to
read the third one as well.

I'd like to know what you think about the whole idea, and also about:

- F_ADD_SEALS.  Bit 31 says that it's not about a memfd.  fcntl.h reserves
  that for signed error codes, but it's never returned.  F_GET_SEALS has no
  argument, so adding 0 seals is how you read them.  I can also add new
  fcntl commands instead.

- F_OFD_SEAL_ALL.  A newer kernel can have more seals, so a program that
  uses this may break there.  Without it, you'd have to change all programs
  for each new seal.

- Who can add seals.  That's the user who opened the file, or CAP_SYS_ADMIN
  in that user's namespace.

- /proc/pid/map_files, which F_OFD_SEAL_REOPEN doesn't cover, because you
  need CAP_CHECKPOINT_RESTORE for it and tracers use it.

Patch 10 has the details of what each seal covers.  The selftests pass with
KASAN and lockdep.

[1] https://lore.kernel.org/all/20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com/

This is against vfs.all.  Thanks,

Josef

---
Josef Bacik (13):
      fs: let F_ADD_SEALS seal open files
      fs: add F_OFD_SEAL_REOPEN
      fs: add F_OFD_SEAL_FLAGS
      fs: add F_OFD_SEAL_META
      fs: add F_OFD_SEAL_IOCTL
      fs: take mount_lock in path_is_under() only if needed
      fs: add F_OFD_SEAL_BENEATH
      net: add F_OFD_SEAL_ADDR
      net: add F_OFD_SEAL_SOCKOPT
      Documentation: describe the seals of open files
      selftests: test the seals of open files
      selftests: test F_OFD_SEAL_BENEATH
      selftests: test the seals of sockets

 Documentation/userspace-api/index.rst              |    1 +
 Documentation/userspace-api/ofd-seals.rst          |  260 +++++
 drivers/tty/tty_io.c                               |   12 +
 fs/Makefile                                        |    2 +-
 fs/autofs/autofs_i.h                               |    4 +
 fs/exec.c                                          |   13 +-
 fs/fcntl.c                                         |   63 +-
 fs/fhandle.c                                       |    4 +
 fs/file_attr.c                                     |    7 +
 fs/file_table.c                                    |    1 +
 fs/fuse/dev.c                                      |    5 +
 fs/ioctl.c                                         |   61 +-
 fs/namei.c                                         |  144 ++-
 fs/namespace.c                                     |   18 +-
 fs/ofd_seals.c                                     |  124 ++
 fs/open.c                                          |   15 +
 fs/overlayfs/params.c                              |    6 +
 fs/proc/fd.c                                       |    1 +
 fs/stat.c                                          |    4 +-
 fs/utimes.c                                        |    3 +
 fs/write_streams.c                                 |    3 +
 fs/xattr.c                                         |   11 +-
 include/linux/fs.h                                 |    2 +
 include/linux/namei.h                              |    5 +-
 include/linux/ofd_seals.h                          |   24 +
 include/linux/tty.h                                |    3 +
 include/uapi/linux/ofd_seals.h                     |   36 +
 io_uring/uring_cmd.c                               |    6 +
 kernel/sys.c                                       |    5 +
 net/socket.c                                       |   91 +-
 tools/testing/selftests/Makefile                   |    1 +
 tools/testing/selftests/ofd_seals/.gitignore       |    9 +
 tools/testing/selftests/ofd_seals/Makefile         |    7 +
 tools/testing/selftests/ofd_seals/addr.c           |  366 ++++++
 tools/testing/selftests/ofd_seals/beneath.c        | 1201 ++++++++++++++++++++
 tools/testing/selftests/ofd_seals/config           |   11 +
 tools/testing/selftests/ofd_seals/flags.c          |  414 +++++++
 tools/testing/selftests/ofd_seals/ioctl.c          |  446 ++++++++
 tools/testing/selftests/ofd_seals/meta.c           |  595 ++++++++++
 tools/testing/selftests/ofd_seals/ofd_seals_test.h |  357 ++++++
 tools/testing/selftests/ofd_seals/reopen.c         |  608 ++++++++++
 tools/testing/selftests/ofd_seals/seals.c          |  552 +++++++++
 tools/testing/selftests/ofd_seals/sock_util.h      |   68 ++
 tools/testing/selftests/ofd_seals/sockopt.c        |  453 ++++++++
 44 files changed, 5990 insertions(+), 32 deletions(-)
 create mode 100644 Documentation/userspace-api/ofd-seals.rst
 create mode 100644 fs/ofd_seals.c
 create mode 100644 include/linux/ofd_seals.h
 create mode 100644 include/uapi/linux/ofd_seals.h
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
base-commit: 4ee2c390d71c910f9d981bd18b895e6b85f572b4
change-id: 20261214-b4-ofd-seals-491a8522e764
