Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606754;
	b=mXN0IuX7/Ek/5HyUPv++KhHJqkssUx9hKt5dOHIgaVC+QvEhlHV9ZvN5j8rT1eertur9
	 Zt4E4e1MpPNzwZ/dKwIVw4xUcfLvm1tXumnH56nefeOyn+fpPr7gtzvRKBHRAyneBCPBX
	 Kd5BCcWsbf1DDy4jtocDZpuSc6Wxvli+T0reWxTgx8qIg+KaTcvpg7UDhPtt349yvv8Lf
	 UyB/87E/bXlhlhkazbi3JpZ0PicTYhIrierb+n9TXUe6xukBrZVzsZnKnxbqXIyARUf5f
	 wbiLxQEcGcUXd0C15sahT7sICGmYAYExZ5i+9jQ3VtdYWQ4tD1O7rw+U2CLk3x8BhBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606754;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 From:To:Cc:Subject:Date:Message-ID:X-Change-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TBks4L8Ja/O0/2fehRqRl8lhb4JEiz8EMOQefPx8fUo=;
	b=SMD6EOhpd5vU/6xZvc3Mk5UFeZTtPoJwKa54FAlVaK2AX6LFMLDmr/aYIrYeqGrkzdqe
	 GiUHB4AWlx2CfK91I0dIMxPoqCLIHx3F8Uvk82LR5vTVIpMQ9uzS5PtZr83XrrRMmVmPy
	 fLvIHFztFNfzKrkHLbx0O0OQ/lrt+foUKxA4W73QPUfQhZ3Ex0vqua4KYvnL21fHdDxFM
	 2o8dIRxuzLW9Y0zCACGTosxzc/4b/NmtgpNGglPtcQOMuqCevUYYgVi55LbB81TLcMSEL
	 feu4MVoDhH5vMo7rXk48pGdLB+ahcgHlHAlNcRdZpjYZXpY7knfvlT4q0x2hMImkk+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=cKJiOdFl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0K6gl7ay;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4650A60A5BDF
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 15:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4650A60A5BDF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=cKJiOdFl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0K6gl7ay
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id C0CCD13008E0
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 10:12:10 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Fri, 18 Dec 2026 10:12:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797606725; x=1797610325; bh=TB
	ks4L8Ja/O0/2fehRqRl8lhb4JEiz8EMOQefPx8fUo=; b=cKJiOdFlkyZsrZk8DV
	fmdxMS6E8Nv5g4ZgOiHsVhaBjk6bG63/KNsZ+golr32MsNB815LS+QxWDtEujuIv
	jVzhkm+fsyO6WGiHhMrr3vcGeCX+CC0aCJPjEXcwDheDobJAR3yRzgaeV8I4lKRt
	8VzgWAdX6Uz2+cIfjSQd5VwJMaM6mpr/bCXnJryJRkUWRn6DUm3nsDibSKETECzj
	lYnp93TZY5vzKxNGIWekJ0PKq2e+wEWlZAhCpOJoGSpi2S2+AyKtljLAlakvxXub
	5UN87Qy9GHSf7TreCLYXDwBIQLUP+PhFT/21R+dnz0Q84EEnVuiteKHFNXFkwkzj
	MxqQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797606725; x=1797610325; bh=TBks4L8Ja/O0/2fehRqRl8lhb4JE
	iz8EMOQefPx8fUo=; b=0K6gl7ayKhWYp7fU8PFudCuqivAXflcFBRMjwS7JyrK3
	x1WtFciwiDQMxvTrzazVYVNP7QvNAyF9sgQs2Lt7rHmL72PTfXo36H/AslkXaVJ8
	Yj9ECbUQKaigvrxqMWQcONUDKd1nluz+K75ex4TunL+DiFjyBRwwh3OoVu6y0Ufg
	8KhLL465m0BgbyWXo0zykLWupNh1yo0/ALGEbhRzFz1jSQRNsI1ggkKrMIxHYj/2
	D3v8LTV85bQgaVbp/V9o/y+UKN+UxIUqjGO5fSOu4+lYs1StgpoMtaaAFcwqCLxv
	6fmL7eCbnrdGTa/h3Up6355du0tbsb9eiQpjBEfI0A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797606725; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:QAotl89tfKtaBr71jhbC4I0R7lhYsuAfN0CBOgTLKfBcml1
	0YNli5DkokObIst6Xnlpeh0vIhQ0eFSpFBZQTnSd4+7qyr9BY3GiBBV9dVM76Ztm
	JK5hA/LjcKrLUtf6JfFgrhooda86IdVpjC0a2DuDisDf5WxSVFWkfyIn4fiCMmrd
	BQl3YoV562IyrMSQJLY5zVnuMz8l+jF8OUJNv2Qfgd7+c6g32OaDxm7BKaRnTNQi
	rvdv5lcG3/Wg4R28q1bS34DpYSzuupIRC+tTrFJ5E+i0jns56zSkbutxVVk6JnSa
	+JFwToksYODxYzGhVzT+7YxYdJV67v+D8MoZ5Pg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:v8p6jzN27yXOrtPRsZHNAlXbf0y074Uj6HSZZFnzws8=:XDhZnSjhDzvOWYUGo9oaR26jlJznr/QbZGYZp8k8szE=;
