Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864777;
	b=avgGIvMyKM7SAV9gQPO2zFvUw5aBk4GjFYO86F9JQgKJ5hi/HP6O4I/RHtg1nN6DB2W4
	 r2fkcx+3MpAGBu1xVAHJUGyztQZJonVWy0sTaEDriGMu6QgUoGUsKBWl+XSCeSg1Bvxg2
	 PdsZsMgEAihEL93F0Yu1edtB7FjgtAbm6JgD94YGiQib3MyDu1Fq6jiDThoZkR8fKNxTc
	 wknnsLloy9tv2Ko1Ugtj1EJpMBwGP/iOm9gmmI9tSKPngVedyhVCi9lqaFLrcPIr2qCQm
	 uQ6td7+89Yh+WiTIWAOQxymve9zBYGYpBHmyKiy7/o0T77SteRsdan5CHbgcPrgYpfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864777;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0o/P3/REpUZPCC2YKz3lnG5rigHbvpdZaX+eehMHOdk=;
	b=wSn3RVVsR8UyMalZm6zPBGpw7yvwNc66TchDAe6sfjxD1bJ/scTTDErxIFaD62uNxR7Q
	 H2TACM58AWSDeEAQUmHm3vv9/qD7mjKFmoHH3X9W3mzVvlZH+yFB+kADdsYKYGM2AtV0Q
	 qyf8KeNLinDXdviuPi/A3fFtxS6B8WidyGSQwu3lnkNXZVKkt/wLLJTs3mMql8e+5/h4D
	 zNRvL8MQY/Kg17/Aa8V0ljf2gTNrl/w0MWbO6WzsSVLPL579ZkSa/Tk5Q/tOKHMIhrkC0
	 kbUgxfOkEU0cy76jHYxury3CIuQ9uzLdVY/U2guvcxJqPtErV/TkcsXgZuHy6kj1WvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=FSU9IS8x;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z5elrUgF;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B32606A31A
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B32606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=FSU9IS8x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z5elrUgF
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id EAA46EC023E
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:52:55 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 09:52:55 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797864775; x=1797951175; bh=0o
	/P3/REpUZPCC2YKz3lnG5rigHbvpdZaX+eehMHOdk=; b=FSU9IS8xEAl+aIX+N4
	qVHC6KBS9KaiNnd8SMvb000dXkoT82S8PcEzI+pkEwelL/aH+easO3afBwN2726b
	vE456cJeJ+GeOOCewv1uNFaXk0Qv4hDBgli//XzJ6/M96Cc1jdfLcGDRoXMqVASX
	t0Eff1RyOgB1x/fTbXUyERso65vJFr1j/EAvyzDY7/YLeN0/jDpRJrC2NxZCOd/x
	o0Z8oa4nwS6PfhVkr6mD+pWlFpzy/4KW8a9Q6isRQRYkmpiecBukf8tWoRIfFgGp
	FckmO1CBhvBwymvhLFAqa3I53f5i3UINcUN4mXA+IvhQFwCwL9niYw0tHXHIwWdQ
	oUrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797864775; x=1797951175; bh=0o/P3/REpUZPCC2YKz3lnG5rigHb
	vpdZaX+eehMHOdk=; b=Z5elrUgF5UhAhG5r4rZsS0lvF86Mf2nkSrHu68YtJe9w
	wqJVkb4tlUFafI/4x4WgBWwWcG1Ok38ZSmtjNxLNxd0bY+IgiTky6A7UuHHQ3vJJ
	vi5mU1uQQY70BK1zCnDINAivcFSHqmhHVyx/1+zzdXyNmfn9gO/Bk/UiCzgMgGrX
	WTSe7yULFsaopy0ICbR8blgqxJmr4E8B4npIO6xskNd4ZrEYxLQyAPXsdb5wBhbe
	ehaTEeh8A1nOfhrFeG0KQvV2fMzPW2PJ3DbH3eSqDTg5pmI5gvJ4quF/vdEICumw
	6NkhxMUVoTxTK7k2wyM1MjrHVgMH6mAkBrex+MKluA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864775; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:fa4xC+3WhEKeLxKjI87P7EA+/wcbxBnme+lIbVYLW/DXY/L
	mo9EUth2Fgj80LIqWHDsN0t3VJ7Invt6jcROirtFbFJ1dUBwSgu4ycFcxSKOR5WV
	Gstp2rqN2DKx7shzLNsxVMkCQ0TRGSNJpJOXSc5I8RoSU4kj+c4vMlbptytYmCo4
	xOTcpwfq6XdPn6CRguwtGwykvBL6+X6i8LANOYXAbgkvC2YhVKA5TF32iWfEzVHN
	LjOOVUPGwW1ltJdXGgCHbc9qRSK5l3KwSH1jQlLRGQDIlN6vhRCsl55LGaHdR05O
	zJj04/TT3rpuQQLMNkQc/EW1K/42fpDbae3iTsQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:mBEQ6ntWEV6Y+WjIlkmpDh8OpA4tBY1H8drcsy0o5M8=:1h4zecL7vWYgKbjyfR/YvvPmj7U1VGh2WAViu1c8L6I=;
