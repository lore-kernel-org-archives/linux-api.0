Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864788;
	b=d3s4QgzM1GzHpnQyVoHYQorZrk+Hz/NYRADwfJrdN7MXt8ncW34LlTRs3aDxwNk2q/cd
	 lWc5JaX1SYGl+IxaxzQkdkPkvMCpTGsct2Xnz0A1I5bjHrAlCQn6ClsPxMY4hiymu4szv
	 J+VpvlzsmfaOQq19Ip4UBX0+OHAB2M9bwx8lxOpjmB1jIJz/QK92gaQk9FBaUS+QapAm8
	 k1YGjj3VTHf9CTTKP888Rb85NACnvkgcZgdpB+MlyN+YoKhAY6C1rPgKZ5vLcGAoi61wl
	 US4ieHoJvxkRG9rEFHVciBL1FwOLGpxZhv8si4M2buzdIUnCvrf9CwSRjIqxpPU/ECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864788;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ZX+kqwnXrI2y81YHJEiBL3ZkoQaGA13DZ5kAA9a5vAs=;
	b=m/fGiKlct7BbVi7F/BBTLEXpT7Tb6T13PuAV+dnG50CpyUx906YynirJyHeosEBXnUPP
	 X+6MG6pPOwWoWCEnJSgnPViTsT3Jwt7drfwAH6OIxpaDNKwyjRrDt+YJUsldnJ/uSFJBl
	 8yyXhCfAXaoTan850xzn2d/eivjQQyYjK2wMmVkAp55k4JrMWIWBGDPXUf6lAoPlGgcBl
	 +yU9FlbFo5ZWq9BUf8LxCD7vKl9TVUQOAEi8Nz7t8U9yY7Nq+6Kk7Y0glrNHknPtyybRO
	 J2RrNmHTprEcx50KP4o44aAxV6xGYdAx7wLUzTlylKwZUwmfN/ElTFCL93sq5R79hmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Xz2Q5i9J;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Aj7XM9gk;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43459606A33A
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43459606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=Xz2Q5i9J;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Aj7XM9gk
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 7FF61EC023C
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:06 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 09:53:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864786; x=
	1797951186; bh=ZX+kqwnXrI2y81YHJEiBL3ZkoQaGA13DZ5kAA9a5vAs=; b=X
	z2Q5i9J7fi2hnMnmCupUrkJjBoXl/VYWv3DGLWu15yngOdYUQOfCStwcQFsXOVy0
	KJntQ1G74kofE8U6vjtP/jqqx8uks82Ba3NqAALBswRNus5bgkADCCx4z8wvlMJz
	lYAibkM+6IVL47a5YyjjFNsw0t4OpsgLkBsw91exlE+zesJZyrVHeafkNdfcKZHf
	pleV6Y+kfax5A29ki0BTpwj2CZcmrDVcyZMA06D+qWJIXkTm30ye5xxIsM/p1q8z
	PjgtEC0UUtILeKgUoGE3QPoTW/zEpnrS9v8o2Fps13VkZWzFhrmWrXLRPdAXLWCA
	oeo6KeaKFMR/vldAvCxJA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864786; x=1797951186; bh=Z
	X+kqwnXrI2y81YHJEiBL3ZkoQaGA13DZ5kAA9a5vAs=; b=Aj7XM9gkjtD8Xkvl2
	gw5HPe61QGKFSVwgRYxlRqyOxIgPUpdiDlPPdZkT5TTss1ZrKGmNaz7/11tjcVhy
	9tWg9hoK6nXqS8IMxwZ1ax4ghoKmR4R/3Ym942eXYD8fSRKuUPazWp+qwf292BwO
	zLvL8F6LB9luvGI7NxVtC2P7gziqaFOogHe/jqMbLd5yX88YeEeHoKjGu/7lNtSc
	jjI82ahISkOSwfR8OGsnegHzug1xIfVABIfaAz+E/mzcrrBLzlfq7kNgnrg5mFvM
	8/6fqw24cRmZwae+Civ4n3c60CMNhOHLhxN++N8lQ8Tcz+aDzWhMTmYKEynkD70K
	53qng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864786; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:rCjoBUGSuDlbPaldfxaRDyruvCw0jJQORh3YErZtO6iL3Nd
	aT5Pah6+hoGzTKxmmNYURkJIYPDWSLjWRa0hKJp7kwOjJR/0R7s/gKO8nnF6Da3a
	cY6d7oDY83KR/JU2Ck3FpI+G4Ny1cB9X5b+q+NhmzkaS2qdaFuQ5I4q5ocoH4Q04
	GrSQS9VRSMAwJQfXFBWfBghb0eefAXEAgBXJ+eerhg+GewLJ9Slgc+bvniqtqLc0
	U/mssMBiDmPJY9UEExun4CGYksdv5Ok3W07m05kYhgAGdsF9M/QDbT/UXN+5z4q0
	aGxglMg4UylW7XCKiVS8EgC9LPvuPNGesYMeVrA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6FF7fu/xaJujDCMAV44gvqqVrLtQINDq5ETXfEGWqo0=:tzGKtfpaRJT0rdQYchG25jb0yg9xFTp6AMuhkffekdc=;
