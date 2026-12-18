Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606697;
	b=QxyIxvTaYn4j9TCxU9rnVR3AFdWDuVjP7ZViSuPDnkiR6Jo6+ka6NQUSS0GBXZZmYHMB
	 4SXnx/+FF4DpRRq50Z6y4SgBe72FWZNZmaSCW7W08uPbzWd9AdQG46LXoKiiq1g+g1QQY
	 UPlrDbBfVe6rH8DrAjy7//aTUx4hQ+7MKiE7E7tHX0RmQ6OIgMZEVcjCBs8KFTGGfa7xX
	 IPy4/uevSluAmH+M2BN1QH/KVfnGY4S4dH29mAqIp1hsm5okt+Zrs2oFDK4MeH98vBfRx
	 u7QOmAf4rsB8SJgWswN/gAGhn0lYoRw3rMo/UztjKAGzRSO4Lp6arpWBpjhAakN8sxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=9fIo1M/n+RDgKohvDDfVenQkc7EwwXlrVUJBU+GDVqI=;
	b=pWAbLigVSP78IM/ukTvyfXW1XsA8ReER6aqXQQpq+menbnM0pxYTJzkSxdO0y58IRkyl
	 8OmwNScTBbd5nC7J7qRbMwk6InhQYaTpp1l4/bquVZ0PjBH2eHYv5qwve24Fio0X5TOYn
	 AqhSyqPxYDcJ3vhsQ1RnMoL8xfRwNeP5x5M9bVsflRgGDnf8ac07NU5Ez3Tcz9hV4KRU1
	 6U8fZPezlxBvGPM7XZoR/K4sJpPUONtCac9fXaWbNU5nsnOXHAjIaMF377YOjRuz2huPH
	 Wz0C3oZjhUl5zb0RXGX6o1zYgdwf/Y7OM72gF1Z8JeP3a8hBj8HFEiLX3Mg5D34UsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAZkRQY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D50DA60A5BE6;
	Fri, 18 Dec 2026 15:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JAZkRQY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DB0B1F000E4;
	Fri, 18 Dec 2026 15:11:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797606697;
	bh=9fIo1M/n+RDgKohvDDfVenQkc7EwwXlrVUJBU+GDVqI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JAZkRQY+2ZzhLJ6apsb/XZAo0L4dCglLaZDAMfu8DSsK8JpT73aOf+yWKis+aL2cy
	 vrjpU9xBn8EMwjCMnOoujLLgtRG46Fd+oBLWapoBLxpLrjp9cPSQzcIMyB2QhGYeru
	 AExgedl1XA0A6Gfb4kSowJNknlS69a7owEGwhe7YM156AOox+y3IfLmTNzaBP29O78
	 0wCoyOg+bqOESZgCc7R8cmWwK6yROP+Y5e4TDzpuM7xf1vCWdWQjqxfO6EUBSRJP7T
	 DuG79fJL2/42u1RZ/DbbeIiFwJmb6cC7T+as4cb1qyv0MbFUAvkfo5XFsC6NViRn8F
	 RgCt9E8IYPIJw==
From: Christian Brauner <brauner@kernel.org>
To: Eric Biggers <ebiggers@kernel.org>,
	Roberto Sassu <roberto.sassu@huaweicloud.com>
Cc: Christian Brauner <brauner@kernel.org>,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	viro@zeniv.linux.org.uk,
	jack@suse.cz,
	mcgrof@kernel.org,
	petr.pavlu@suse.com,
	da.gomez@kernel.org,
	samitolvanen@google.com,
	atomlin@atomlin.com,
	akpm@linux-foundation.org,
	wufan@kernel.org,
	paul@paul-moore.com,
	jmorris@namei.org,
	serge@hallyn.com,
	stephen.smalley.work@gmail.com,
	omosnacek@gmail.com,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-modules@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	bpf@vger.kernel.org,
	zohar@linux.ibm.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	linux-integrity@vger.kernel.org,
	pbrobinson@gmail.com,
	zbyszek@in.waw.pl,
	hch@lst.de,
	mjg59@srcf.ucam.org,
	pmatilai@redhat.com,
	jannh@google.com,
	dhowells@redhat.com,
	jikos@kernel.org,
	mkoutny@suse.com,
	petr.vorel@gmail.com,
	lennart@poettering.net,
	kgold@linux.ibm.com,
	linux@weissschuh.net,
	Roberto Sassu <roberto.sassu@huawei.com>
