Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797926233;
	b=dVAjU5dYiAy48KFIlSoDuTiUYv4xDE7wY11h1+LskhxsJ+KIaxkyo1EN7l2aHWsEKD2V
	 viJyDNcbBgmEscVyWZJ2wKqBlNBnO5vNga7wp1Wzj08r/Crct4KrpK9dZOwejQbhAq9Ob
	 gdoYYfi5SgdyZnV0HLzcOm2ozFkQKnO2vpyaXq2kgrZJlfVNJVVyQm6Mm8diSigxE1gge
	 QCYeNZs6ZWNnMN3i0N9qK3ycS/c90+zb7eLVjb6gki8OoxkN8JeMrx2q6Ao5oyZF5nVR7
	 K3kSXPcEl+xCa3JylaRe8JBA9FfIMGITTMuyUU22ezG5aoQg5q3aRc6cJHx05n6FAgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797926233;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=6XJ0oBmcQeBEfJuqRrBTDE+Jxi4fp2lNk1kKQPW6vfk=;
	b=CxcQhvWYWMF0iOTFfzV/gUVmgWvCNX4oyqEuofwW3dHzx4UtwxBaMZe/tJbTb6Q3GUiv
	 QToBWYZjYFPZziLqbJdE7KHR1ajkwime6LZGllLZUV4GMpk9yNKZFa6cmGFNl5M+ZQiuT
	 /cI3mjbUxGnvFrh7wezDzPZx8DdJLgViyqyeSfpP/7XlK87igdvCmcCRC9BbVQcQp4CpU
	 KwCMUcQbAearDhqMV+a0Nn87lxkMWwK8zu7aoM/lsdkuFpDWsf97zJ3zWmK7rc3qeas+L
	 +bAXbw8IAGIcinlgL+7DRvBhhT9W+amCPgl6S5lhyQjSWqNwmLli6DeK98CHxrJhHtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=JohnEricson.me;
	spf=pass smtp.mailfrom=JohnEricson.me;
	dkim=pass header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b="Z8RsIu/M";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Enyzi2t6;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8432606A336
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 07:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8432606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=JohnEricson.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=johnericson.me header.i=@johnericson.me header.a=rsa-sha256 header.s=fm3 header.b=Z8RsIu/M;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Enyzi2t6
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1D71F7A016D
	for <linux-api@vger.kernel.org>; Tue, 22 Dec 2026 02:57:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 02:57:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=johnericson.me;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:message-id:mime-version
	:reply-to:subject:subject:to:to; s=fm3; t=1797926230; x=
	1798012630; bh=6XJ0oBmcQeBEfJuqRrBTDE+Jxi4fp2lNk1kKQPW6vfk=; b=Z
	8RsIu/MguyCokXvcROiLxhpXEjiMjo79mxUl+M1eEgFlW0cf9TKbyjV2S47G7Wz1
	Q/K/K9RclIMVK9X6cB2C5zjCseXyp8SoPymGqdXLA5t/29ErRY53pQXRl+1Ixunk
	5GBxu8Kk8pG/w3ZUKjtaXnTtOYv3TxLt+1u3wza/iAxZOaBAufIGx1Fkl/2YkqXt
	GDT4+Ey0DaQER6dtRq2GSogVvF3b5txorsOdBCuWSsgkyzuZR5302vfkKBSRwa6b
	46E4QLOdwHmeEod36vEpHaIojrghIKBJm7lwM+QZv1TqMPoFkD5J0spns9XLrJ0j
	U2byh3cEUY/WqJKO1Ln0g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797926230; x=1798012630; bh=6XJ0oBmcQeBEfJuqRrBTDE+Jxi4f
	p2lNk1kKQPW6vfk=; b=Enyzi2t6ZgfR7bEfHSn55luj8etYCG5k/CSfDc1gI6NR
	bXRp6QLjXLnlKjQL7XQu1nwzGegv7t7yw97HPdPc0+ZJXATo4YIN6WC5cq1rj9Fs
	LEq62bDyB0Ue7mxwqeJwltY+I61bAl83lB0m7uvkLkj1nGUnrVluERZVSnqJxQmz
	ZInvlPihKJ/SWQvJv/Ue13dbaFliOrlo6wnVdxEC7hhIkE93IqVsI9W08jyPuInJ
	2Ecf3rVz3G0KOI0K4hM0Wz01XAa/1aBySAtGoHZtLcCZNzEb/QzbnryNyvj4BoJ1
	34BnHL635rE2sFqlnXz3gI3hNgM/CAmldSa0AnjU7Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=johnericson.me a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797926230; d=johnericson.me;
	mf=PG1haWxASm9obkVyaWNzb24ubWU+;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EnjM63kp6zkeJ+yVTD9WhkLyDXVl+BQUf/yhEenrrINhdpN
	jfDu4CDSuYBnNFsVh3l+YQfT3YQaayIlr3BmZDqZDQbvDDCmfYfrj4CeuyDIXrsz
	pwDHl0mS93cQbLUNugf0wBcoBkfIFgNJmzBoM96Dnfw0J7sX3UE2uJDXixh5Pzyw
	SmF4UxnnQYjlcXkp/5XXyDLDCBgKUpsdlBvfwcZsClBOLmD3Hd/S2sHLPSLVAKBL
	deNRW+AcPcBFNIkXiAQqJybGfk4JUVKlcUy3jPrjSCcdRc7jDIjQqerceaHbgNqh
	dwpPhU7CpmhAoyG2GNyR3dnxcucMdgdWvTV1PYw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:z+reiCj3hcDqP2T4jbxVKDleYsCpdLXyYy59xXr5rsA=:4Pitm5tBiP9L/I/p3OxqaM1Hc+txvrImgfQ4T5SaXgs=;