X-ME-Sender: <xms:Uj0paxiLpMqDsvPyrw1NakD4tgMMrqpdvAt2uXFPWNMJ9C8Au2f9XQ>
    <xme:Uj0pa_YUjfjKRowqbDhkYk_F_ZeIyUmjHUIhJ8uYUCipZSIbNm41vI-R6QeYNI5Oc
    QYtfsRdNxjQv-X9SHaiuZnZFxepPZGHDUK5gw8QqmLshjfNSGBMe7Oy>
X-ME-Received: <xmr:Uj0pa5kurguFMM4UBwoTpHcl8oePbx09v89w5kFdOBq-YrHRoE-7U4wOA4WrPaYPlBSRKWZz2GdsnWtJKx_EebUq>
X-ME-Proxy-Cause: dmFkZTEbbVdMzB3yvfVhytPRzB2oCWuppo5Mp9lBEMbbBNV/+bqoaKlJvI9ocP3ESKLnGg
    lkAusuhehdU7QgX/3ZjEPkdRlvjYhjjDvzfQ0aXf5YUag4Cdkg3YXG6T9994ZD7dFk7mWH
    SSOdfdSfYc8kdLlJxI16nAp3s4G3xlBJDcbrMEtRehmjTLeUnSJF5AcOT5uoLO6+KDiZwO
    ljXsLEiF3XtXzywWCrJwoOaacZmQFe/lvG7XLIySAIg0W89o5vG9j3SrSH+PDHAL0OrlH+
    CWhZ9crD3s887OLImoq6CGA8dUU7J9uyQhmTwnpDQY5f52ZZhQEylAP6uPt4IeWAnRWFB+
    sIfXSo+ukprE5t5rocYB03PqqEJIuQtKyVWxrEhPzP/gtu0qIMOpSGQOyK3QLjLhf6d4pK
    rXtfwRXGHqjZUJ1LyQYzbBNyCVU96L9fQeP9Faw5+1lzZQwjbyiPpWLhiIvmf3Htk7MAEN
    L9B/Qs8LplnAbbrk8dKl2nTfBD/uuUg076Io7ByDuqTmE4ynehnnYWg8vOn+PkjY6XxF6x
    LFCG8H+qzoOJTuA3TbD7XmASbtS5qfQ0Pv8UHr0beVY22FFdxeerIg/yC271Kby6OKoz19
    KF24QngEW05IDxuGNhBpFPSHQXxi1s6LwTvpDZUPWQgOK4AkR990uiVLm/4Q
X-ME-Proxy: <xmx:Uj0pa1zLS1a2QysH3ARkkhu56YRVyT8pzQIYP4GdWFtHa52Mszhbpg>
    <xmx:Uj0pa_9Dd_Yjrjd3XLg3AmNF_Cmd0fFhse1cDZI6Hl0uyXyj7m-wZQ>
    <xmx:Uj0pa4DXdJaU_aRT8L7Uu92Og9EQVG2g62pjX9HpIQbpuOoaFSlA1A>
    <xmx:Uj0pa-pjUm3gXi7qyOOIvqPicCsLE8K-gsmUj8JcvfykwRN6e4LYdg>
    <xmx:Uj0paz1-7FIF2r5rJRV1ILxiuZG_KOqvdCA4o2f3bcqhSE2o8oni0RbW>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:04 -0500 (EST)
From: Tingmao Wang <m@maowtm.org>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>
Cc: Tingmao Wang <m@maowtm.org>,
	Justin Suess <utilityemal77@gmail.com>,
	Jann Horn <jannh@google.com>,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	linux-security-module@vger.kernel.org,
	Amir Goldstein <amir73il@gmail.com>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Stelian Stoian <stoianstelian33@gmail.com>,
	=?UTF-8?q?Maxime=20B=C3=A9lair?= <maxime.belair@canonical.com>,
	Juhee Kim <kimjuhi96@gmail.com>
Subject: [RFC PATCH v1 04/19] landlock: Implement uAPI for creating and committing to supervisor rulesets
Date: Mon, 21 Dec 2026 14:51:38 +0000
Message-ID: <20261221145202.843816-5-m@maowtm.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221145202.843816-1-m@maowtm.org>
References: <20261221145202.843816-1-m@maowtm.org>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add an extra landlock_create_ruleset flag LANDLOCK_CREATE_RULESET_SUPERVISOR
for creating supervisor rulesets.  Such rulesets can't be used with
landlock_restrict_self(), but can store rules by calling landlock_add_rule().

Two ioctls are introduced on supervisor rulesets:
- LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET: Create a supervisee ruleset tied
  to a given supervisor ruleset.  Supervisee rulesets can be used with
  landlock_restrict_self() normally, and can hold its own set of rules.