X-ME-Sender: <xms:RE0law0Ii8tyYEI6VjDsZY8HI4KfU4Ivzn28ISPXsD4nTiJgNmnjPg>
    <xme:RE0la17v-CCDG5olbmRznprAM5YK7BJHMgxJec3L56QLUP60ceqNvhTsYy3J7HCJu
    wIv6JcJM1q90G4YAdMLM4fW3eIzbV8tt4-dYbwAfJ5waPK0P8FjjmTX>
X-ME-Proxy-Cause: dmFkZTGRTUdtUCHBGowG9ZHbdCTJLby6IdBU9A2DYapuqZw9UOcl2WxRycvv7r+zyxmG2q
    xVqiPsXwGm5Y1xYK+XMNN/5liXjJfLfEpLEc6jVLJtYYKH53E5K/o9ZWKOY8IPQPCwJ3H2
    sdBCA9vNzagG/ipip/cmSpej4q6js2h+4jK1EOeh2+uQ1hrD3oZ5jby9ovf99+nrTdMWgD
    sa0T6fnaKzmRNqHSLtjDCGSD6Gh2QTQi8NM2sU6k61ovI24xVpa24tpDXJ+nCIThHTAs6/
    HGGAk0WtULPIZ9Y+krL2Mm+ruHpXixRfOji93c6/NXkCIhWKSUYdi7WYS9ueMqLF/NlIq2
    kWJOzY+3oK8XYEdAwRh0ltSnaTLqqMn+fQyilIsFs9xuOuPMD8r8nejum+1OHLpMyZt3FP
    4AEVNgbTRvMrvXjlVUphG0W9smrx4jDsKpO+Rz1SKqU7bffgtOSn7VpqxuLGJzL40kwiKq
    h9GqX74uiNwKXtmtNXJ75+09U6+fKtK67sWaMZG7GtCEo1lxouWrBjc+AV1hO1TVLQ/euC
    NNq7T5gZlQB+ioSqu/sEVrm5NEQv2nqk7AUol9uz1ugw1XXbQZ1Y2f98XEgUWC3msGkeLb
    /YcdjPMYR3vQ0TIGsc/JuRAupffROrBUvfEaxdD2UsJomPT3293lGDxQ7Kfw
X-ME-Proxy: <xmx:RE0la76nNTfmztqld5kFAGG9I-4mdA-29afj6TGi9DI05MI8w1TIng>
    <xmx:RE0lay8mZkrCt7X34pnqyUqS_FcmlnFamF6EHvRkleP5xyTQ8S-75A>
    <xmx:RE0la8jDi9ySM9qFy2Xco7qxJHv4T92q8ORCLxHYIAZ9eHuqVDk75w>
    <xmx:RE0la233cGs0SbEmmh-5ssUB5MdcT608qc811yA_tAAATGAqmc5sKg>
    <xmx:RU0la7rqEtn-IvQfGEa8XMF6wpRGAzw91IpiLvsO97Y7v-bSD42fcice>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id D7874B6006E; Fri, 18 Dec 2026 10:12:03 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