X-ME-Sender: <xms:Rj0pa5BULEhSXGKi1Phmm8G8we6x63atAZ8GcrF1Jqf6svwq-V2oBg>
    <xme:Rj0paw6t_zRcr_F3Y5xRFlbDASz3WrciS2VE8U0F4eg5T0-A7AxdblSRGVYgMZADr
    chBRRTuDwfbKWpzngpAaL22zLXqAPNghBoEItBPwxIZNUx13Xh-FWg>
X-ME-Received: <xmr:Rj0pa9GAPsOli7SEtmOfmuKbKpT6uOeuKiHF2rKReC7-Ut2F2ikHYmHbzLAvnL2e1yZt1E2TdTGjXGhexk1AdNuJ>
X-ME-Proxy-Cause: dmFkZTFLtpjf9l+63V51DHTS8s+VEyvigwsVvaxhhwSKrg0zBrvl20eSrpM29+bpWuYk/i
    CJUfG6aXBrdLiZ4vgDy0A6qHCATHTI0Yg30tpocBP3ooWAb5GJV6IwQchZAc9fAJWyCPX+
    ACjl3j2s2+dKaLNpLoQOf2NU9Kx74NpHOzn9w/9bgKPpqGNBtNxUwT37FzWEkp0XV7ziUJ
    19QbWdlVNgqErzfc+jARIW9cMbx8W3o2xWtbv6zA0Jt9fG84fkXBi0fp3F4T445VN1JCmg
    KFJmnorIB2v5z9u14LDPUz7LLSJP/jSWY5CAub85TfgIaShZkuT4baksld6mL4zxNQJUCB
    8tXT43Yx3kBZqQlr0HXZ3W7ODSt56LQr81rNwFKOTdx4KIF3NWtgmzsyl4F9XtiufzIYgc
    9yA3PuREzA4PESGA2gGogfon475LXbk5DT4Oo0uVmT11enA/Z6hvpUsiKqrnSV293tz6bN
    YZDPznVmL5rvxk0O8ZE5qCBncFUd9VCHxr9qbXu93HVHfz5UAC2X8Q33Ra23Iwz/yNUoIE
    cTRqHLBJXN3iWavay6dzAL94OS2x0hO9tUISc2HOC8z2MMxQxjy1Vu7+QVQsISLvtsUeb+
    U8tiaAk8NQY8Ap/gQTc+84WtOMHUFwnGoFbjHMUR2m9p2MTbvZ6EjZXzU90w
X-ME-Proxy: <xmx:Rj0pazQdPYSsz2_aAYZcVDh8I4aflKNi4oJt0L1BUE8alF4gOJX7XA>
    <xmx:Rj0pa_cs3xhJ-e7iuprKykmc9wJIt-wTQL4lQ6gA-mZBf1w89K1bNg>
    <xmx:Rj0paxjZoWykZ-oXYbiv9xISKckTwU8RqXlBcjBWHa8kQwydi8Q4Xg>
    <xmx:Rj0pa6KhClYNru8KUWq3PD3idPG5skn6Q1OWhd1lE2N6k8R3-FyHDQ>
    <xmx:Rz0pa_WJpAazX_99bpQosZ1P2weddnMw_oudMbnB0Cg2ktJ6n4m6wPGR>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:52:52 -0500 (EST)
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
Subject: [RFC PATCH v1 00/19] Landlock: mutable domains
Date: Mon, 21 Dec 2026 14:51:34 +0000
Message-ID: <20261221145202.843816-1-m@maowtm.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Back in October I presented the proposals for adding supervisor features to
Landlock [1], in which I described two remaining stages of work: mutable
domains, and supervisor notification.  This patch series implements mutable
domains, which can be useful on its own, while the supervisor notification
work will follow in a future series.