- LANDLOCK_IOCTL_COMMIT: Commit the "working set" of supervisor rules into
  the live, effective supervisor ruleset.

Bump ABI version to 13.

FMODE_CAN_{READ,WRITE} is used for consistency with existing code, but
otherwise it's the same as FMODE_{READ,WRITE} thanks to the dummy
read/write handlers.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---

In the previous RFC [1], the commit operation is implemented as a
landlock_add_rule() flag.  A call of it with an additional commit flag
would both add the provided rule normally to the "working set", and also
commit the entire "working set" of supervisor rules.  For this version, I
have decided to go with a standalone ioctl for commit.  This has some benefits:

- It naturally allows committing without also adding a rule, without having
  to invent some kind of "null" rule type.
- Separating the two operations means that errors are clearly attributed to
  either rule addition or commit, and even though both are idempotent
  operations, it might still be useful to avoid duplicating the rule
  addition when commit fails.  Also, when a commit operation fails, the
  rule addition operation still succeed, and we would not roll back the
  rule addition even when the overall landlock_add_rule() syscall fails
  (due to a commit error), which makes the semantic a bit weird.

[1]: https://lore.kernel.org/all/6981cdab-dcff-47fc-a236-1890f9bc9c55@maowtm.org/

 Documentation/security/landlock.rst           |  26 ++-
 .../userspace-api/ioctl/ioctl-number.rst      |   1 +
 Documentation/userspace-api/landlock.rst      |  77 ++++++
 include/uapi/linux/landlock.h                 |  80 +++++++
 security/landlock/syscalls.c                  | 219 ++++++++++++++++--
 tools/testing/selftests/landlock/base_test.c  |   4 +-
 6 files changed, 373 insertions(+), 34 deletions(-)

diff --git a/Documentation/security/landlock.rst b/Documentation/security/landlock.rst
index 8226bd0e77b6..4895134b063d 100644
--- a/Documentation/security/landlock.rst
+++ b/Documentation/security/landlock.rst
@@ -428,14 +428,14 @@ Process credential
 Ruleset and domain
 ------------------
 
-A domain is a read-only ruleset tied to a set of subjects (i.e. tasks'
-credentials).  Each time a ruleset is enforced on a task, the current domain is
-duplicated and the ruleset is imported as a new layer of rules in the new
-domain.  Indeed, once in a domain, each rule is tied to a layer level.  To
-grant access to an object, at least one rule of each layer must allow the
-requested action on the object.  A task can then only transit to a new domain
-that is the intersection of the constraints from the current domain and those
-of a ruleset provided by the task.
+A domain is a read-only (except where a supervisor ruleset is used, see below)
+ruleset tied to a set of subjects (i.e. tasks' credentials).  Each time a
+ruleset is enforced on a task, the current domain is duplicated and the ruleset
+is imported as a new layer of rules in the new domain.  Indeed, once in a
+domain, each rule is tied to a layer level.  To grant access to an object, at
+least one rule of each layer must allow the requested action on the object.  A
+task can then only transit to a new domain that is the intersection of the
+constraints from the current domain and those of a ruleset provided by the task.
 
 The definition of a subject is implicit for a task sandboxing itself, which
 makes the reasoning much easier and helps avoid pitfalls.
@@ -481,6 +481,16 @@ Trace events
 See Documentation/trace/events-landlock.rst for trace event usage and format
 details; the full event reference lives there and is not duplicated here.
 
+Supervisor
+----------
+
+With a supervisor ruleset, it is possible to dynamically update the access
+rules of sandboxed processes even after the domain is created (compiled
+under ``CONFIG_SECURITY_LANDLOCK_SUPERVISE``).
+
+.. kernel-doc:: security/landlock/supervisor.h
+    :identifiers:
+
 Additional documentation
 ========================
 
diff --git a/Documentation/userspace-api/ioctl/ioctl-number.rst b/Documentation/userspace-api/ioctl/ioctl-number.rst
index dbe462040999..620f7e0706c3 100644
--- a/Documentation/userspace-api/ioctl/ioctl-number.rst
+++ b/Documentation/userspace-api/ioctl/ioctl-number.rst
@@ -173,6 +173,7 @@ Code  Seq#    Include File                                             Comments
 'K'   all    linux/kd.h
 'L'   00-1F  linux/loop.h                                              conflict!
 'L'   10-1F  drivers/scsi/mpt3sas/mpt3sas_ctl.h                        conflict!
+'L'   20-21  linux/landlock.h
 'L'   E0-FF  linux/ppdd.h                                              encrypted disk device driver
                                                                        <http://linux01.gwdg.de/~alatham/ppdd.html>
 'M'   all    linux/soundcard.h                                         conflict!
diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 7edd54d48378..25c834f066d2 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -412,6 +412,67 @@ which is a merger of their parent one (if any) with the new ruleset.
 
 Full working code can be found in `samples/landlock/sandboxer.c`_.
 
+Supervisor rulesets
+-------------------
+
+Starting with ABI version 13, Landlock supports supervisor rulesets, which
+allow a supervisor process to dynamically modify the rules affecting
+sandboxed processes in a domain created by the supervisor.  This is useful
+for implementing interactive sandboxing where the sandbox policy can be
+updated at runtime.
+
+A supervisor ruleset is created with the
+``LANDLOCK_CREATE_RULESET_SUPERVISOR`` flag:
+
+.. code-block:: c
+
+    supervisor_fd = landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr),
+                                            LANDLOCK_CREATE_RULESET_SUPERVISOR);
+
+Rules are added to the supervisor ruleset using ``landlock_add_rule()``,
+and must be explicitly committed using the ``LANDLOCK_IOCTL_COMMIT`` ioctl.
+Any number of rules (including zero) may be added before a commit
+operation:
+
+.. code-block:: c
+
+    /* Add a rule, does not change the live policy */
+    landlock_add_rule(supervisor_fd, LANDLOCK_RULE_PATH_BENEATH,
+                      &path_beneath, 0);
+
+    /* Commit pending changes */
+    ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0);
+
+A supervisee ruleset can be obtained from a supervisor ruleset using the
+``LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET`` ioctl:
+
+.. code-block:: c
+
+    supervisee_fd = ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+
+The supervisee ruleset is then enforced in the sandboxed process using
+``landlock_restrict_self()``.  After enforcement, the supervisor process
+can update the rules by adding new rules to the supervisor ruleset and
+committing them with ``LANDLOCK_IOCTL_COMMIT``.  The committed rules will
+automatically apply to all domains using that supervisor.
+
+.. warning::
+
+    The supervisor FD carries the ability to modify the restrictions for
+    the supervised domains, therefore the supervisor should ensure this FD
+    is not exposed to any untrusted code.  ``landlock_create_ruleset()``
+    returns an ``O_CLOEXEC`` FD by default, so such an FD will disappear
+    after an exec even if unclosed, but in any case, especially if
+    untrusted code is executed without an exec, the child process should
+    close the supervisor FD explicitly.
+
+Rules can also be added to the supervisee ruleset using
+``landlock_add_rule()`` normally, and rules added this way are applied to
+later ``landlock_restrict_self()`` calls.  These rules form the "static"
+part of the domain and cannot be removed dynamically later.
+
+Full working code can be found in `samples/landlock/supervisor_sandboxer.c`_.
+
 Good practices
 --------------
 