X-ME-Sender: <xms:VS0qazS6NfjA7qPHcYhDjXrNYiKCqCNzLxU5m0mwjZsbB5INFthtQQ>
    <xme:VS0qa7llO1jeZg-ZOB4nAKvSCufVddjPaZHRmjfTbrXwHu3zc5RgKoRwlFu3S_fFC
    p9O6LeR5uCw10eIl5uVTMyGcX6les4J-OIiK7PN_wG2M-E47pIpGKb2>
X-ME-Received: <xmr:VS0qaxwcyAAQoIdNmPGBhvH4TVs0r5oyCpiLgeJRgqHNMyi73Sq6rtR1FJzH>
X-ME-Proxy-Cause: dmFkZTGHRpqnx6HijZ6DswqfX+jaVAvrhlR/Op49GetiNTItU9jt6+M2OZowgBhohYV4Wf
    wScf3MGQA7BHL/DJPGr23QMJF+VfyQF5Yjg3TpaAnZFCqXYceNpbVVeEQ73/7weu79yY2C
    VK1Pdsw8NhGIh57oHzz2X4wivy0GPH1d3vN0cOeDEzIzmo05cTeRFj7EpQUqeZiBrI0ghK
    dWML9HT90uxUvaAwS5zwYdXAktnULmivF4fRaiHll9M/EEzrfaugnohLHkNhIP89USfyfF
    0vpsi5kcXfF6A1/WLxEmqiY7ioOnNSrzcYquRwrFIXQeaN3jdoutQEAnaHytsZ6wuH32ac
    yVLwYGY9JPMdHVmjc3aFYIvm+k2YcvXORqRxrKiS1mCkXYUJNYE4VLgHE6p4H9CMA1btRq
    BxM2Yxl6jPDehcAUtsDKIRyjT44/ZJcgiGeJFx8niRgiBT1zaAcVQcRJ1IbGMRL6o2npiF
    zUyRnhNOLhSkkt/k+W9m6NC4gfoNk/Vn40iUdTao+MrtX/UclKRd2Ex8TMRJPmLVSfx+EW
    INe5yZFLtQy0gfDQnSMfyM0Uy8heQrsNt/V+1BC0NfYOj652+VDJOataH/PnzfemQExSpI
    VTCYAlIfI6e2umEi4jiXsA0lS4aoBeOFj86kAa1cuz+UtblyMfUlY6A7oeiA
X-ME-Proxy: <xmx:VS0qa13rRmgfkK4f0z_DZE1bYkLGrjOwTcH6GHKGF5ClfJEVHjjdGQ>
    <xmx:VS0qawxIFN2qj1ibDHJzYNVXuhihBXTHmOqY9OIss26LbTCv1CmkSA>
    <xmx:VS0qa2LdW5CjEXKZLXFXPoULbeVQj-2fKjIOeGisYjQaKOGVD7kUPg>
    <xmx:VS0qa2-LGx2cJ1-Kc__oi20QsOi-9ElQ-_aq1jF3nGoBVf5Y72v8Aw>
    <xmx:Vi0qa4aoIn0rIAXdy5BvBrBTYRc5Abbduawh8fPhHM_Md_ksjMztDV2m>