From: Josef Bacik <josef@bacik.io>
To: Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>
Cc: Jan Kara <jack@suse.cz>, Jeff Layton <jlayton@kernel.org>,
 Chuck Lever <cel@kernel.org>, Amir Goldstein <amir73il@gmail.com>,
 Miklos Szeredi <miklos@szeredi.hu>, Aleksa Sarai <aleksa@amutable.com>,
 Alexander Mikhalitsyn <alexander@mihalicyn.com>, Jann Horn <jannh@google.com>,
 Kees Cook <kees@kernel.org>, Andy Lutomirski <luto@kernel.org>,
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>,
 =?utf-8?q?G=C3=BCnther?= Noack <gnoack@google.com>,
 Colin Walters <walters@verbum.org>, Paul Moore <paul@paul-moore.com>,
 Serge Hallyn <sergeh@kernel.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jens Axboe <axboe@kernel.dk>,
 Eric Dumazet <eric.dumazet@gmail.com>, Kuniyuki Iwashima <kuniyu@google.com>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>,
 Simon Horman <horms@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org,
 linux-security-module@vger.kernel.org, keyrings@vger.kernel.org,
 netdev@vger.kernel.org, io-uring@vger.kernel.org,
 linux-kernel@vger.kernel.org, Jiri Slaby <jirislaby@kernel.org>
Subject: [PATCH RFC v3 00/15] fs: add seals to open files
Date: Fri, 18 Dec 2026 15:09:36 +0000
Message-ID: <20261218-b4-ofd-seals-v3-0-93593b025d9b@bacik.io>
X-Change-ID: 20261214-b4-ofd-seals-491a8522e764
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

v1: https://lore.kernel.org/all/20261214-b4-ofd-seals-v1-0-568b92b95aa7@bacik.io/
v2: https://lore.kernel.org/all/20261216-b4-ofd-seals-v2-0-96cfcda62dbf@bacik.io/

v2->v3:
- Dropped F_OFD_SEAL_ALL, because a new seal could suddenly break whoever uses
  it (Jeff, Günther, Andy).  The other seals have new values now.
- Added the seals to openat2(), so nobody else can be using the file yet when it
  gets them (Andy).
- F_OFD_ADD_SEALS only works for sockets, character devices and anonymous files
  now.  For all others it fails with EOPNOTSUPP, and you have to use openat2().
  Andy would rather not seal files that are already open at all, unless nobody
  else uses them, but I don't know how else to do it for these, see below.
- Made execve() set a new cookie too, because the new program didn't open the
  files that it inherits (Andy).
- You can't use F_OFD_ADD_SEALS anymore once you've dropped privileges, because
  a child that still has them could be using the file (Andy).
- Simplified the checks for leases and dnotify watches, because a sealed file
  can't have any from before it was sealed anymore.
- Made RWF_NOAPPEND fail with F_OFD_SEAL_FLAGS, because it turns off O_APPEND
  for a single write.
- Said below what the seals cost in memory (Matthew).
- Moved the seals into the first cache line of struct file and dropped
  FMODE_SEALED again.  F_OFD_GET_SEALS could return a seal shortly before it
  worked (Sashiko).
- Made fspick() fail for a sealed directory, like mount_setattr(), and
  SIOCKCMCLONE with F_OFD_SEAL_REOPEN, like FUSE_DEV_IOC_CLONE (Sashiko).
- If a rename has raced with a lookup in a sealed directory, that doesn't call
  path_is_under() again for every ".." that follows (Sashiko).