Subject: Re: [PATCH v7 00/20] fs: Introduce the Integrity Digest Cache
Date: Fri, 18 Dec 2026 16:11:15 +0100
Message-ID: <20261218-neuland-automation-delfin-733ab49ed661@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212202451.GA8422@quark>
References: <20261207144609.401439-1-roberto.sassu@huaweicloud.com> <20261209030904.GC2380@sol> <56ae1089-c682-4ff8-be56-8296e85d0ae3@huaweicloud.com> <20261210214330.GA1983@quark> <716e2678-377b-4dd9-a196-04877b8fddfa@huaweicloud.com> <20261212202451.GA8422@quark>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3551; i=brauner@kernel.org; h=from:subject:message-id; bh=/E5l76ZwUr8BwqTydaOYX9w9ehUQe9qDr67Q2D25Jdg=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrJU0aVweSNmE+Iq4ameLur9pvHPNYimQboyG7X GWy13mFNASJAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayVNGgAKCRCOsFbVPuyx LRE6D/95hAfb0Waqju3yuoOGstuPsAcwW8i2GgLHG9sqX8Mt58yNka5OiJNvJL9VYqhVz6wuUzr fdMcifNeSd2JqSP1lW3pC8yRsRBAAKs6ft/w7EqnXZzM8PRNy9l6vGuef4KLtQitku9AfHVpWt5 7/BLZEd/jPRLrqAFhuLOhI7mCTt1squLIHUsvrfApyA4VxsDpaEgICahJt57nGfoqpPbgWONxla iN70xH8A9hxGaK4olmHbQKwuOpKNZbr8iAUevBSUEo2o6pBA3vcgCeiCs2otKtxsRM0g4kJZAX6 IUgR1EQZ7rLgJiOfanJQw744kIELJmOJsCllq/4ri2AWTBaZcoh/B+bnvib21145/UB2bKW+2hz 6Le1LMBXgrP+q22s4YRR+D5Bz42a0xbkJd8crUzIIv1piauFzeo08cMp4I+r+x60dOYa9L3F9JY /HV7xpd1CR1DUmmjHsvwhQaw9H72t2th6uRjgZ4pEkbkjDJ3/TvyJoHXSe2/Ufoyo2oUrL3i0CC i5dxBYM5JKEFa2wrhLn0vYZs58XUC+SdemYNnEFBhguIQWcGKkwkBXfdRzYuWz3kW8Fx35D7Bga NANXFFnxp249rjPEa2ircfpsiMPHUqswPzFffmLQy4Cfx5UytyPCq1lxUmIR2Qm1wI4V2KJ7V1y Q14F8e19hZ
 yYbEA==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Sat, Dec 12, 2026 at 12:24:51PM -0800, Eric Biggers wrote:
> This series opens files, iterates directories, loads kernel modules,
> etc. inside arbitrary VFS/LSM hooks (file_post_open, bprm_check,
> mmap_file) triggered by file operations by arbitrary tasks.
> 
> That naturally causes a lot of reentrancy and locking problems, along
> with hacks to try to work around those problems.

The immediate reaction is Oppenheimer:
"Now I am become a second module loader, the destroyer of kernels."

Instant NAK.

Most of the problems have been pointed out already:

* Christoph: in-tree hooks for an out-of-tree rpm parser are an instant
  NAK.
* Luis: this is a second module loader.
* Linus: no rpm parsing in the kernel. That's the only reason the
  parser lives out of tree and needs these hooks to begin with.
* Paul: this isn't an LSM and he suggested IMA as its home.
* Eric Snowberg: a digest isn't bound to a path which weakens
  revocation.
* Eric: opening files from the kernel is the wrong model and userspace
  should push the data instead.
* Sashiko: a modprobe of a parser that's appraised through the cache
  deadlocks on itself.

Let me chime in as well:

* This is not a "policy-neutral VFS service". A global default path,
  trusted.* labels, prefetch ordering for PCR values and verification
  data for IMA is all IMA policy. That's IMA's business and I don't want
  VFS to own the recursive locking problems of IMA, IPE and BPF LSM
  programs.

  This has nothing to do in the VFS and it will not get close to it with a ten
  foot pole.

* The creds change with every step. The path is walked in init's
  fs_struct with the caller's creds, the list is opened with
  digest_cache_cred and read from a kworker, the directory is iterated
  as the caller, and loading a parser needs the caller's
  CAP_SYS_MODULE.

  And path lookup from kworker must be shot, set on fire, sealed in lead tomb
  and thrown into a crevasse.

* Whoever triggers the cache first decides for everyone. If a confined
  task gets EACCES on the digest list directory that result is cached
  until the inode goes away.

* Put the digest lists on FUSE or under a fanotify permission listener
  and the daemon hangs on the cache that the task it serves is filling.

* fsnotify decides whether a cached security decision is still valid.
  It doesn't see changes made by an NFS server, a FUSE daemon or in the
  lower layers of overlayfs. FS_MOVE_SELF is lost while a cache is
  created and renaming a parent directory resets nothing. A stale cache
  simply means the file is accepted.

* Every file that's checked gets a mark that stays until the inode goes
  away. So libc and every shared library are off of fsnotify's fast
  path.

* Without labels a single exec of a binary that isn't in any list makes
  the kernel load every list in the directory and none of that memory
  is accounted.

* trusted.digest_cache.* in uapi and a global sysfs path that isn't
  namespaced are things we won't ever get rid of. And containers aren't
  supported at all.

* There are no users in this series. IMA, IPE and BPF only use it in a
  repo on github.

The overlayfs comparison doesn't hold either. Overlayfs opens files in
its own layers with the mounter's creds. It doesn't pull security policy
from /etc in the middle of a random task's exec.

Load that stuff through securityfs for all I care. Keep it away from the VFS.
I'm sorry but let's be blunt: this is an absolutely insane idea.