Feedback-ID: ieb4144f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 02:57:09 -0500 (EST)
From: John Ericson <mail@JohnEricson.me>
Subject: [PATCH RFC 0/4] Null mount namespaces
Date: Tue, 22 Dec 2026 02:56:48 -0500
Message-Id: <20261222-null-mount-namespace-v1-0-72d42cfeb1f9@Obsidian.Systems>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQrCMBAAv1L27EKziGCvgg/wKh6SdKsr7bZkm
 1Io/btRjzMws4FxEjZoqg0SL2IyagF3qCC+vD4ZpS0MVNPJERFq7nscxqwzqh/YJh8Z247CmVw
 4esdQ0ilxJ+tve4fb9QKPv7Qc3hzn7xD2/QNhVoLxfQAAAA==
X-Change-ID: 20261222-null-mount-namespace-df2b921b4a1e
To: Ian Kent <raven@themaw.net>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
 Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
 Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
 =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Paul Moore <paul@paul-moore.com>, 
 James Morris <jmorris@namei.org>, "Serge E. Hallyn" <serge@hallyn.com>, 
 Jeff Layton <jlayton@kernel.org>, Chuck Lever <cel@kernel.org>, 
 Alexander Aring <alex.aring@gmail.com>
Cc: autofs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Andy Lutomirski <luto@kernel.org>, Jann Horn <jannh@google.com>, 
 "H. Peter Anvin" <hpa@zytor.com>, 
 David Laight <david.laight.linux@gmail.com>, Li Chen <me@linux.beauty>, 
 Farid Zakaria <farid.m.zakaria@gmail.com>, 
 Sergei Zimmerman <sergei@zimmerman.foo>, Alejandro Colomar <alx@kernel.org>, 
 linux-api@vger.kernel.org, linux-man@vger.kernel.org, 
 John Ericson <mail@JohnEricson.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openssh-sha256; t=1797926228; l=6464;
 i=mail@JohnEricson.me; h=from:subject:message-id;
 bh=4Pitm5tBiP9L/I/p3OxqaM1Hc+txvrImgfQ4T5SaXgs=;
 b=U1NIU0lHAAAAAQAAADMAAAALc3NoLWVkMjU1MTkAAAAghiSsK0HJNL8ArLkD8hZpDncaYj5ig
 cCfQK5OKb7cUQEAAAAGcGF0YXR0AAAAAAAAAAZzaGE1MTIAAABTAAAAC3NzaC1lZDI1NTE5AAAA
 QKUQnU9FHJseecQuctBGpk8dEWkrXAlN29XMtGMajonJMfRNYu8x26gFJJHqhqQH2imu0inoLyW
 CWc1b/oYvQQI=
X-Developer-Key: i=mail@JohnEricson.me; a=openssh;
 fpr=SHA256:WOrtYhAGdLAWP8AigfIoVlLxWFnjbXf85XbhR8MKtZM

In [1] I proposed the general idea of "null namespaces", including some
preliminary code. The feedback was that I should start with one
namespace at a time. Now I am returning with the first such null
namespace.

Also in that thread, I realized that before we should land any null
mount namespace change, there would need to be some notion of null root
and current working directories. I initially had something different in
mind, but where that ended up was failfs [2], which is now landed.
That's great; it suffices for this task, so now we can get back to null
mount namespaces themselves.

The code changes are pretty simple, and I will also immediately reply (b4
I guess cannot send them together) with a man page change. The man page
change might even be best to review first, as it lays out a "spec" for
the code changes to implement.

Usage is like this:

    prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0); /* if lacking CAP_SYS_CHROOT */
    setns(FD_NULL_NS, CLONE_NEWNS);
    /* root and current working directories are now failfs */
    /* no mount commands work, there is no ambient mount tree */
    /* any other command authorized with the current mount namespace
    also fails, because there is none */

The original email gives a much fuller description of the null namespace
idea, but to briefly recap:

To me the purpose of a regular, non-null namespace is not just to
isolate a process, but to convince it that everything is "normal" ---
this is most clear perhaps with user namespaces where one process gets
"root". That is a fine feature, but sometimes there is no need to
virtualize anything for the process, and only increased isolation is
needed.

