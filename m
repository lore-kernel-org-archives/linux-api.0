Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864820;
	b=xqv2C4MtSSdI6nwDicJPA/t64G0E6L30QiseS6D2MWAiRKvuP38bogPYHSnBNh44J0/7
	 vOggcozKWSA8xrxBG6IQ5T4zl0oQrGU1UfHeduVHXmap74GTCzd4NuInLY3I7wzQi/paS
	 4GismymcoY8lQrHRj4uFEAveWuT+4T5s91IYOqkEmGGPS4LObPF8KicSbCyXzErtuS9SE
	 bNB9B2JpWTOrudoDAcXjRcHdJt8eJh4NXWspLijOXz++O7eXM8eutKdH5RJ0CTz5hIS6+
	 /q5vVCzR5Utg5SLE+QONdZyqLKuTh1+q+1ssAo8MwbmtX9zSTdtnU/cpoiYoAqe05WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864820;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=zLHShwScw/fdqop0HT/TPYKgJ5zaqWBTLGi3TnKb2jg=;
	b=FtsBR5+zlQYBKo+0MLEpTibtfEZIKUXJC+kvPXPifDdRw/wTesiGHwI1joAnsdpuyC1C
	 a42YRLKRxzEG0PXlSrZq+ljijAmU1wJBu8++8j2ULNQ6zw2WSWbvYSFt/TZp48bYMI1Sl
	 g/RYamWpziFWV985kA/AJe8XyfdEP2XHE56li8l0ExndWMPeNT6kaj8VF6aFVkZNlENph
	 1XbUA70Ilh+cdE7UdqnRe9EADSiFYEjWlmJL3Oh/5qM44M7oX1C3B6HtSFCvRqfYBHHV3
	 nGTXl0S1Hyn1LoxEXpATBsfPt6L7p7DOdYvNUnDyLUDP4xOrXVsjmWCpgvW/DhdvfeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b="P8G1N/l2";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j+D575SZ;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A234606A68A
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A234606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=P8G1N/l2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j+D575SZ
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id F4002EC023F
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 09:53:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864817; x=
	1797951217; bh=zLHShwScw/fdqop0HT/TPYKgJ5zaqWBTLGi3TnKb2jg=; b=P
	8G1N/l2hNWDCZk4FupMHZw5WoDVOh52Bms02sD7IbL5NrtZkZbw1YnP415FSsZIo
	MBMs5gBui/1lKsa/pR2FuhbOohKd7I0hvBlvCtSlIRjzFoKbjFl8j+MnKMZGeqHG
	BdPLU1ZkxepLdmp9UiM+51voQDaQdFEnnc9XFPv7rcFqHolLvvPuSeVW+WHdHXbp
	MTiSMI45ZA7ox6cHNuMphUo7lIYLNW6Wq7yueP4ivYwof5g/3lvuOYHfplM+cnZZ
	61v6+ryHj71CTNe+G+2XEkZE8a94zzyw61kFI+crskYTFab3Ylutov/w1NeF+3Ti
	rXQaUBWgnLm5C79e8yRvw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864817; x=1797951217; bh=z
	LHShwScw/fdqop0HT/TPYKgJ5zaqWBTLGi3TnKb2jg=; b=j+D575SZw0xXIXM+P
	pSSaE76Bk07OIXIuqnsBvZozlzT0g3AOc31Lfme9qlvHUXSSMQwzXi5TN6aWWyQn
	D/NXoEorvJ5ic32gIgPRliPsWQgYwYgvcjDczlGn4qXB0IpMnX0MoUxiFWWCIZEp
	4XnQ8aBgGJScGAI4DKsVtTmrBgYjRphVBSsIAoU6/3Zze3WhcnwRarU1W9rOmlDB
	JxJNKiezzvjRn78t2B8tRR8uhbUtq2X5HezH7Z/ptAtsenepGRQUX0slNoK2NJGl
	XyHPYlwytHpCk+DsYi3WPeKlZE0RwBGicVZD4gNPdsUtTKDleCbFrI2wIVGzZauC
	bkXMA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864817; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:qO0glYZLRMyO16H1ECQ9Q28XbJ6z5WfzaIDqmlnv4ZGhyEI
	3YO0jlEo4tNfCQVR2K7ToUHa6ZUiI29hnJmqtUfP2ghltjCkNhEaU1Dzj8skx6ID
	5/wHN7JEbtc5+N+033pfzTzvTTyyxjM7/qJxhqkrqvhxIwkMeWACsg7rkwQEv71r
	UROKKTYc+mW5jfmEBJkGwqrb9OyTiIjIeJhPdhzd8xKGFnNx5BahJ4bXItG4NEeB
	bIs1fvCtir0QvaHokgcFeAGEmB0RxWupHgveFQyL0gdarPxo7mqDyx32cFq/hqIX
	R24OVq1Nth9uRSVLgSx7b0nBZ+yuRXmS9roZ6sg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Ol1kRErY7uOSXUKSpvTii0TBtHBzZeC24od2sjtAkmI=:szmQG5chqC0U4vcIR/8ZKCbWN6zQ/GhShhfkr0euOGI=;
X-ME-Sender: <xms:cT0pa6BnV8LfuejQ0ao__rD_TJXoPAPzF8xye3sF3W8xQ9c1Y4WTDg>
    <xme:cT0pa94qN19h6GwI8boslv-2o-XnBryvd-TdHmaQb2F7jem0NFgm5-nOsyKU0z_Yl
    XoZmFoGn7xLqYzmEubB7eSaZe-iJo4_2hb4EQtk9AYwGuNPk7TU9R1Z>