v0: https://lore.kernel.org/all/6981cdab-dcff-47fc-a236-1890f9bc9c55@maowtm.org/

The motivations listed in [1] and [2] (back in 2025) are still relevant.
In addition to that, sandboxing of AI runtimes has become a pressing topic,
and various approaches to achieve dynamic detection and permissions have
popped up, e.g. with eBPF, seccomp-unotify, overlayfs or bind mounts [3, 4,
1].  This series is part of the Landlock Supervise project, to enable any
unprivileged application to create interactive sandboxes through Landlock,
without resorting to syscall introspection like seccomp-unotify or ptrace.

Patch 14 implements a basic demo sandboxer that dynamically reloads
Landlock FS rules from a config file, for example:

    root@7-4-0-rc5-dev-00052-gf623fd9a1c47 ~# cat /config.yaml
    # Allow read-only access to system paths
    ro /usr
    ro /lib
    ro /etc

    rw /dev/null # useful for shells
    rw /proc # ptrace control still limits access to other processes

    rw /config.yaml # for ease of demo, obviously you wouldn't do this for real

    root@7-4-0-rc5-dev-00052-gf623fd9a1c47 ~# /supervisor_sandboxer /config.yaml bash
    Supervisor: Added read access for /usr
    Supervisor: Added read access for /lib
    Supervisor: Added read access for /etc
    Supervisor: Added read-write access for /dev/null
    Supervisor: Added read-write access for /proc
    Supervisor: Added read-write access for /config.yaml
    Supervisor: Config reloaded, 6 rules active
    Supervisor: Child process started (PID 375)
    Supervisor: Monitoring config file for changes...
    Executing the sandboxed command...
    root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# echo test > /tmp/test
    bash: /tmp/test: Permission denied
    root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# echo 'rw /tmp' >> /config.yaml
    Supervisor: Config file changed, reloading rules...
    Supervisor: Added read-write access for /tmp
    Supervisor: Config reloaded, 7 rules active
    root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# echo test > /tmp/test
    root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# cat /tmp/test
    test
    root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# truncate -s -8 /config.yaml
    Supervisor: Config file changed, reloading rules...
    Supervisor: Removed all access for /tmp
    Supervisor: Config reloaded, 6 rules active
    root@7-4-0-rc5-dev-00052-gf623fd9a1c47:/# echo test > /tmp/test
    bash: /tmp/test: Permission denied

The overall architecture remains the same as v0, which has been discussed
previously with Mickaël, and was presented in [1].  We introduce the
concept of "supervisor" and "supervisee" rulesets, where rules in the
supervisee ruleset are flattened into the domain after
landlock_restrict_self(), but rule updates in the supervisor ruleset can be
"committed" into an already active domain dynamically.  The two rulesets
internally have the same sets of handled and quieted access and scope bits.
When an access request is evaluated for processes in such supervised
domains, the access is allowed if, for each layer, either the supervisee or
the supervisor ruleset of that layer allows the access.

It is worth noting that, with this patch series, even though the rules in a
Landlock domain are mutable, restricting into a domain is still
irreversible, and there is no way for a restricted process to gain
additional access without cooperation from the supervisor (as defined by
who holds the supervisor FD) of the layer that denied the access.  A
supervisor cannot "override" previous layers - access is still denied if an
earlier layer does not grant access, even if a later layer's supervisor
ruleset allows it.

[1]: https://www.youtube.com/watch?v=cCfP9cwRdD8
[2]: https://lore.kernel.org/all/cover.1741047969.git.m@maowtm.org/
[3]: https://arxiv.org/pdf/2611.41839
[4]: https://github.com/multikernel/sandlock


(Hidden) kernel config
----------------------

I've decided for this series to follow what CONFIG_SECURITY_LANDLOCK_LOG
does, and introduced a new config CONFIG_SECURITY_LANDLOCK_SUPERVISE that
is just an alias for SECURITY_LANDLOCK_LOG, although now that I think about
it, mutable domains alone do not really depend on the logging
infrastructure, only notifications (and even that might be written in a way
that does not require bringing in the logging / tracing code?).  I've
decided to keep it for now for this RFC but can remove it if it turns out
to be unnecessary.