Null namespaces are meant to be for that case. The process is just as
isolated as being in a namespace --- in some cases more isolated as we
liberally make operations fail --- but there is no attempt to virtualize
anything. The process will be quite aware it is in an "abnormal"
environment where many things do not work.

It is conceptually a lot closer to FreeBSD's Capsicum "capability mode",
but instead of being a single toggle, it is implemented on a
per-namespace-type basis and in a somewhat "deeper" way (we don't really
need to worry about individual syscalls so much, the namespace
mechanisms already handle that for us).

Concretely, null mount namespaces can be compared to the recently-added
CLONE_EMPTY_MNTNS. The initial state is somewhat similar, since
CLONE_EMPTY_MNTNS starts out with nothing but nullfs. But whereas every
empty mount namespace is its own separate namespace, and usually
intended to be initialized into something richer, there are not multiple
null mount namespaces, and there is nothing to mutate into anything
else. The only way to mount anything from a null mount namespace is to
leave and enter some other (non-null) mount namespace.

This is a very much reworked version of what I originally linked in [1]
for null mount namespaces before. The coding was done with an LLM. The
actual kernel changes are quite small, and so it was easy for me to
review them though. (The tests however, I have not yet looked at as
closely. I am happy to review them more, but didn't want to block on
getting broad feedback on the change itself for that.) All the new tests
were run booting the kernel with QEMU. The first draft of the man page
changes was done by the LLM, essentially to document what it thought I
had done. I then heavily rewrote it, hopefully bringing the man pages
change back in compliance with that repo's AI policy, and also made sure
to keep the implementation and man page in sync.

----

A small note for context. I had mentioned in the original thread that I
want this change for a new process spawning interface. It is far from
ready to submit, but I have a draft of that in [3], and garbled LLM
notes in [4] linking to a branch of Nix where process spawning is done
using the new API. (I am a Nix developer. Our process spawning code is
quite complex, so it is a good test case for the flexibility of such a
feature.)

None of that needs to be read by anyone or discussed in this thread (if
and when I get those commits into a more polished shape, I will submit
patch series for them), but I am referencing it here anyways just in
case anyone is curious and wants a sneak peek.

[1]: https://lore.kernel.org/all/a49ce818-f38d-41b0-bbf7-80b8aad998b1@app.fastmail.com/
[2]: Documentation/filesystems/failfs.rst
[3]: https://github.com/Ericson2314/linux/commits/spawn-exec-split
[4]: https://github.com/Ericson2314/linux/blob/meta/PLAN.md

Signed-off-by: John Ericson <mail@JohnEricson.me>
---
John Ericson (4):
      fs/namespace: tolerate tasks with a NULL mount namespace
      lsm,landlock: add a hook for leaving a namespace without joining another
      nsproxy: let setns() enter the null mount namespace
      selftests: add null mount namespace tests

 Documentation/admin-guide/LSM/landlock.rst         |   3 +-
 Documentation/filesystems/failfs.rst               |  28 +-
 Documentation/userspace-api/landlock.rst           |   3 +-
 fs/autofs/dev-ioctl.c                              |   8 +
 fs/fsopen.c                                        |  14 +
 fs/namei.c                                         |   7 +
 fs/namespace.c                                     | 117 +++-
 fs/pidfs.c                                         |   3 +
 include/linux/lsm_hook_defs.h                      |   1 +
 include/linux/mnt_namespace.h                      |   2 +
 include/linux/security.h                           |   7 +
 include/uapi/linux/fcntl.h                         |   1 +
 kernel/nsproxy.c                                   |  51 +-
 security/landlock/ns.c                             |  34 +-
 security/security.c                                |  16 +
 tools/testing/selftests/Makefile                   |   1 +
 .../selftests/filesystems/null_mntns/.gitignore    |   2 +
 .../selftests/filesystems/null_mntns/Makefile      |   5 +
 .../filesystems/null_mntns/null_mntns_test.c       | 719 +++++++++++++++++++++
 tools/testing/selftests/landlock/ns_test.c         |  73 +++
 20 files changed, 1075 insertions(+), 20 deletions(-)
---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261222-null-mount-namespace-df2b921b4a1e

Best regards,
--  
John Ericson <John.Ericson@Obsidian.Systems>