- Left alone: SELinux and Smack don't check the new commands, like they don't
  check F_ADD_SEALS.  coda can still set O_APPEND and O_SYNC on a sealed file
  that its daemon opened.  shutdown() only fails for a socket in TCP_LISTEN, so
  not for Bluetooth and RxRPC (Sashiko).

v1->v2:
- Added F_OFD_ADD_SEALS and F_OFD_GET_SEALS instead of using F_ADD_SEALS, as
  Jeff suggested.
- Kept F_OFD_SEAL_ALL, but in a patch of its own, and F_OFD_GET_SEALS doesn't
  return it anymore.  Jeff and Günther would rather not have it, but a container
  manager that passes files to something it doesn't trust should get new seals
  without having to be updated.
- Only the process that opened a file can seal it now, instead of everybody
  with the same uid.  Otherwise a child could use it against its parent
  (Günther).
- Dropped F_OFD_SEAL_SEAL, which isn't needed anymore.
- Added FMODE_SEALED, so ioctl(), sendto() and so on don't have to read
  another cache line if the file doesn't have seals.
- Made mount_setattr() fail for a sealed directory.
- Made getsockopt() fail for SCTP's options with F_OFD_SEAL_SOCKOPT, because
  one of them connects the socket.
- Said below that fchdir() and so on fail for a sealed directory (Andy).
- Fixed what I said about Landlock below (Günther).

--- Original email ---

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
    F_OFD_SEAL_META      changing its mode, owner, xattrs and so on
    F_OFD_SEAL_IOCTL     all ioctls, except for a few that don't hurt
    F_OFD_SEAL_BENEATH   leaving the directory
    F_OFD_SEAL_ADDR      binding or connecting the socket
    F_OFD_SEAL_SOCKOPT   changing the options of the socket

A sealed directory still works as a dirfd, openat() and so on just can't leave
it.  A directory that you open with it gets the seals too.  But fchdir(),
open_tree() and everything else that turns it into a path fails, because a
path doesn't have seals.

There are two ways to add seals, because some files have to be set up before you
can seal them:

- openat2() gives you a file that has the seals from the start.  That's the
  better way, because nobody else can be using the file yet.  With O_EMPTYPATH
  you can also open a file again that you already have, and only seal the new
  one.

- fcntl() seals a file that's already open.  This is only for sockets, character
  devices and anonymous files like an eventfd.  You have to bind a listening
  socket, and do TUNSETIFF on /dev/net/tun, before you can hand them over, and
  the seals forbid both.  After that it's too late for openat2(), because you
  can't open a socket again, and if you open /dev/net/tun again you get a
  different one.

Landlock and seccomp are for tasks, so you'd have to set them up in every
task that gets the file.  The only things that Landlock remembers for an
open file are if it can be truncated and if device ioctls are allowed.

FreeBSD has Capsicum and FD_RESOLVE_BENEATH for this, which are on the fd.
The seals are in struct file, so dup(), SCM_RIGHTS and so on don't have to
know about them.  The downside is that they're also for the task that adds
them.  If that still wants to do any of this, it has to open the file twice,
and only seal the one that it passes on.

struct file grows from 176 to 184 bytes.  That's still three cache lines.  The
seals are in the first one, so nobody has to read another one for them, and
f_owner moves to the third one for that.

struct cred grows from 184 to 192 bytes, for a cookie that says which program
opened a file.

The slab already uses 192 bytes for each of them, so they don't take more
memory.  But that leaves only 8 bytes in struct file, and none in struct cred.

I'd like to know what you think about the whole idea, and also about:

- Who can add seals with fcntl().  That's the program that opened the file,
  until it calls execve() or drops privileges, or one with CAP_SYS_ADMIN in the
  user namespace that it was opened in.  So an unprivileged service can't seal a
  socket that it got from systemd.

- The file that you get from openat2() has its own offset.  So if several
  programs write to the same log, and you want to seal it for one of them, it
  has to be open with O_APPEND, or they overwrite each other.  It also needs the
  permission to open the file again, so you can't always seal a file that
  somebody else opened for you.