X-ME-Received: <xmr:cT0pa2Hyp_NYJG__1Dg9cUSrM68zMKArHBWoJRw6UFuFKRR5Gvhh_c4hK6Qk8ai8lFdI6YaEf7VCgbjF7vw7V9kA>
X-ME-Proxy-Cause: dmFkZTE2dwOrADxX/2AjvjcSxnjdvcG0hk3v75dIyvUQMC2Pq9sDskcEgliafU6ycmCp27
    yendlXYGEtZ63vWpUo4WTZyPdOHna4dEBT2oEsqeRsX2FDOZ2dudwF3dpVU/uXRy6PPhq9
    yNmoPgKIn5Adg6WizhjZi8WHn+tpX0aye7EBdBSgGL3q+obzPeon6JG870gKkkTVn8O5jU
    ATrd77+CcqMM2ko3GTvBXxiQVcBcH85J+xBNXu7mlNpWcyrGl9295DElD3td+rUbr9K6gF
    l7Vo5y2FJvGvm22qgSau9JlGTLeK8ZZp9p6/yncrvvQCdc7jQNz1/Bhy2i/YK9rrO2tFZa
    PmeZYh2GqPlBOsdfRZNMXJVSjbpdTORui/LQDRv2hDW44i7IbHNPlzsi8N27g1XgqbGnaN
    vZhhEywW8u6pq3VCUYfiHV3N24IjFU9KguNaI++SqwNHAPG1bLtZpCRgdJQDrJlc4C43Wj
    EcDrQ65hpEo0/Rlz6pbTGRqval8HfGiSj1rpCpkP4rVk6mKbTqbnpTFDbVLcGpfvNxn0Bq
    nH9vqqIbs0ayPdDnstmfWuYekf84IsknZkR01ntPUh+Qw6Anv6egvb/gr5cMT4w1cGMzYC
    uvE7G2ftZGPcxMNsNfoOfWkrlEoGPxyRTW7nmXhioc5gurZxMsviPhByLzvA
X-ME-Proxy: <xmx:cT0pa4TX6W1Yf9n-3ZxD16YO9ZuqdQDREnA_ZpF2CSd5iK2SQoCTnA>
    <xmx:cT0pawdhjujuYoQHuC2kfmNWKxXoLfm_yGZzahBukMgk_otR6m-24Q>
    <xmx:cT0pa-hjwSHlzs8gSCV3boawGy4W2MMrCQGaJia-d19IXT9-z0rgCw>
    <xmx:cT0pazKc7yJpimzog4qxdiSsxRalI8bwVifthw9z3LB2egCnzOWalA>
    <xmx:cT0pa4Von9mXswNBaGaiTsYkcfp7Jf_lbEUkPuJEcWOWpKddEBgWOfiS>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:35 -0500 (EST)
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
Subject: [RFC PATCH v1 16/19] selftests/landlock: Add supervisor tests for FS rules
Date: Mon, 21 Dec 2026 14:51:50 +0000
Message-ID: <20261221145202.843816-17-m@maowtm.org>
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

Add some test cases to check that supervisor ruleset behaves correctly as
established. Except for two tests that actually operates the supervisor
ruleset from a parent process and test access in a forked child, the rest
of these tests rely on being able to "self-supervise", i.e. the supervisor
ruleset FD is retained after landlock_restrict_self(), and is used to alter
the rules on the current test process, without actually needing a separate
supervisor process.

Assisted-by: LLM
Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 tools/testing/selftests/landlock/fs_test.c | 1063 ++++++++++++++++++++
 1 file changed, 1063 insertions(+)

diff --git a/tools/testing/selftests/landlock/fs_test.c b/tools/testing/selftests/landlock/fs_test.c
index 26acf6435b27..807c31f0f25c 100644
--- a/tools/testing/selftests/landlock/fs_test.c
+++ b/tools/testing/selftests/landlock/fs_test.c
@@ -2473,6 +2473,701 @@ TEST_F_FORK(layout1, rename_dir)
 	ASSERT_EQ(0, rmdir(dir_s1d3));
 }
 