uAPI
----

The following Landlock uAPI changes are introduced:

- landlock_create_ruleset() now accepts a LANDLOCK_CREATE_RULESET_SUPERVISOR
  flag that will cause it to create a supervisor ruleset FD (as opposed to
  a regular ruleset FD).

- A supervisor ruleset FD can be used with landlock_add_rule() but not
  landlock_restrict_self().  It can also be used with ioctl() with the
  following commands:
  - LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET to get a FD for a new supervisee
    ruleset tied to this supervisor ruleset.
  - LANDLOCK_IOCTL_COMMIT to commit pending supervisor ruleset changes so
    that they become effective in domains tied with the supervisor.

- For all kinds of rulesets, landlock_add_rule() now accepts the
  LANDLOCK_ADD_RULE_INTERSECT flag, which will cause it to remove any
  accesses already present in the matching rule in this ruleset that are
  not listed by the caller in the provided rule_attr.

LANDLOCK_IOCTL_COMMIT is new in this version.  It was originally proposed
that we will have a LANDLOCK_ADD_RULE_COMMIT_SUPERVISOR flag for this, but
I've decided that having a separate ioctl is cleaner.  See the notes on
patch 4 for more detailed rationale.

Example usage:

    /*
     * This landlock_ruleset_attr controls the handled/quiet/scope bits for
     * this layer (internally shared by both the supervisor and supervisee
     * rulesets).
     */
    struct landlock_ruleset_attr attr = {
        .handled_access_fs = ...,
        /* ... */
    };

    /* All FDs returned by landlock_create_ruleset() default to CLOEXEC */
    int supervisor_fd = landlock_create_ruleset(
        &attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
    if (supervisor_fd < 0)
        perror("landlock_create_ruleset");

    /*
     * supervisor_fd can then be passed to landlock_add_rule, but it does not
     * work with landlock_restrict_self.  Not working for restrict_self means
     * that if a sandboxer accidentally passes the supervisor fd to the child,
     * it would not work in the same way as the supervisee fd, and therefore
     * the error is more discoverable.
     */
     if (landlock_add_rule(supervisor_fd, ...) < 0)
        perror("landlock_add_rule");

     /*
      * Any changes to the supervisor ruleset must be committed, even before
      * any child calls landlock_restrict_self().  Without committing, the
      * supervisor ruleset still behaves as if it is empty.
      */
     if (ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, /* flags= */ 0) < 0)
        perror("ioctl(LANDLOCK_IOCTL_COMMIT)");

    /* Creates the supervisee ruleset */
    int supervisee_fd = ioctl(supervisor_fd,
            LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, /* flags= */ 0);
    if (supervisee_fd < 0)
        perror("ioctl(LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET)");

    pid_t child = fork();
    if (child == 0) {
        /* The supervisor should not leak supervisor_fd to any untrusted code. */
        close(supervisor_fd);
        if (landlock_restrict_self(supervisee_fd, LANDLOCK_RESTRICT_SELF_NO_NEW_PRIVS) < 0) {
            perror("landlock_restrict_self");
            exit(EXIT_FAILURE);
        }
        execve(...);
        perror("execve");
    } else {
        close(supervisee_fd);
        /*
         * Here, the supervisor can add rules via landlock_add_rule(), Or
         * remove rules via landlock_add_rule() with
         * LANDLOCK_ADD_RULE_INTERSECT.
         *
         * Added rules don't come into effect until a commit is performed.
         */
         if (ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, /* flags= */ 0) < 0)
            perror("ioctl(LANDLOCK_IOCTL_COMMIT)");
    }


Optional accesses
-----------------

Optional access (truncate and ioctl) handling is tricky and has multiple
options, but this series takes the most straightforward approach where an
FD's optional accesses are completely determined at FD open time, and even
when future supervisor rules allow more optional access on a file, already
opened FDs are not affected and optional accesses which were not granted
initially will still be denied.

As such, no changes specifically for optional accesses are needed in this
series.  The rest of this section describes motivation and what we can do
for notifications in the future.