@@ -883,6 +944,12 @@ Enforcing a ruleset
 .. kernel-doc:: security/landlock/syscalls.c
     :identifiers: sys_landlock_restrict_self
 
+Supervisor operations
+---------------------
+
+.. kernel-doc:: include/uapi/linux/landlock.h
+    :doc: supervisor_ioctls
+
 Current limitations
 ===================
 
@@ -1097,6 +1164,14 @@ reassociation (:manpage:`setns(2)`) by namespace type (see
 :manpage:`namespaces(7)`).  Creation is covered even when it returns a file
 descriptor without reassociating the caller.
 
+Supervisor rulesets (ABI < 13)
+------------------------------
+
+Starting with the Landlock ABI version 13, it is possible to create
+supervisor rulesets using the ``LANDLOCK_CREATE_RULESET_SUPERVISOR`` flag.
+Supervisor rulesets enable dynamic modification of rules in a domain.  See
+`Supervisor rulesets`_ for more details.
+
 .. _kernel_support:
 
 Kernel support
@@ -1202,3 +1277,5 @@ Additional documentation
 .. Links
 .. _samples/landlock/sandboxer.c:
    https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/samples/landlock/sandboxer.c
+.. _samples/landlock/supervisor_sandboxer.c:
+   https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/tree/samples/landlock/supervisor_sandboxer.c
diff --git a/include/uapi/linux/landlock.h b/include/uapi/linux/landlock.h
index bab3f034a793..a21c83dbf598 100644
--- a/include/uapi/linux/landlock.h
+++ b/include/uapi/linux/landlock.h
@@ -10,6 +10,7 @@
 #ifndef _UAPI_LINUX_LANDLOCK_H
 #define _UAPI_LINUX_LANDLOCK_H
 