- /proc/pid/map_files, which F_OFD_SEAL_REOPEN doesn't cover, because you
  need CAP_CHECKPOINT_RESTORE for it and tracers use it.

Patch 12 has the details of what each seal covers.  The selftests pass with
KASAN and lockdep.

[1] https://lore.kernel.org/all/20261105-b4-cells-v3-0-bc9095937a84@toxicpanda.com/

This is against vfs.all.  Thanks,

Josef

---
Josef Bacik (15):
      cred: add a cookie for the process
      fs: add F_OFD_ADD_SEALS and F_OFD_GET_SEALS
      fs: let openat2() open a sealed file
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
 Documentation/userspace-api/ofd-seals.rst          |  292 +++++
 drivers/tty/tty_io.c                               |   13 +
 fs/Makefile                                        |    2 +-
 fs/autofs/autofs_i.h                               |    4 +
 fs/exec.c                                          |   13 +-
 fs/fcntl.c                                         |   41 +
 fs/fhandle.c                                       |    4 +
 fs/file_attr.c                                     |    7 +
 fs/file_table.c                                    |    1 +
 fs/fsopen.c                                        |    2 +-
 fs/fuse/dev.c                                      |    5 +
 fs/internal.h                                      |    1 +
 fs/ioctl.c                                         |   61 +-
 fs/namei.c                                         |  167 ++-
 fs/namespace.c                                     |   21 +-
 fs/ofd_seals.c                                     |  118 ++
 fs/open.c                                          |   29 +
 fs/overlayfs/params.c                              |    6 +
 fs/proc/fd.c                                       |    1 +
 fs/stat.c                                          |    4 +-
 fs/utimes.c                                        |    3 +
 fs/write_streams.c                                 |    3 +
 fs/xattr.c                                         |   11 +-
 include/linux/cred.h                               |    1 +
 include/linux/fcntl.h                              |    3 +-
 include/linux/fs.h                                 |   11 +-
 include/linux/namei.h                              |    5 +-
 include/linux/ofd_seals.h                          |   37 +
 include/linux/tty.h                                |    3 +
 include/uapi/linux/fcntl.h                         |   15 +
 include/uapi/linux/openat2.h                       |    2 +
 io_uring/uring_cmd.c                               |    6 +
 kernel/cred.c                                      |   15 +
 kernel/sys.c                                       |    5 +
 net/kcm/kcmsock.c                                  |    4 +
 net/socket.c                                       |   95 +-
 security/keys/process_keys.c                       |    1 +
 tools/testing/selftests/Makefile                   |    1 +
 .../selftests/filesystems/openat2/helpers.h        |    5 +-
 tools/testing/selftests/ofd_seals/.gitignore       |    9 +
 tools/testing/selftests/ofd_seals/Makefile         |    7 +
 tools/testing/selftests/ofd_seals/addr.c           |  366 ++++++
 tools/testing/selftests/ofd_seals/beneath.c        | 1251 ++++++++++++++++++++
 tools/testing/selftests/ofd_seals/config           |   13 +
 tools/testing/selftests/ofd_seals/flags.c          |  434 +++++++
 tools/testing/selftests/ofd_seals/ioctl.c          |  436 +++++++
 tools/testing/selftests/ofd_seals/meta.c           |  577 +++++++++
 tools/testing/selftests/ofd_seals/ofd_seals_test.h |  392 ++++++
 tools/testing/selftests/ofd_seals/reopen.c         |  629 ++++++++++
 tools/testing/selftests/ofd_seals/seals.c          |  806 +++++++++++++
 tools/testing/selftests/ofd_seals/sock_util.h      |   68 ++
 tools/testing/selftests/ofd_seals/sockopt.c        |  473 ++++++++
 53 files changed, 6441 insertions(+), 39 deletions(-)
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
base-commit: 838485fb8d920d6117e1e7dd0be03f17582ae092
change-id: 20261214-b4-ofd-seals-491a8522e764