Initially, I considered supporting dynamic allowing of optional access on
an already open FD by rechecking the supervisor ruleset committed rules.
The motivation for this was to allow a supervisor, once the notification
feature lands, to dynamically find out about requested optional accesses
(probably more relevant for ioctl, whereas truncate permission is usually
granted along with write).  However, neither way I can think of to do this
is clean enough:

- We can redo the path walk on an attempted but denied optional access, but
  if the file is moved in between opening and this access evaluation, the
  resulting semantic becomes inconsistent with the non-supervised case
  (e.g.  the existing FD will "gain" optional accesses that are on the
  destination directory as supervisor rules, and this will happen
  regardless of whether the rule was there to begin with, or added after
  the FD open, even though currently with regular rulesets, this does not
  let that FD gain the originally denied optional accesses).  An uncareful
  implementation can also result in regular rulesets behaving this way too.

- On a file open in a supervised domain, we can store the landlock objects in
  the path from the leaf inode to the root, and on optional access
  evaluation, re-check the supervisor rules for all these objects in the
  current domain. This is also problematic because it requires allocating a
  potentially unbounded length array on file open.

Therefore I'm now leaning towards an approach where we do not try to
dynamically apply rule changes to an opened file's optional accesses, and
instead we always allow optional accesses allowed at the time the file was
open (from supervisor and supervisee rulesets), and when we later implement
notification, have a separate notification type and approval mechanism for
requested optional accesses on existing FDs that is completely separate
from rulesets.  For example, at file open time, for each optional access,
if the only layers denying the access are supervised layers which do not
have that file's optional access quieted, we store a bitmask of layers that
denied that access, and on attempt to use the optional access, we ask these
supervisors for "approval", after which the landlock_file_security is
updated with any approvals (and supervisor cannot "take away" such
approvals).  The supervisor can then use its own policy to decide what
happens to moved files etc.


Self supervision
----------------

I'm not sure whether we should do anything to prevent "self supervision",
where a restricted process still has the supervisor FD and can make rule
modifications / approve more accesses for itself.  It is not very hard to
do (essentially we check at LANDLOCK_IOCTL_COMMIT time that the caller is
not in a Landlock domain supervised by the supervisor it is trying to
commit to), but I think it can be argued that this might be a useful
feature for non-security use cases, and with a proper user space library
(which users are encouraged to use anyway, over raw syscalls) that knows to
close the supervisor FD after landlock_restrict_self(), plus the fact that
FDs returned by landlock_create_ruleset() are O_CLOEXEC, and a supervisor
FD cannot be used with landlock_restrict_self() anyway, the likelihood of
an unintentional exposure of a supervisor FD to an untrusted child is low.

Non-security use cases I can think of include an application using this
feature (plus the future notification feature) to track what files it
itself (or library code it runs) needs access to, writing succinct Landlock
selftests for this feature that do not require cooperation between two
threads, etc.

An uncareful application doing self-supervision may deadlock on itself if
the approval path requires further Landlock access, but this is not a
concern for the kernel as these tasks are always killable, and an
application can already deadlock itself by waiting on pipes etc, so we're
not introducing any novel state here.


How will this work with notifications later?
--------------------------------------------

Merging this alone will permanently create a mode to use Landlock with
supervisors where the supervisor does not actually listen for
notifications, which means that notifications thus have to have another
enablement flag.  This is not a big problem tho, because Landlock always
has to handle the case where nobody is receiving notifications anyway (e.g.
all supervisor FDs closed).  We could later introduce a flag like
LANDLOCK_CREATE_RULESET_NOTIFICATION (must be used with
LANDLOCK_CREATE_RULESET_SUPERVISOR) to enable notifications.

The question of uAPI shape with notifications as written in [v0] still
stands.  In addition to that, as I've mentioned in the talk [1], while
mutable domains work perfectly with io_uring, making blocking notifications
work with io_uring is more involved.

[v0]: https://lore.kernel.org/all/6981cdab-dcff-47fc-a236-1890f9bc9c55@maowtm.org/
[1]: https://www.youtube.com/watch?v=cCfP9cwRdD8


Performance
-----------

This series should not regress performance for regular (non-supervised)
domains, thanks to fast paths for non-supervised case based on a flag in
the landlock_hierarchy (see e.g. the check_paths() wrapper).  A brief
benchmark showed that for non-supervised domains, the difference between
the base kernel and one with this series applied is within noise (~10 ns).
I can do a more proper benchmark if needed, running on bare metal with no
neighbouring loads etc.