+#include <linux/ioctl.h>
 #include <linux/types.h>
 
 /**
@@ -96,10 +97,25 @@ struct landlock_ruleset_attr {
  *
  * %LANDLOCK_CREATE_RULESET_ERRATA
  *     Get a bitmask of fixed issues for the current Landlock ABI version.
+ *
+ * %LANDLOCK_CREATE_RULESET_SUPERVISOR
+ *     Create a supervisor ruleset.  A supervisor ruleset is used to create
+ *     mutable domains where a supervisor process can modify Landlock rules
+ *     in the domain even after it is applied to other processes.  The
+ *     returned file descriptor cannot be passed to
+ *     landlock_restrict_self() directly, but can be used to obtain a
+ *     supervisee ruleset via the %LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET
+ *     ioctl, which can then be passed to landlock_restrict_self().
+ *     Rules added to the supervisor ruleset take effect only after they
+ *     are committed with the %LANDLOCK_IOCTL_COMMIT ioctl.
+ *
+ *     Applications should be careful not to expose the resulting
+ *     supervisor FD to untrusted code.
  */
 /* clang-format off */
 #define LANDLOCK_CREATE_RULESET_VERSION			(1U << 0)
 #define LANDLOCK_CREATE_RULESET_ERRATA			(1U << 1)
+#define LANDLOCK_CREATE_RULESET_SUPERVISOR		(1U << 2)
 /* clang-format on */
 
 /**
@@ -628,4 +644,68 @@ struct landlock_capability_attr {
 #define LANDLOCK_PERMISSION_NAMESPACE_USE			(1ULL << 0)
 #define LANDLOCK_PERMISSION_CAPABILITY_USE			(1ULL << 1)
 
+/**
+ * DOC: supervisor_ioctls
+ *
+ * Additional operations can be performed on supervisor ruleset FDs,
+ * acquired with ``LANDLOCK_CREATE_RULESET_SUPERVISOR``, using these
+ * IOCTLs:
+ *
+ * %LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET
+ *     Create a supervisee ruleset tied to a supervisor ruleset, and return
+ *     a file descriptor for it.  The supervisor ruleset must have been
+ *     created with %LANDLOCK_CREATE_RULESET_SUPERVISOR.  The returned
+ *     supervisee ruleset can be passed to
+ *     :manpage:`landlock_restrict_self(2)` to enforce it on the calling
+ *     thread.  The supervisor can then modify the supervisor ruleset and
+ *     commit changes using %LANDLOCK_IOCTL_COMMIT, which will affect all
+ *     domains using this supervisor.
+ *
+ *     Format:
+ *     ``int ioctl(int supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, unsigned long flags)``
+ *
+ *     Parameters:
+ *
+ *     - @supervisor_fd: File descriptor of the supervisor ruleset.
+ *     - @flags: Must be 0.
+ *
+ *     Return: A file descriptor for the newly created supervisee ruleset,
+ *     or -errno (-1 through libc ioctl wrapper with errno set) on failure:
+ *
+ *     - %EBADF: @supervisor_fd is not a valid file descriptor;
+ *     - %ENOTTY: @supervisor_fd is not a supervisor ruleset file descriptor;
+ *     - %EINVAL: @flags is not 0;
+ *     - %EPERM: @supervisor_fd has no read access;
+ *     - %ENOMEM: Out of memory;
+ *     - %EMFILE: The per-process limit on the number of open file
+ *       descriptors has been reached;
+ *     - %ENFILE: The system-wide limit on the total number of open files
+ *       has been reached.
+ *
+ * %LANDLOCK_IOCTL_COMMIT
+ *     Commit pending changes made to a supervisor ruleset.  This
+ *     atomically makes the rules in this ruleset effective in all domains
+ *     using this supervisor.
+ *
+ *     Format:
+ *     ``int ioctl(int supervisor_fd, LANDLOCK_IOCTL_COMMIT, unsigned long flags)``
+ *
+ *     Parameters:
+ *
+ *     - @supervisor_fd: File descriptor of the supervisor ruleset;
+ *     - @flags: Must be 0.
+ *
+ *     Return: 0 on success, or -errno (-1 through libc ioctl wrapper with
+ *     errno set) on failure:
+ *
+ *     - %EBADF: @supervisor_fd is not a valid file descriptor;
+ *     - %ENOTTY: @supervisor_fd is not a supervisor ruleset file descriptor;
+ *     - %EINVAL: @flags is not 0;
+ *     - %EPERM: @supervisor_fd has no write access;
+ *     - %ENOMEM: Out of memory.
+ */
+#define LANDLOCK_IOC_MAGIC			'L'
+#define LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET	_IO(LANDLOCK_IOC_MAGIC, 0x20)
+#define LANDLOCK_IOCTL_COMMIT			_IO(LANDLOCK_IOC_MAGIC, 0x21)
+
 #endif /* _UAPI_LINUX_LANDLOCK_H */
diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
index b626de558124..e37fcfc50f1b 100644
--- a/security/landlock/syscalls.c
+++ b/security/landlock/syscalls.c
@@ -40,6 +40,7 @@
 #include "ns.h"
 #include "ruleset.h"
 #include "setup.h"
+#include "supervisor.h"
 #include "tsync.h"
 
 #include <trace/events/landlock.h>