+static void run_dynamic_update_child(struct __test_metadata *const _metadata,
+				     const int supervisee_fd,
+				     const int ready_fd, const int go_fd)
+{
+	char buf;
+
+	/* Check that you can't actually commit from supervisee_fd */
+	EXPECT_EQ(-1, ioctl(supervisee_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(ENOTTY, errno);
+
+	enforce_ruleset(_metadata, supervisee_fd);
+
+	/* Phase 1: rule added for dir_s1d2, but not committed yet. */
+	EXPECT_EQ(EACCES, test_open(dir_s1d2, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(EACCES, test_open(dir_s1d1, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d2, O_RDONLY));
+
+	/*
+	 * Check that you can't commit with a supervisee ruleset again.  Adding
+	 * a rule to the supervisee ruleset after enforcement and trying to
+	 * commit must fail with ENOTTY and also must not take effect.
+	 */
+	add_path_beneath(_metadata, supervisee_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 file1_s1d2, 0);
+	EXPECT_EQ(-1, ioctl(supervisee_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(ENOTTY, errno);
+	EXPECT_EQ(EACCES, test_open(file1_s1d2, O_RDONLY));
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	ASSERT_EQ(1, write(ready_fd, "1", 1));
+	ASSERT_EQ(1, read(go_fd, &buf, 1));
+
+	/* Phase 2: after first commit (dir_s1d2 allowed). */
+	EXPECT_EQ(0, test_open(dir_s1d2, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(EACCES, test_open(dir_s1d1, O_RDONLY | O_DIRECTORY));
+
+	ASSERT_EQ(1, write(ready_fd, "2", 1));
+	ASSERT_EQ(1, read(go_fd, &buf, 1));
+
+	/* Phase 3: rule added for dir_s1d1, but not committed yet. */
+	EXPECT_EQ(0, test_open(dir_s1d2, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(EACCES, test_open(dir_s1d1, O_RDONLY | O_DIRECTORY));
+
+	ASSERT_EQ(1, write(ready_fd, "3", 1));
+	ASSERT_EQ(1, read(go_fd, &buf, 1));
+
+	/* Phase 4: after second commit (both dir_s1d2 and dir_s1d1 allowed). */
+	EXPECT_EQ(0, test_open(dir_s1d2, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(0, test_open(dir_s1d1, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(EACCES, test_open(dir_s2d1, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d2, O_RDONLY));
+
+	ASSERT_EQ(0, close(ready_fd));
+	ASSERT_EQ(0, close(go_fd));
+}
+
+TEST_F(layout1, supervisor_dynamic_rule_update)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_DIR |
+				     LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	int supervisor_fd, supervisee_fd;
+	int pipe_parent_to_child[2], pipe_child_to_parent[2];
+	pid_t child;
+	int status;
+	char buf;
+
+	supervisor_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr),
+					LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	ASSERT_EQ(0, pipe2(pipe_parent_to_child, O_CLOEXEC));
+	ASSERT_EQ(0, pipe2(pipe_child_to_parent, O_CLOEXEC));
+
+	/* Add initial rule for dir_s1d2 without committing yet. */
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_DIR,
+			 dir_s1d2, 0);
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	child = fork();
+	ASSERT_LE(0, child);
+	if (child == 0) {
+		EXPECT_EQ(0, close(pipe_parent_to_child[1]));
+		EXPECT_EQ(0, close(pipe_child_to_parent[0]));
+		EXPECT_EQ(0, close(supervisor_fd));
+
+		run_dynamic_update_child(_metadata, supervisee_fd,
+					 pipe_child_to_parent[1],
+					 pipe_parent_to_child[0]);
+		_exit(_metadata->exit_code);
+	}
+
+	ASSERT_EQ(0, close(pipe_parent_to_child[0]));
+	ASSERT_EQ(0, close(pipe_child_to_parent[1]));
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* Phase 1 -> 2: commit initial dir_s1d2 rule. */
+	ASSERT_EQ(1, read(pipe_child_to_parent[0], &buf, 1));
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	ASSERT_EQ(1, write(pipe_parent_to_child[1], "1", 1));
+
+	/* Phase 2 -> 3: add dir_s1d1 rule without committing. */
+	ASSERT_EQ(1, read(pipe_child_to_parent[0], &buf, 1));
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_DIR,
+			 dir_s1d1, 0);
+	ASSERT_EQ(1, write(pipe_parent_to_child[1], "2", 1));
+
+	/* Phase 3 -> 4: commit dir_s1d1 rule. */
+	ASSERT_EQ(1, read(pipe_child_to_parent[0], &buf, 1));
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	ASSERT_EQ(1, write(pipe_parent_to_child[1], "3", 1));
+
+	ASSERT_EQ(0, close(pipe_child_to_parent[0]));
+	ASSERT_EQ(0, close(pipe_parent_to_child[1]));
+
+	ASSERT_EQ(child, waitpid(child, &status, 0));
+	ASSERT_EQ(1, WIFEXITED(status));
+	ASSERT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+struct shared_supervisor_case {
+	const char *static_allowed;
+	const char *static_denied;
+	int below_fd;
+	int above_fd;
+	int expected_s2d2_after_commit;
+};
+
+static void
+run_shared_supervisor_child(struct __test_metadata *const _metadata,
+			    const struct shared_supervisor_case *const tc,
+			    const int supervisee_fd, const int ready_fd,
+			    const int go_fd)
+{
+	char buf;
+
+	if (tc->below_fd >= 0)
+		enforce_ruleset(_metadata, tc->below_fd);
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+	if (tc->above_fd >= 0)
+		enforce_ruleset(_metadata, tc->above_fd);
+
+	/* Phase 1: before the shared supervisor commits dynamic rules. */
+	EXPECT_EQ(0, test_open(tc->static_allowed, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(tc->static_denied, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s2d2, O_RDONLY));
+
+	/* Signal parent that Phase 1 checks completed, then wait for commit. */
+	ASSERT_EQ(1, write(ready_fd, "1", 1));
+	ASSERT_EQ(0, close(ready_fd));
+	ASSERT_EQ(0, read(go_fd, &buf, 1));
+	ASSERT_EQ(0, close(go_fd));
+
+	/* Phase 2: after supervisor commits READ_FILE on dir_s2d1. */
+	EXPECT_EQ(0, test_open(tc->static_allowed, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(tc->static_denied, O_RDONLY));
+	EXPECT_EQ(0, test_open(file1_s2d1, O_RDONLY));
+	EXPECT_EQ(tc->expected_s2d2_after_commit,
+		  test_open(file1_s2d2, O_RDONLY));
+}
+
+TEST_F(layout1, supervisor_shared_unrelated_domains)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	const struct rule rules_all[] = {
+		{
+			.path = TMP_DIR,
+			.access = LANDLOCK_ACCESS_FS_READ_FILE,
+		},
+		{},
+	};
+	const struct rule rules_partial[] = {
+		{
+			.path = dir_s1d1,
+			.access = LANDLOCK_ACCESS_FS_READ_FILE,
+		},
+		{
+			.path = file1_s2d1,
+			.access = LANDLOCK_ACCESS_FS_READ_FILE,
+		},
+		{},
+	};
+	int supervisor_fd, plain_all_fd, plain_partial_fd;
+	int supervisee_fds[4], ready_pipes[4][2], go_pipe[2];
+	pid_t children[4];
+	char buf;
+	size_t i, j;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	plain_all_fd = create_ruleset(_metadata, LANDLOCK_ACCESS_FS_READ_FILE,
+				      rules_all);
+	plain_partial_fd = create_ruleset(
+		_metadata, LANDLOCK_ACCESS_FS_READ_FILE, rules_partial);
+
+	/*
+	 * Four unrelated domains sharing one supervisor via distinct
+	 * supervisee rulesets at different layer heights:
+	 * 0, 1: same depth (layer 0) with different static rules
+	 * 2:    supervisor above an unsupervised layer (layer 1)
+	 * 3:    supervisor below an unsupervised layer (layer 0, layer 1 on top)
+	 */
+	const struct shared_supervisor_case cases[4] = {
+		{
+			.static_allowed = file1_s1d1,
+			.static_denied = file2_s1d1,
+			.below_fd = -1,
+			.above_fd = -1,
+			.expected_s2d2_after_commit = 0,
+		},
+		{
+			.static_allowed = file2_s1d1,
+			.static_denied = file1_s1d1,
+			.below_fd = -1,
+			.above_fd = -1,
+			.expected_s2d2_after_commit = 0,
+		},
+		{
+			.static_allowed = file1_s1d2,
+			.static_denied = file1_s1d1,
+			.below_fd = plain_all_fd,
+			.above_fd = -1,
+			.expected_s2d2_after_commit = 0,
+		},
+		{
+			.static_allowed = file2_s1d2,
+			.static_denied = file1_s1d1,
+			.below_fd = -1,
+			.above_fd = plain_partial_fd,
+			.expected_s2d2_after_commit = EACCES,
+		},
+	};
+
+	ASSERT_EQ(0, pipe2(go_pipe, O_CLOEXEC));
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		supervisee_fds[i] = ioctl(supervisor_fd,
+					  LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET,
+					  0);
+		ASSERT_LE(0, supervisee_fds[i]);
+		add_path_beneath(_metadata, supervisee_fds[i],
+				 LANDLOCK_ACCESS_FS_READ_FILE,
+				 cases[i].static_allowed, 0);
+		ASSERT_EQ(0, pipe2(ready_pipes[i], O_CLOEXEC));
+	}
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		children[i] = fork();
+		ASSERT_LE(0, children[i]);
+		if (children[i] == 0) {
+			EXPECT_EQ(0, close(supervisor_fd));
+			EXPECT_EQ(0, close(go_pipe[1]));
+			for (j = 0; j < ARRAY_SIZE(cases); j++) {
+				EXPECT_EQ(0, close(ready_pipes[j][0]));
+				if (j != i) {
+					EXPECT_EQ(0, close(ready_pipes[j][1]));
+					EXPECT_EQ(0, close(supervisee_fds[j]));
+				}
+			}
+			run_shared_supervisor_child(_metadata, &cases[i],
+						    supervisee_fds[i],
+						    ready_pipes[i][1],
+						    go_pipe[0]);
+			EXPECT_EQ(0, close(plain_partial_fd));
+			EXPECT_EQ(0, close(plain_all_fd));
+			_exit(_metadata->exit_code);
+		}
+	}
+
+	ASSERT_EQ(0, close(go_pipe[0]));
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		ASSERT_EQ(0, close(ready_pipes[i][1]));
+		ASSERT_EQ(0, close(supervisee_fds[i]));
+	}
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		ASSERT_EQ(1, read(ready_pipes[i][0], &buf, 1));
+		ASSERT_EQ(0, close(ready_pipes[i][0]));
+	}
+
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 dir_s2d1, 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/* Wake all children by closing the shared broadcast pipe. */
+	ASSERT_EQ(0, close(go_pipe[1]));
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		int status;
+
+		ASSERT_EQ(children[i], waitpid(children[i], &status, 0));
+		ASSERT_EQ(1, WIFEXITED(status));
+		ASSERT_EQ(EXIT_SUCCESS, WEXITSTATUS(status));
+	}
+
+	ASSERT_EQ(0, close(plain_partial_fd));
+	ASSERT_EQ(0, close(plain_all_fd));
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+static const __u64 access_refer = LANDLOCK_ACCESS_FS_REFER |
+				  LANDLOCK_ACCESS_FS_MAKE_REG |
+				  LANDLOCK_ACCESS_FS_REMOVE_FILE;
+
+TEST_F(layout1, supervisor_refer_parent_grants)
+{
+	const __u64 branch_access = access_refer & ~LANDLOCK_ACCESS_FS_REFER;
+	const struct landlock_ruleset_attr attr1 = {
+		.handled_access_fs = access_refer |
+				     LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	const struct landlock_ruleset_attr attr2 = {
+		.handled_access_fs = access_refer,
+	};
+	int supervisor_fd, supervisee_fd, supervisor2_fd, supervisee2_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr1, sizeof(attr1), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	add_path_beneath(_metadata, supervisor_fd, branch_access, dir_s1d2, 0);
+	add_path_beneath(_metadata, supervisor_fd, branch_access, dir_s2d2, 0);
+	/* The common pathwalk must find this grant above the test mount. */
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_REFER,
+			 "/", 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* Exercise two distinct supervisors stacked across domain layers. */
+	supervisor2_fd = landlock_create_ruleset(
+		&attr2, sizeof(attr2), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	ASSERT_LE(0, supervisor2_fd);
+	supervisee2_fd =
+		ioctl(supervisor2_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee2_fd);
+	add_path_beneath(_metadata, supervisor2_fd, branch_access, dir_s1d1, 0);
+	add_path_beneath(_metadata, supervisor2_fd, branch_access, dir_s2d1, 0);
+	add_path_beneath(_metadata, supervisor2_fd, LANDLOCK_ACCESS_FS_REFER,
+			 TMP_DIR, 0);
+
+	enforce_ruleset(_metadata, supervisee2_fd);
+
+	/* Uncommitted second supervisor must still deny. */
+	ASSERT_EQ(-1, rename(file1_s1d2, file2_s1d2));
+	ASSERT_EQ(EACCES, errno);
+
+	ASSERT_EQ(0, ioctl(supervisor2_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/* First supervisor still denies dir_s1d1 even though second allows it. */
+	ASSERT_EQ(-1, rename(file1_s1d1, file1_s2d2));
+	ASSERT_EQ(EACCES, errno);
+	ASSERT_EQ(0, rename(file1_s1d2, file2_s1d2));
+	ASSERT_EQ(0, unlink(file2_s2d3));
+	ASSERT_EQ(0, link(file2_s1d2, file2_s2d3));
+	ASSERT_EQ(0, rename(file2_s1d2, file1_s2d2));
+
+	ASSERT_EQ(0, close(supervisee2_fd));
+	ASSERT_EQ(0, close(supervisor2_fd));
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+TEST_F(layout1, supervisor_refer_destination_gain)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = access_refer |
+				     LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	int supervisor_fd, supervisee_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	add_path_beneath(_metadata, supervisee_fd, access_refer, TMP_DIR, 0);
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 dir_s2d2, 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	ASSERT_EQ(0, unlink(file2_s2d3));
+	/* READ_FILE is not needed to rename/link, but gaining it is forbidden. */
+	ASSERT_EQ(-1, link(file1_s1d2, file2_s2d3));
+	ASSERT_EQ(EXDEV, errno);
+	ASSERT_EQ(-1, rename(file1_s1d2, file1_s2d2));
+	ASSERT_EQ(EXDEV, errno);
+
+	/* A grant on the source inode already permits the destination access. */
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 file1_s1d2, 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	ASSERT_EQ(0, link(file1_s1d2, file2_s2d3));
+	ASSERT_EQ(0, rename(file1_s1d2, file1_s2d2));
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+TEST_F(layout1, supervisor_refer_exchange_child_grant)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = access_refer |
+				     LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	int supervisor_fd, supervisee_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	add_path_beneath(_metadata, supervisee_fd, access_refer, TMP_DIR, 0);
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 dir_s1d2, 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* The second child would gain READ_FILE by moving into dir_s1d2. */
+	ASSERT_EQ(-1, renameat2(AT_FDCWD, file1_s1d2, AT_FDCWD, file1_s2d2,
+				RENAME_EXCHANGE));
+	ASSERT_EQ(EXDEV, errno);
+
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 file1_s2d2, 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	ASSERT_EQ(0, renameat2(AT_FDCWD, file1_s1d2, AT_FDCWD, file1_s2d2,
+			       RENAME_EXCHANGE));
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+/* clang-format off */
+FIXTURE(supervisor_intersect) {};
+/* clang-format on */
+
+FIXTURE_VARIANT(supervisor_intersect)
+{
+	const __u64 intersect_access;
+	const int expect_read;
+	const int expect_write;
+	const int expect_read_dir;
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_intersect, keep_read) {
+	/* clang-format on */
+	.intersect_access = LANDLOCK_ACCESS_FS_READ_FILE,
+	.expect_read = 0,
+	.expect_write = EACCES,
+	.expect_read_dir = EACCES,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_intersect, intersect_with_ungranted) {
+	/* clang-format on */
+	.intersect_access = LANDLOCK_ACCESS_FS_READ_FILE |
+			    LANDLOCK_ACCESS_FS_READ_DIR,
+	.expect_read = 0,
+	.expect_write = EACCES,
+	.expect_read_dir = EACCES,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_intersect, disjoint_ungranted) {
+	/* clang-format on */
+	.intersect_access = LANDLOCK_ACCESS_FS_READ_DIR,
+	.expect_read = EACCES,
+	.expect_write = EACCES,
+	.expect_read_dir = EACCES,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_intersect, remove_all) {
+	/* clang-format on */
+	.intersect_access = 0,
+	.expect_read = EACCES,
+	.expect_write = EACCES,
+	.expect_read_dir = EACCES,
+};
+
+FIXTURE_SETUP(supervisor_intersect)
+{
+	prepare_layout(_metadata);
+	create_layout1(_metadata);
+}
+
+FIXTURE_TEARDOWN_PARENT(supervisor_intersect)
+{
+	remove_layout1(_metadata);
+	cleanup_layout(_metadata);
+}
+
+TEST_F(supervisor_intersect, intersect_rules)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE |
+				     LANDLOCK_ACCESS_FS_WRITE_FILE |
+				     LANDLOCK_ACCESS_FS_READ_DIR,
+	};
+	struct landlock_path_beneath_attr unhandled = {
+		.allowed_access = LANDLOCK_ACCESS_FS_EXECUTE,
+	};
+	int supervisor_fd, supervisee_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	/* Add READ_FILE | WRITE_FILE on dir_s1d1 (READ_DIR not granted). */
+	add_path_beneath(_metadata, supervisor_fd,
+			 LANDLOCK_ACCESS_FS_READ_FILE |
+				 LANDLOCK_ACCESS_FS_WRITE_FILE,
+			 dir_s1d1, 0);
+
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* Before commit: nothing allowed yet. */
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(dir_s1d1, O_RDONLY | O_DIRECTORY));
+
+	/* After first commit: read and write allowed on dir_s1d1. */
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(0, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(0, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(dir_s1d1, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDONLY));
+
+	/* Intersecting with an unhandled access right must fail with EINVAL. */
+	unhandled.parent_fd = open(dir_s1d1, O_PATH | O_CLOEXEC);
+	ASSERT_LE(0, unhandled.parent_fd);
+	EXPECT_EQ(-1,
+		  landlock_add_rule(supervisor_fd, LANDLOCK_RULE_PATH_BENEATH,
+				    &unhandled, LANDLOCK_ADD_RULE_INTERSECT));
+	EXPECT_EQ(EINVAL, errno);
+	ASSERT_EQ(0, close(unhandled.parent_fd));
+
+	/*
+	 * Intersecting a path with no existing rule must succeed without
+	 * granting access.
+	 */
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 dir_s2d1, LANDLOCK_ADD_RULE_INTERSECT);
+
+	/* Intersect dir_s1d1 with the variant's access mask. */
+	add_path_beneath(_metadata, supervisor_fd, variant->intersect_access,
+			 dir_s1d1, LANDLOCK_ADD_RULE_INTERSECT);
+
+	/* Before commit: previous grants still apply. */
+	EXPECT_EQ(0, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(0, test_open(file1_s1d1, O_WRONLY));
+
+	/* After commit: intersected access rights take effect. */
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(variant->expect_read, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(variant->expect_write, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(variant->expect_read_dir,
+		  test_open(dir_s1d1, O_RDONLY | O_DIRECTORY));
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDONLY));
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+/* clang-format off */
+FIXTURE(supervisor_layer_order) {};
+/* clang-format on */
+
+FIXTURE_VARIANT(supervisor_layer_order)
+{
+	const bool supervised_first;
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_layer_order, supervised_first) {
+	/* clang-format on */
+	.supervised_first = true,
+};
+
+/* clang-format off */
+FIXTURE_VARIANT_ADD(supervisor_layer_order, unsupervised_first) {
+	/* clang-format on */
+	.supervised_first = false,
+};
+
+FIXTURE_SETUP(supervisor_layer_order)
+{
+	prepare_layout(_metadata);
+	create_layout1(_metadata);
+}
+
+FIXTURE_TEARDOWN_PARENT(supervisor_layer_order)
+{
+	remove_layout1(_metadata);
+	cleanup_layout(_metadata);
+}
+
+/*
+ * Supervised layer A grants READ_FILE only on leaf file1_s1d2 while
+ * unsupervised layer B grants READ_FILE only on ancestor dir_s1d1.
+ * Access to file1_s1d2 must succeed in both layer order.
+ */
+TEST_F(supervisor_layer_order, leaf_and_ancestor)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	const struct rule ancestor_rules[] = {
+		{
+			.path = dir_s1d1,
+			.access = LANDLOCK_ACCESS_FS_READ_FILE,
+		},
+		{},
+	};
+	int supervisor_fd, supervisee_fd, plain_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	plain_fd = create_ruleset(_metadata, LANDLOCK_ACCESS_FS_READ_FILE,
+				  ancestor_rules);
+
+	if (variant->supervised_first) {
+		enforce_ruleset(_metadata, supervisee_fd);
+		enforce_ruleset(_metadata, plain_fd);
+	} else {
+		enforce_ruleset(_metadata, plain_fd);
+		enforce_ruleset(_metadata, supervisee_fd);
+	}
+	ASSERT_EQ(0, close(plain_fd));
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* Before supervisor commits leaf grant, file1_s1d2 is denied. */
+	EXPECT_EQ(EACCES, test_open(file1_s1d2, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+
+	/* Supervisor grants READ_FILE only on leaf file1_s1d2. */
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_READ_FILE,
+			 file1_s1d2, 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/*
+	 * Leaf grant (supervised) + ancestor grant (unsupervised) together
+	 * allow file1_s1d2, regardless of which layer is inner or outer.
+	 */
+	EXPECT_EQ(0, test_open(file1_s1d2, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDONLY));
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
 TEST_F_FORK(layout1, reparent_refer)
 {
 	const struct rule layer1[] = {
@@ -4416,6 +5111,133 @@ TEST_F_FORK(layout1, named_unix_domain_socket_ioctl)
 	EXPECT_EQ(0, close(srv_fd));
 }
 
+/*
+ * Optional accesses (TRUNCATE) are evaluated when opening a file and remain
+ * fixed on the opened file descriptor across later supervisor commits, while
+ * path-based truncate(2) and subsequent open(2) calls see updated rules.
+ */
+TEST_F(layout1, supervisor_optional_truncate)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_WRITE_FILE |
+				     LANDLOCK_ACCESS_FS_TRUNCATE,
+	};
+	int supervisor_fd, supervisee_fd;
+	int fd_before, fd_after, fd_revoked;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	/* Allow opening for write, but not truncating. */
+	add_path_beneath(_metadata, supervisee_fd,
+			 LANDLOCK_ACCESS_FS_WRITE_FILE, dir_s1d1, 0);
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	fd_before = open(file1_s1d1, O_WRONLY | O_CLOEXEC);
+	ASSERT_LE(0, fd_before);
+	EXPECT_EQ(EACCES, test_ftruncate(fd_before));
+	EXPECT_EQ(EACCES, test_truncate(file1_s1d1));
+
+	/* Grant TRUNCATE via supervisor and commit. */
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_TRUNCATE,
+			 dir_s1d1, 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/* Already-opened FD does not gain TRUNCATE; path and new FD do. */
+	EXPECT_EQ(EACCES, test_ftruncate(fd_before));
+	EXPECT_EQ(0, test_truncate(file1_s1d1));
+
+	fd_after = open(file1_s1d1, O_WRONLY | O_CLOEXEC);
+	ASSERT_LE(0, fd_after);
+	EXPECT_EQ(0, test_ftruncate(fd_after));
+
+	/* Revoke TRUNCATE via supervisor and commit. */
+	add_path_beneath(_metadata, supervisor_fd, 0, dir_s1d1,
+			 LANDLOCK_ADD_RULE_INTERSECT);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/* Already-opened FD retains TRUNCATE; path and new FD are denied. */
+	EXPECT_EQ(0, test_ftruncate(fd_after));
+	EXPECT_EQ(EACCES, test_truncate(file1_s1d1));
+
+	fd_revoked = open(file1_s1d1, O_WRONLY | O_CLOEXEC);
+	ASSERT_LE(0, fd_revoked);
+	EXPECT_EQ(EACCES, test_ftruncate(fd_revoked));
+
+	ASSERT_EQ(0, close(fd_revoked));
+	ASSERT_EQ(0, close(fd_after));
+	ASSERT_EQ(0, close(fd_before));
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+/*
+ * Optional accesses (IOCTL_DEV) are evaluated when opening a device file and
+ * remain fixed on the opened file descriptor across later supervisor commits,
+ * while subsequent open(2) calls see updated rules.
+ */
+TEST(supervisor_optional_ioctl_dev)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_IOCTL_DEV,
+	};
+	int supervisor_fd, supervisee_fd;
+	int fd_before, fd_after, fd_revoked;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	fd_before = open("/dev/zero", O_RDWR | O_CLOEXEC);
+	ASSERT_LE(0, fd_before);
+	EXPECT_EQ(EACCES, test_fionread_ioctl(fd_before));
+
+	/* Grant IOCTL_DEV on /dev via supervisor and commit. */
+	add_path_beneath(_metadata, supervisor_fd, LANDLOCK_ACCESS_FS_IOCTL_DEV,
+			 "/dev", 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/* Already-opened FD does not gain IOCTL_DEV; new FD does. */
+	EXPECT_EQ(EACCES, test_fionread_ioctl(fd_before));
+
+	fd_after = open("/dev/zero", O_RDWR | O_CLOEXEC);
+	ASSERT_LE(0, fd_after);
+	EXPECT_EQ(0, test_fionread_ioctl(fd_after));
+
+	/* Revoke IOCTL_DEV on /dev via supervisor and commit. */
+	add_path_beneath(_metadata, supervisor_fd, 0, "/dev",
+			 LANDLOCK_ADD_RULE_INTERSECT);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/* Already-opened FD retains IOCTL_DEV; new FD is denied. */
+	EXPECT_EQ(0, test_fionread_ioctl(fd_after));
+
+	fd_revoked = open("/dev/zero", O_RDWR | O_CLOEXEC);
+	ASSERT_LE(0, fd_revoked);
+	EXPECT_EQ(EACCES, test_fionread_ioctl(fd_revoked));
+
+	ASSERT_EQ(0, close(fd_revoked));
+	ASSERT_EQ(0, close(fd_after));
+	ASSERT_EQ(0, close(fd_before));
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
 /* clang-format off */
 FIXTURE(ioctl) {};
 
@@ -8071,6 +8893,247 @@ TEST_F(audit_layout1, mount)
 	EXPECT_EQ(1, records.domain);
 }
 
+TEST_F(audit_layout1, supervisor_quiet_dynamic)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE |
+				     LANDLOCK_ACCESS_FS_WRITE_FILE,
+		.quiet_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	struct audit_records records = {};
+	int supervisor_fd, supervisee_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	/* Quiet-only rule on supervisee for dir_s2d1. */
+	add_path_beneath(_metadata, supervisee_fd, 0, dir_s2d1,
+			 LANDLOCK_ADD_RULE_QUIET);
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* Supervisee quiet rule suppresses READ_FILE log immediately. */
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDONLY));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* WRITE_FILE is not in quiet_access_fs, so it is still logged. */
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_WRONLY));
+	EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd,
+				    "fs\\.write_file", file1_s2d1));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Before adding supervisor quiet rule, dir_s1d1 denial is logged. */
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd, "fs\\.read_file",
+				    file1_s1d1));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Adding supervisor quiet rule without commit must not quiet yet. */
+	add_path_beneath(_metadata, supervisor_fd, 0, dir_s1d1,
+			 LANDLOCK_ADD_RULE_QUIET);
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd, "fs\\.read_file",
+				    file1_s1d1));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* After commit, supervisor quiet rule suppresses READ_FILE logs. */
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d2, O_RDONLY));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Non-quieted access (WRITE_FILE) or O_RDWR must still be logged. */
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd,
+				    "fs\\.write_file", file1_s1d1));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDWR));
+	EXPECT_EQ(0,
+		  matches_log_fs(_metadata, self->audit_fd,
+				 "fs\\.write_file,fs\\.read_file", file1_s1d1));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+TEST_F(audit_layout1, supervisor_quiet_combined)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE |
+				     LANDLOCK_ACCESS_FS_WRITE_FILE,
+		.quiet_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	struct audit_records records = {};
+	int supervisor_fd, supervisee_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	/*
+	 * dir_s1d1: supervisee grants WRITE_FILE (not quiet); supervisor will
+	 * later contribute QUIET.
+	 * dir_s2d1: supervisee contributes QUIET (no access); supervisor will
+	 * later grant WRITE_FILE (not quiet).
+	 */
+	add_path_beneath(_metadata, supervisee_fd,
+			 LANDLOCK_ACCESS_FS_WRITE_FILE, dir_s1d1, 0);
+	add_path_beneath(_metadata, supervisee_fd, 0, dir_s2d1,
+			 LANDLOCK_ADD_RULE_QUIET);
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	/* On dir_s1d1, O_RDWR is blocked only by READ_FILE and logged. */
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDWR));
+	EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd, "fs\\.read_file",
+				    file1_s1d1));
+	/* On dir_s2d1, O_RDWR is blocked by WRITE_FILE|READ_FILE and logged. */
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDWR));
+	EXPECT_EQ(0,
+		  matches_log_fs(_metadata, self->audit_fd,
+				 "fs\\.write_file,fs\\.read_file", file1_s2d1));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/* Supervisor contributes QUIET on dir_s1d1 and WRITE_FILE on dir_s2d1. */
+	add_path_beneath(_metadata, supervisor_fd, 0, dir_s1d1,
+			 LANDLOCK_ADD_RULE_QUIET);
+	add_path_beneath(_metadata, supervisor_fd,
+			 LANDLOCK_ACCESS_FS_WRITE_FILE, dir_s2d1, 0);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	/*
+	 * Both paths now allow O_WRONLY and deny O_RDWR only on READ_FILE,
+	 * which is quieted by supervisor (dir_s1d1) or supervisee (dir_s2d1).
+	 */
+	EXPECT_EQ(0, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(0, test_open(file1_s2d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDWR));
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDWR));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
+TEST_F(audit_layout1, supervisor_quiet_intersect)
+{
+	const struct landlock_ruleset_attr attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE |
+				     LANDLOCK_ACCESS_FS_WRITE_FILE,
+		.quiet_access_fs = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	struct audit_records records = {};
+	int supervisor_fd, supervisee_fd;
+
+	supervisor_fd = landlock_create_ruleset(
+		&attr, sizeof(attr), LANDLOCK_CREATE_RULESET_SUPERVISOR);
+	if (supervisor_fd < 0 && errno == EOPNOTSUPP)
+		SKIP(return, "Supervisor support is disabled");
+	ASSERT_LE(0, supervisor_fd);
+
+	supervisee_fd =
+		ioctl(supervisor_fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
+	ASSERT_LE(0, supervisee_fd);
+
+	/*
+	 * On the supervisee ruleset, add WRITE_FILE + QUIET on dir_s2d1 and
+	 * intersect with WRITE_FILE without QUIET before enforcing: WRITE_FILE
+	 * stays allowed while QUIET is removed.
+	 */
+	add_path_beneath(_metadata, supervisee_fd,
+			 LANDLOCK_ACCESS_FS_WRITE_FILE, dir_s2d1,
+			 LANDLOCK_ADD_RULE_QUIET);
+	add_path_beneath(_metadata, supervisee_fd,
+			 LANDLOCK_ACCESS_FS_WRITE_FILE, dir_s2d1,
+			 LANDLOCK_ADD_RULE_INTERSECT);
+	enforce_ruleset(_metadata, supervisee_fd);
+	ASSERT_EQ(0, close(supervisee_fd));
+
+	EXPECT_EQ(0, test_open(file1_s2d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s2d1, O_RDONLY));
+	EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd, "fs\\.read_file",
+				    file1_s2d1));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/*
+	 * On the supervisor, grant WRITE_FILE + QUIET on dir_s1d1.
+	 * Intersecting an absent path (dir_s3d1) with INTERSECT | QUIET must
+	 * not create a quiet rule.
+	 */
+	add_path_beneath(_metadata, supervisor_fd,
+			 LANDLOCK_ACCESS_FS_WRITE_FILE, dir_s1d1,
+			 LANDLOCK_ADD_RULE_QUIET);
+	add_path_beneath(_metadata, supervisor_fd, 0, dir_s3d1,
+			 LANDLOCK_ADD_RULE_INTERSECT | LANDLOCK_ADD_RULE_QUIET);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	EXPECT_EQ(0, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	EXPECT_EQ(EACCES, test_open(file1_s3d1, O_RDONLY));
+	EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd, "fs\\.read_file",
+				    file1_s3d1));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/*
+	 * Intersecting with QUIET keeps both WRITE_FILE and the quiet flag.
+	 */
+	add_path_beneath(_metadata, supervisor_fd,
+			 LANDLOCK_ACCESS_FS_WRITE_FILE, dir_s1d1,
+			 LANDLOCK_ADD_RULE_INTERSECT | LANDLOCK_ADD_RULE_QUIET);
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+
+	EXPECT_EQ(0, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	/*
+	 * Intersecting without QUIET removes the quiet flag while preserving
+	 * WRITE_FILE, taking effect only after commit.
+	 */
+	add_path_beneath(_metadata, supervisor_fd,
+			 LANDLOCK_ACCESS_FS_WRITE_FILE, dir_s1d1,
+			 LANDLOCK_ADD_RULE_INTERSECT);
+	EXPECT_EQ(0, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	ASSERT_EQ(0, ioctl(supervisor_fd, LANDLOCK_IOCTL_COMMIT, 0));
+	EXPECT_EQ(0, test_open(file1_s1d1, O_WRONLY));
+	EXPECT_EQ(EACCES, test_open(file1_s1d1, O_RDONLY));
+	EXPECT_EQ(0, matches_log_fs(_metadata, self->audit_fd, "fs\\.read_file",
+				    file1_s1d1));
+	EXPECT_EQ(0, audit_count_records(self->audit_fd, &records));
+	EXPECT_EQ(0, records.access);
+
+	ASSERT_EQ(0, close(supervisor_fd));
+}
+
 static bool debug_quiet_tests;
 
 FIXTURE(audit_quiet_layout1)
-- 
2.56.1