Overhead for supervised domains is roughly 20ns, out of ~800 ns total for
the openat() on paths of 29 depth.  (This overhead does not depend on the
depth.)


Other changes
-------------

A supervisor now cannot be in multiple layers within the same domain, to
ensure reasonable atomic semantics and remove edge cases for future
notification work.  Trying to call landlock_restrict_self() with a
supervisee ruleset tied to a supervisor that is already tied to a layer in
the current Landlock domain returns EINVAL.

Tingmao Wang (19):
  landlock: Define structure and config option for supervisor
  landlock: Split inherit_tree into copy_rules and copy_ruleset
  landlock: Implement the commit operation for a supervisor ruleset
  landlock: Implement uAPI for creating and committing to supervisor
    rulesets
  landlock: Tie shared supervisor state with domains
  landlock: move arguments for is_access_to_paths_allowed() into a
    struct
  landlock: Refactor find_rule(domain) as
    landlock_find_rule(landlock_rules)
  landlock: Check supervisor ruleset for non-refer FS accesses
  landlock: Check supervisor ruleset for FS refer access
  landlock: Check supervisor ruleset for network access
  landlock: Check supervisor ruleset for cap and ns permissions
  landlock: Implement LANDLOCK_ADD_RULE_INTERSECT
  landlock: Add tracing for the intersect flag
  samples/landlock: Update sandboxer and add supervisor_sandboxer
  selftests/landlock: Add tests for basic operation of supervisor
    rulesets
  selftests/landlock: Add supervisor tests for FS rules
  selftests/landlock: Add supervisor tests for net rules
  selftests/landlock: Add supervisor tests for permission rules
  selftests/landlock: Add tests for LANDLOCK_ADD_RULE_INTERSECT on
    non-supervised rulesets

 Documentation/security/landlock.rst           |   26 +-
 .../userspace-api/ioctl/ioctl-number.rst      |    1 +
 Documentation/userspace-api/landlock.rst      |   77 ++
 include/trace/events/landlock.h               |   19 +-
 include/uapi/linux/landlock.h                 |   91 ++
 samples/landlock/.gitignore                   |    1 +
 samples/landlock/Makefile                     |    2 +-
 samples/landlock/sandboxer.c                  |    8 +-
 samples/landlock/supervisor_sandboxer.c       |  674 ++++++++++
 security/landlock/Kconfig                     |    6 +
 security/landlock/Makefile                    |    3 +
 security/landlock/domain.c                    |  202 ++-
 security/landlock/domain.h                    |  100 +-
 security/landlock/fs.c                        |  469 ++++---
 security/landlock/log.c                       |   45 +-
 security/landlock/net.c                       |   14 +
 security/landlock/ruleset.c                   |  477 ++++++-
 security/landlock/ruleset.h                   |   17 +
 security/landlock/supervisor.c                |  490 +++++++
 security/landlock/supervisor.h                |  182 +++
 security/landlock/syscalls.c                  |  297 ++++-
 tools/testing/selftests/landlock/base_test.c  |    4 +-
 tools/testing/selftests/landlock/cap_test.c   |  356 +++++-
 tools/testing/selftests/landlock/fs_test.c    | 1127 +++++++++++++++++
 tools/testing/selftests/landlock/net_test.c   |  446 +++++++
 tools/testing/selftests/landlock/ns_test.c    |  299 ++++-
 .../selftests/landlock/supervisor_test.c      |  206 +++
 tools/testing/selftests/landlock/trace.h      |    6 +-
 .../selftests/landlock/trace_fs_test.c        |   26 +-
 tools/testing/selftests/landlock/trace_test.c |   23 +-
 30 files changed, 5370 insertions(+), 324 deletions(-)
 create mode 100644 samples/landlock/supervisor_sandboxer.c
 create mode 100644 security/landlock/supervisor.c
 create mode 100644 security/landlock/supervisor.h
 create mode 100644 tools/testing/selftests/landlock/supervisor_test.c


base-commit: 72f1b2f6248c1dad29624e0eee904310fce09adf
prerequisite-message-id: <20261221144714.842853-1-m@maowtm.org>
-- 
2.56.1