@@ -182,6 +183,136 @@ static const struct file_operations ruleset_fops = {
 	.write = fop_dummy_write,
 };
 
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+
+static long fop_supervisor_ioctl(struct file *filp, unsigned int cmd,
+				 unsigned long arg);
+
+static const struct file_operations supervisor_ruleset_fops = {
+	.release = fop_ruleset_release,
+	.read = fop_dummy_read,
+	.write = fop_dummy_write,
+	.unlocked_ioctl = fop_supervisor_ioctl,
+	/* We don't take pointer argument, so no need to compat_ioctl = compat_ptr_ioctl */
+	.compat_ioctl = fop_supervisor_ioctl,
+};
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
+/**
+ * trace_and_create_ruleset_fd - Emit the landlock_create_ruleset event for
+ *                               the given ruleset and install an anonymous
+ *                               FD for the ruleset.
+ *
+ * @ruleset: The ruleset to trace and install
+ * @is_supervisor: Whether the ruleset is a supervisor ruleset, in which
+ *                 case the fd installed will be a supervisor ruleset fd.
+ *
+ * Return: The installed file descriptor, or -errno on failure.
+ */
+static int trace_and_create_ruleset_fd(struct landlock_ruleset *ruleset,
+				       bool is_supervisor)
+{
+	/*
+	 * Emits before anon_inode_getfd() installs the file descriptor, while
+	 * the ruleset is still private to this thread: no lock is needed, and
+	 * the event cannot race a concurrent close() freeing the ruleset under
+	 * the tracepoint's BTF read.  This is the last point at which the
+	 * ruleset is guaranteed alive and unshared.
+	 */
+	trace_landlock_create_ruleset(ruleset);
+
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	if (is_supervisor) {
+		return anon_inode_getfd("[landlock-supervisor-ruleset]",
+					&supervisor_ruleset_fops, ruleset,
+					O_RDWR | O_CLOEXEC);
+	}
+#else
+	WARN_ON_ONCE(is_supervisor);
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
+	return anon_inode_getfd("[landlock-ruleset]", &ruleset_fops, ruleset,
+				O_RDWR | O_CLOEXEC);
+}
+
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+
+/**
+ * fop_supervisor_ioctl - Handle ioctl calls on supervisor rulesets
+ *
+ * @filp: The supervisor ruleset file.
+ * @cmd: The ioctl command, one of:
+ *       - LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET;
+ *       - LANDLOCK_IOCTL_COMMIT;
+ * @arg: The ioctl argument (flags, must be 0).
+ *
+ * Return: 0 or a supervisor fd, or -errno on failure.
+ */
+static long fop_supervisor_ioctl(struct file *filp, unsigned int cmd,
+				 unsigned long arg)
+{
+	struct landlock_ruleset *supervisor_ruleset;
+	struct landlock_ruleset *supervisee_ruleset;
+	struct landlock_supervisor *supervisor;
+	int supervisee_fd;
+
+	if (cmd != LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET &&
+	    cmd != LANDLOCK_IOCTL_COMMIT)
+		return -ENOTTY;
+
+	/* flags argument must be 0 */
+	if (arg != 0)
+		return -EINVAL;
+
+	if (cmd == LANDLOCK_IOCTL_COMMIT) {
+		if (!(filp->f_mode & FMODE_CAN_WRITE))
+			return -EPERM;
+
+		return landlock_commit_supervisor(filp->private_data);
+	}
+
+	/* cmd == LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET */
+
+	if (!(filp->f_mode & FMODE_CAN_READ))
+		return -EPERM;
+
+	supervisor_ruleset = filp->private_data;
+	if (WARN_ON_ONCE(!supervisor_ruleset) ||
+	    WARN_ON_ONCE(!supervisor_ruleset->supervisor))
+		return -EINVAL;
+
+	supervisor = supervisor_ruleset->supervisor;
+
+	/*
+	 * Create a new supervisee ruleset with the same handled and quieted
+	 * accesses as the supervisor ruleset.  Allowed and quieted permissions
+	 * are dynamically updatable and separate between the supervisee and
+	 * supervisor rulesets, and thus are not copied.
+	 */
+	supervisee_ruleset = landlock_create_ruleset(
+		supervisor_ruleset->layer.handled.fs,
+		supervisor_ruleset->layer.handled.net,
+		supervisor_ruleset->layer.handled.scope,
+		supervisor_ruleset->layer.handled.permissions);
+	if (IS_ERR(supervisee_ruleset))
+		return PTR_ERR(supervisee_ruleset);
+
+	/* Copy quiet masks. */
+	supervisee_ruleset->quiet_access = supervisor_ruleset->quiet_access;
+
+	/* Attach the supervisor to the supervisee ruleset */
+	landlock_get_supervisor(supervisor);
+	supervisee_ruleset->supervisor = supervisor;
+
+	/* Create a file descriptor for the supervisee ruleset */
+	supervisee_fd = trace_and_create_ruleset_fd(supervisee_ruleset, false);
+	if (supervisee_fd < 0)
+		landlock_put_ruleset(supervisee_ruleset);
+
+	return supervisee_fd;
+}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
 /*
  * The Landlock ABI version should be incremented for each new Landlock-related
  * user space visible change (e.g. Landlock syscalls).  This version should
@@ -191,7 +322,7 @@ static const struct file_operations ruleset_fops = {
  * If the change involves a fix that requires userspace awareness, also update
  * the errata documentation in Documentation/userspace-api/landlock.rst .
  */
-const int landlock_abi_version = 12;
+const int landlock_abi_version = 13;
 
 /**
  * sys_landlock_create_ruleset - Create a new ruleset
@@ -204,6 +335,7 @@ const int landlock_abi_version = 12;
  *
  *         - %LANDLOCK_CREATE_RULESET_VERSION
  *         - %LANDLOCK_CREATE_RULESET_ERRATA
+ *         - %LANDLOCK_CREATE_RULESET_SUPERVISOR
  *
  * This system call enables to create a new Landlock ruleset.
  *
@@ -219,6 +351,8 @@ const int landlock_abi_version = 12;
  * Possible returned errors are:
  *
  * - %EOPNOTSUPP: Landlock is supported by the kernel but disabled at boot time;
+ * - %EOPNOTSUPP: LANDLOCK_CREATE_RULESET_SUPERVISOR is passed but Landlock
+ *   supervisor support is not enabled in the kernel;
  * - %EINVAL: unknown @flags, access, scope, or permission, or too small @size;
  * - %EINVAL: quiet_access_fs, quiet_access_net, or quiet_scoped is not a
  *   subset of the corresponding handled_access_fs, handled_access_net, or
@@ -242,6 +376,10 @@ SYSCALL_DEFINE3(landlock_create_ruleset,
 	struct landlock_ruleset_attr ruleset_attr;
 	struct landlock_ruleset *ruleset;
 	int err, ruleset_fd;
+	bool is_supervisor;
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	struct landlock_supervisor *supervisor = NULL;
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 
 	/* Build-time checks. */
 	build_check_abi();
@@ -249,18 +387,31 @@ SYSCALL_DEFINE3(landlock_create_ruleset,
 	if (!is_initialized())
 		return -EOPNOTSUPP;
 
-	if (flags) {
+	if (flags == LANDLOCK_CREATE_RULESET_VERSION) {
 		if (attr || size)
 			return -EINVAL;
+		return landlock_abi_version;
+	}
 
-		if (flags == LANDLOCK_CREATE_RULESET_VERSION)
-			return landlock_abi_version;
-
-		if (flags == LANDLOCK_CREATE_RULESET_ERRATA)
-			return landlock_errata;
+	if (flags == LANDLOCK_CREATE_RULESET_ERRATA) {
+		if (attr || size)
+			return -EINVAL;
+		return landlock_errata;
+	}
 
+	/* For ruleset creation, any other flag is invalid */
+	if (flags & ~LANDLOCK_CREATE_RULESET_SUPERVISOR)
 		return -EINVAL;
+
+	is_supervisor = !!(flags & LANDLOCK_CREATE_RULESET_SUPERVISOR);
+
+#ifndef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	if (is_supervisor) {
+		pr_warn_once(
+			"Application requested supervisor support but this is not enabled in this kernel.\n");
+		return -EOPNOTSUPP;
 	}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 
 	/* Copies raw user space buffer. */
 	err = copy_min_struct_from_user(&ruleset_attr, sizeof(ruleset_attr),
@@ -316,18 +467,19 @@ SYSCALL_DEFINE3(landlock_create_ruleset,
 	ruleset->quiet_access.net = ruleset_attr.quiet_access_net;
 	ruleset->quiet_access.scope = ruleset_attr.quiet_scoped;
 
-	/*
-	 * Emits before anon_inode_getfd() installs the file descriptor, while
-	 * the ruleset is still private to this thread: no lock is needed, and
-	 * the event cannot race a concurrent close() freeing the ruleset under
-	 * the tracepoint's BTF read.  This is the last point at which the
-	 * ruleset is guaranteed alive and unshared.
-	 */
-	trace_landlock_create_ruleset(ruleset);
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	/* Create supervisor if requested */
+	if (is_supervisor) {
+		supervisor = landlock_create_supervisor();
+		if (IS_ERR(supervisor)) {
+			landlock_put_ruleset(ruleset);
+			return PTR_ERR(supervisor);
+		}
+		ruleset->supervisor = supervisor;
+	}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 
-	/* Creates anonymous FD referring to the ruleset. */
-	ruleset_fd = anon_inode_getfd("[landlock-ruleset]", &ruleset_fops,
-				      ruleset, O_RDWR | O_CLOEXEC);
+	ruleset_fd = trace_and_create_ruleset_fd(ruleset, is_supervisor);
 	if (ruleset_fd < 0)
 		landlock_put_ruleset(ruleset);
 	return ruleset_fd;
@@ -336,19 +488,36 @@ SYSCALL_DEFINE3(landlock_create_ruleset,
 /*
  * Returns an owned ruleset from a FD. It is thus needed to call
  * landlock_put_ruleset() on the return value.
+ *
+ * By default, this function accepts both supervisor and supervisee
+ * rulesets (both reference a ruleset, and rules can be added to each end
+ * separately).  A caller that wants to only allow one type of ruleset can
+ * pass in the expected struct file_operations.  If expected_fd_type is not
+ * NULL, a mismatched FD type is rejected with -EBADFD.
  */
-static struct landlock_ruleset *get_ruleset_from_fd(const int fd,
-						    const fmode_t mode)
+static struct landlock_ruleset *
+get_ruleset_from_fd(const int fd, const fmode_t mode,
+		    const struct file_operations *const expected_fd_type)
 {
 	CLASS(fd, ruleset_f)(fd);
 	struct landlock_ruleset *ruleset;
+	const struct file_operations *f_op;
 
 	if (fd_empty(ruleset_f))
 		return ERR_PTR(-EBADF);
 
-	/* Checks FD type and access right. */
-	if (fd_file(ruleset_f)->f_op != &ruleset_fops)
+	f_op = fd_file(ruleset_f)->f_op;
+	/* Check fd type */
+	if (f_op != &ruleset_fops
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	    && f_op != &supervisor_ruleset_fops
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+	)
 		return ERR_PTR(-EBADFD);
+	if (expected_fd_type && f_op != expected_fd_type)
+		return ERR_PTR(-EBADFD);
+
+	/* Check access */
 	if (!(fd_file(ruleset_f)->f_mode & mode))
 		return ERR_PTR(-EPERM);
 	ruleset = fd_file(ruleset_f)->private_data;
@@ -683,7 +852,7 @@ SYSCALL_DEFINE4(landlock_add_rule, const int, ruleset_fd,
 		return -EINVAL;
 
 	/* Gets and checks the ruleset. */
-	ruleset = get_ruleset_from_fd(ruleset_fd, FMODE_CAN_WRITE);
+	ruleset = get_ruleset_from_fd(ruleset_fd, FMODE_CAN_WRITE, NULL);
 	if (IS_ERR(ruleset))
 		return PTR_ERR(ruleset);
 
@@ -731,6 +900,7 @@ SYSCALL_DEFINE4(landlock_add_rule, const int, ruleset_fd,
  * - %EINVAL: @flags contains an unknown bit.
  * - %EBADF: @ruleset_fd is not a file descriptor for the current thread;
  * - %EBADFD: @ruleset_fd is not a ruleset file descriptor;
+ * - %EBADFD: @ruleset_fd is a supervisor ruleset;
  * - %EPERM: @ruleset_fd has no read access to the underlying ruleset, or
  *   %LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS is not set while the current thread
  *   is not running with no_new_privs and doesn't have %CAP_SYS_ADMIN in its
@@ -787,7 +957,8 @@ SYSCALL_DEFINE2(landlock_restrict_self, const int, ruleset_fd, const __u32,
 	      (flags & ~LANDLOCK_RESTRICT_SELF_TSYNC) ==
 		      LANDLOCK_RESTRICT_SELF_LOG_SUBDOMAINS_OFF)) {
 		/* Gets and checks the ruleset. */
-		ruleset = get_ruleset_from_fd(ruleset_fd, FMODE_CAN_READ);
+		ruleset = get_ruleset_from_fd(ruleset_fd, FMODE_CAN_READ,
+					      &ruleset_fops);
 		if (IS_ERR(ruleset))
 			return PTR_ERR(ruleset);
 	}
diff --git a/tools/testing/selftests/landlock/base_test.c b/tools/testing/selftests/landlock/base_test.c
index 9a1d5b8aacb8..3b4c54acb127 100644
--- a/tools/testing/selftests/landlock/base_test.c
+++ b/tools/testing/selftests/landlock/base_test.c
@@ -76,7 +76,7 @@ TEST(abi_version)
 	const struct landlock_ruleset_attr ruleset_attr = {
 		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
 	};
-	ASSERT_EQ(12, landlock_create_ruleset(NULL, 0,
+	ASSERT_EQ(13, landlock_create_ruleset(NULL, 0,
 					      LANDLOCK_CREATE_RULESET_VERSION));
 
 	ASSERT_EQ(-1, landlock_create_ruleset(&ruleset_attr, 0,
@@ -166,7 +166,7 @@ TEST(ruleset_with_unknown_permission)
 /* Tests ordering of syscall argument checks. */
 TEST(create_ruleset_checks_ordering)
 {
-	const int last_flag = LANDLOCK_CREATE_RULESET_ERRATA;
+	const int last_flag = LANDLOCK_CREATE_RULESET_SUPERVISOR;
 	const int invalid_flag = last_flag << 1;
 	int ruleset_fd;
 	const struct landlock_ruleset_attr ruleset_attr = {
-- 
2.56.1

