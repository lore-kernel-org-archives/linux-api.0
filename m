Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864790;
	b=cvvmbX/8NbulXl249YZJzYaqfU67hij9gZrZOUd2dwsAZRK3cQyGTk5tj25m+QDz/Yxx
	 G+EKUFnbhpoaRZdaGVUgedbWx7kKcR/hrY9ioj3kbP/nWlpw7TnDZtpkRxsmRLx5sfl71
	 hmTJc5Xm1KjR5z6yVTS6As5gudKL5d1PwgK/lMTVDwUY7gFP7UeowuyxE9h7U5PV3yrUu
	 nd6hq4RG7VaL2V7S8zLs1nWHIeTkYwu+CivTOipsEWVczq8Bgtx9b1vv34lVsEzGOGA4a
	 D9+mBAsQEHHaNRGb97fFutpRGWV3+HohTR024+Yt1TZ7TLkuwyDQkTMDfiLSZDX5U/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864790;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Sr3dpsr1U6NShYTVbi2GVpSdtPvFGmpJx5J2AuvjXPM=;
	b=mBEjyJoH5FnD5FdKXYe7jTvKshIb11rCe8683bunXOnQpSytoYmIERLk/gxNGr3tDzMm
	 Rmm6sShqiyZSqNhnP0pizN3mjoddxKSfwFYUb7VWBlODeonyAXsGzsBBj5RM/MlawPz53
	 peQvsNoC4TADacelMA8pfj0u1YIWvOtkX44LCs7DyBpCzB7y/ZbPwGw5Q1JxDaauXICL8
	 GOULNyq3ElRRljEMO7MP1HSaWJc2A6/kVZLmKeqG6qT2BcvLagqYE8iAsRfYY3ZBm2iBZ
	 /I83yzTg8mAisAkr5TzHHRBI+xnCtyHeJDhv5ksn+4K+Gs02uDKoxtUG0vY2kRcY3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=LCUBa1vR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="d2h/b9BD";
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01BF606A685
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E01BF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=LCUBa1vR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=d2h/b9BD
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 27767EC0237
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 09:53:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864789; x=
	1797951189; bh=Sr3dpsr1U6NShYTVbi2GVpSdtPvFGmpJx5J2AuvjXPM=; b=L
	CUBa1vRj/XigPLHm67e1h8hK0BYkIJ8k0zAnGA3a9/HitrObUbCKZSjcPQePDEzY
	GBclV92GEHn/34rEXiO0LdpD/McKe/47gpMnjPDls6P3iWtPEultHjsGNIG9gkvH
	xYi26XaOEzTDdDwZW0OD7inyOX1UTy66R1ddE1xOTxht9/GBBt5ddaDo2Hx2Ubrl
	poT5eOGWHCdKwLOUHhJg/HcZJFCIVhiG0eu815ObWOwItNAYOcL5wb4hvy9jPKbm
	ouTPQLhUqo/51sd+qJLHSltJJl/n/TVe2VVFW3zV4rR8hYZAgOJCNo1bByXlFYWV
	b16s2tSkHGq/9AQ3vLvAg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864789; x=1797951189; bh=S
	r3dpsr1U6NShYTVbi2GVpSdtPvFGmpJx5J2AuvjXPM=; b=d2h/b9BDXqoi6hAmh
	nDYmmMVH6njx2qmut4ZfXex/e7jlquf1rYVfkLEpDWViXwFl+CUjXkvMineggqQ7
	Mw3GS/ldmX8pmxSntaLpEZ1YxOy02guzLb7kT0D1S+YSWWLaWwLW5XJACUA6E3Bh
	2bPeWh/9SfWLxzz37uxZvm3+nUfmy5RbMzpOQPjv0l44DeNHFW7EgWncQ34SDBKu
	JhXl7YXzdVyGxmXcRYVWWOQRG2ip3qMUQZ9Z8o+/8uikBRZLHp+K+TK/H3vk232k
	aMCf4VhS3jzfhMHzKBLVs0YijurHQaH2V20KakJNSkqreXFNh0l1qygwP6/nayU8
	/lKOw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864789; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:h3/hRybas2+cb2LZYjnS6Lae7WZEDOXO4NTxtjtLGZR9REe
	lnjq59fdVyDhd0YQ4ZtHabXQGdzF1LalXryKn/ilzanJJBZmMkforL2PhvNJSpKS
	iD7Eot5gVc757CvmzyvbVTdUWtZHNWUPu78p+1e2p6IvnwDUr/KN88FfI44iSeQk
	nbhHE2j2xZrwEkQqGCVuHNrbZxXPMA//E9KCgJHlp7MSoyi51QccaqgVJ7iZNRSH
	/8mhVH+HgaSvCjamX7VIImAIgWAmWVe7kYuYfPupl0gmt7Qn06yHdq1A6LhNB8ax
	XKrSb2ulh9HoVLq/a8jSu0JBFVBIS+nHmh/Ld6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:bv9IpD5IGb0f4hdS4kifywz7LTcJNIDqF7vQBdSosf4=:2SOuyaab5j8Q7BayVLM0LfE2JC1rHI2tVT3Rn5dHEW8=;
X-ME-Sender: <xms:VT0pa-b-dQPk-k5XCIiYDsr4XLxmE5MOIOk7bn5jEs6q21PIaovOtA>
    <xme:VT0pa6x3rr0B27gHRn_CHveedRqKdTRSa66aDBgsQSTr18KLPboCALH1eoIHBGcGG
    IeIqkzQRQG-_Bld5GM1OH1vj0Pp2GWxZfYYgYqoW80iNayyZiSpaEA>
X-ME-Received: <xmr:VT0paxe6XM3E7CfIw40eMWWq5i4OKwf4ddEFyc7Z6nJL1Y-QfkD9S35BC5rsufQ6rTQz9HgEtna_3dvLhwQyutez>
X-ME-Proxy-Cause: dmFkZTE2dwOrADxX/2AjvjcSxnjdvcG0hk3v75dIyvUQMC2Pq9sDskcEgliafU6ycmCp27
    yendlXYGEtZ63vWpUo4WTZyPdOHna4dEBT2oEsqeRsX2FDOZ2dudwF3dpVU/uXRy6PPhq9
    yNmoPgKIn5Adg6WizhjZi8WHn+tpX0aye7EBdBSgGL3q+obzPeon6JG870gKkkTVn8O5jU
    ATrd77+CcqMM2ko3GTvBXxiQVcBcH85J+xBNXu7mlNpWcyrGl9295DElD3td+rUbr9K6gF
    l7Vo5y2FJvGvm22qgSau9JlGTLeK8ZZp9p6/yncrvvQCdc7jQNz1/Bhy2i/YK9rrO2tFDS
    awLKad1gRwYqVQRiTLFXFEFHKL3XU0StYYCJs1/i5rniw3aZobi03UDOy849iQ9cU3Z2x+
    aymu8i4NTDckyI2NX3qHGQbGXEwJjadL7k5TlNzTOUpPfx075Cnlc6oxoqIThHBEeNR+gP
    pSZBGUwvefWNlXsmu+5JiQTfu3BF1D98KxPhcYHDOGEa3qzmMnoAENqrjt5ya8NiDJTKLZ
    YXhc5gUhny3wZXPiXfBKszG+Y+LIESdTAlnmOMtHkEDs+JNUljU9jMZ5d9pX9OqMyjyBTi
    FWnuC7Tqd6bYhI1R2SQlwBuz8HW27DyZZlqNoWCkmFH7bVpGJnR9SsLwDchg
X-ME-Proxy: <xmx:VT0pawJkGHvMd0RdsL4ZkJ2kog1u7hp27N7iXF4RWWQPDZPMCK6xsQ>
    <xmx:VT0pa61mwR-xtrE5PKOGh2ibvdqKdyY_JpNaVhDrVK_3eCoB3GLYFA>
    <xmx:VT0pa5bvlaLw91j1tCYOmzTO1VKzScpjKNXCzn3RyskA6P-mbVlwHQ>
    <xmx:VT0pa0hpVZuXiZ3Dh3vUfoqnGwfKLVEs5lKm54uJTL8vQsa43fP_1w>
    <xmx:VT0paxuz_0vQkEI5lC5upzsDiumzu4naQM2y3PZMFJ3y3eSqhs-S0Z3w>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:06 -0500 (EST)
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
Subject: [RFC PATCH v1 05/19] landlock: Tie shared supervisor state with domains
Date: Mon, 21 Dec 2026 14:51:39 +0000
Message-ID: <20261221145202.843816-6-m@maowtm.org>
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

A domain created with a supervisee ruleset will have a pointer to the
supervisor struct for later looking up the committed dynamic rules for
access checks.  This is stored in that layer's landlock_hierarchy.

This means that in order to get the supervisors of all the layers, one has
to traverse the landlock_hierarchy tree.  In order to minimize the
performance overhead for non-supervised domains, we also add a
has_supervisor bit to the landlock_hierarchy, indicating whether the layer
or any of its ancestors has a supervisor.  This allows us to entirely skip
the traversal during access checks for non-supervised domains.

In many cases, a Landlock domain's refcount reaches 0 in a non-sleepable
context.  In such cases, the domain cannot actually be freed immediately
due to landlock_object references in its rules, hence the need for
landlock_put_domain_deferred).  The supervisor state also references
landlock_objects in its committed rules, and thus has the same problem.
Having the supervisor struct pointed to by landlock_hierarchy is convenient
since the landlock_hierarchy is already freed in the deferred
free_domain_work, and thus we do not need to worry about deferring the
freeing of the supervisor.  This could also be solved by keeping an array
of supervisor pointers outside of the union in struct landlock_domain, but
having it in landlock_hierarchy works well enough.

Also make it not allowed to use a supervisor twice (in different layers in
the same domain).  In other words, this is not allowed and will return
EINVAL:

    int fd = landlock_create_ruleset(..., LANDLOCK_CREATE_RULESET_SUPERVISOR);
    int fd2 = ioctl(fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
    landlock_restrict_self(fd2, 0);
    landlock_restrict_self(fd2, 0); // EINVAL
    int fd3 = ioctl(fd, LANDLOCK_IOCTL_GET_SUPERVISEE_RULESET, 0);
    landlock_restrict_self(fd3, 0); // EINVAL

This prevents race conditions during access check caused by seeing
different committed rules for the same supervisor when a concurrent commit
is happening, and also avoid problems with duplicate notifications in the
future.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/domain.c   | 131 +++++++++++++++++++++++++++++++++++
 security/landlock/domain.h   |  19 +++++
 security/landlock/syscalls.c |   4 +-
 3 files changed, 153 insertions(+), 1 deletion(-)

diff --git a/security/landlock/domain.c b/security/landlock/domain.c
index 2aba99e11ffb..58cce37eb126 100644
--- a/security/landlock/domain.c
+++ b/security/landlock/domain.c
@@ -408,6 +408,23 @@ landlock_merge_ruleset(struct landlock_domain *const parent,
 	if (parent) {
 		if (parent->num_layers >= LANDLOCK_MAX_NUM_LAYERS)
 			return ERR_PTR(-E2BIG);
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+		/*
+		 * Do not allow applying a supervisor that is already applied in
+		 * an earlier layer.
+		 */
+		if (ruleset->supervisor && parent->hierarchy->has_supervisor) {
+			struct landlock_hierarchy *parent_hierarchy;
+
+			for (parent_hierarchy = parent->hierarchy;
+			     parent_hierarchy;
+			     parent_hierarchy = parent_hierarchy->parent) {
+				if (parent_hierarchy->supervisor ==
+				    ruleset->supervisor)
+					return ERR_PTR(-EINVAL);
+			}
+		}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 		num_layers = parent->num_layers + 1;
 	} else {
 		num_layers = 1;
@@ -430,6 +447,17 @@ landlock_merge_ruleset(struct landlock_domain *const parent,
 	if (err)
 		return ERR_PTR(err);
 
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	if (parent && parent->hierarchy->has_supervisor)
+		new_dom->hierarchy->has_supervisor = true;
+
+	if (ruleset->supervisor) {
+		landlock_get_supervisor(ruleset->supervisor);
+		new_dom->hierarchy->supervisor = ruleset->supervisor;
+		new_dom->hierarchy->has_supervisor = true;
+	}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
 	/* ...and including @ruleset. */
 	err = merge_ruleset(new_dom, ruleset);
 	if (err)
@@ -757,6 +785,105 @@ static void test_get_fs_access_mask(struct kunit *const test)
 				    "layer %zu", i);
 }
 
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+
+#include <linux/iopoll.h>
+
+static struct landlock_domain *
+lock_and_merge_ruleset(struct landlock_domain *parent,
+		       struct landlock_ruleset *ruleset)
+{
+	guard(mutex)(&ruleset->lock);
+	return landlock_merge_ruleset(parent, ruleset);
+}
+
+static void test_hierarchy_supervisor(struct kunit *const test)
+{
+	struct landlock_ruleset *ruleset __free(landlock_put_ruleset) = NULL;
+	struct landlock_ruleset *supervised_ruleset __free(
+		landlock_put_ruleset) = NULL;
+	struct landlock_domain *parent __free(landlock_put_domain) = NULL;
+	struct landlock_domain *child __free(landlock_put_domain) = NULL;
+	struct landlock_domain *child2 __free(landlock_put_domain) = NULL;
+	struct landlock_domain *sibling __free(landlock_put_domain) = NULL;
+	struct landlock_supervisor *supervisor;
+
+	ruleset =
+		landlock_create_ruleset(LANDLOCK_ACCESS_FS_READ_FILE, 0, 0, 0);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ruleset);
+	supervised_ruleset =
+		landlock_create_ruleset(LANDLOCK_ACCESS_FS_READ_FILE, 0, 0, 0);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, supervised_ruleset);
+	supervisor = landlock_create_supervisor();
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, supervisor);
+	supervised_ruleset->supervisor = supervisor;
+
+	parent = lock_and_merge_ruleset(NULL, ruleset);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, parent);
+	KUNIT_EXPECT_FALSE(test, parent->hierarchy->has_supervisor);
+
+	child = lock_and_merge_ruleset(parent, supervised_ruleset);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child);
+	KUNIT_EXPECT_TRUE(test, child->hierarchy->has_supervisor);
+	KUNIT_EXPECT_PTR_EQ(test, supervisor, child->hierarchy->supervisor);
+	KUNIT_EXPECT_EQ(test, 2, refcount_read(&supervisor->usage));
+
+	child2 = lock_and_merge_ruleset(child, ruleset);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, child2);
+	KUNIT_EXPECT_TRUE(test, child2->hierarchy->has_supervisor);
+	KUNIT_EXPECT_PTR_EQ(test, NULL, child2->hierarchy->supervisor);
+	KUNIT_EXPECT_PTR_EQ(test, child->hierarchy, child2->hierarchy->parent);
+	KUNIT_EXPECT_EQ(test, 2, refcount_read(&supervisor->usage));
+
+	sibling = lock_and_merge_ruleset(parent, ruleset);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, sibling);
+	KUNIT_EXPECT_FALSE(test, sibling->hierarchy->has_supervisor);
+	KUNIT_EXPECT_PTR_EQ(test, NULL, sibling->hierarchy->supervisor);
+
+	landlock_put_domain(child);
+	child = NULL;
+	/*
+	 * The landlock_hierarchy of child is still alive due to child2 and has
+	 * the supervisor.
+	 */
+	KUNIT_EXPECT_EQ(test, 2, refcount_read(&supervisor->usage));
+
+	landlock_put_domain(child2);
+	child2 = NULL;
+	KUNIT_EXPECT_EQ(test, 1, refcount_read(&supervisor->usage));
+}
+
+static void test_hierarchy_deferred_supervisor_free(struct kunit *const test)
+{
+	struct landlock_ruleset *ruleset __free(landlock_put_ruleset) = NULL;
+	struct landlock_domain *domain;
+	struct landlock_supervisor *supervisor;
+	unsigned int usage;
+	int err;
+
+	ruleset =
+		landlock_create_ruleset(LANDLOCK_ACCESS_FS_READ_FILE, 0, 0, 0);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ruleset);
+	supervisor = landlock_create_supervisor();
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, supervisor);
+	ruleset->supervisor = supervisor;
+	domain = lock_and_merge_ruleset(NULL, ruleset);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, domain);
+	KUNIT_EXPECT_TRUE(test, domain->hierarchy->has_supervisor);
+	KUNIT_EXPECT_EQ(test, 2, refcount_read(&supervisor->usage));
+
+	scoped_guard(rcu) {
+		landlock_put_domain_deferred(domain);
+		KUNIT_EXPECT_EQ(test, 2, refcount_read(&supervisor->usage));
+	}
+
+	err = read_poll_timeout(refcount_read, usage, usage == 1, 1000,
+				USEC_PER_SEC, false, &supervisor->usage);
+	KUNIT_EXPECT_EQ(test, 0, err);
+}
+
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
 #endif /* CONFIG_SECURITY_LANDLOCK_KUNIT_TEST */
 
 #ifdef CONFIG_SECURITY_LANDLOCK_KUNIT_TEST
@@ -766,6 +893,10 @@ static struct kunit_case test_cases[] = {
 	KUNIT_CASE(test_get_layer_deny_mask),
 	KUNIT_CASE(test_landlock_get_deny_masks),
 	KUNIT_CASE(test_get_fs_access_mask),
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	KUNIT_CASE(test_hierarchy_supervisor),
+	KUNIT_CASE(test_hierarchy_deferred_supervisor_free),
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 	{}
 	/* clang-format on */
 };
diff --git a/security/landlock/domain.h b/security/landlock/domain.h
index 812c324cb6ef..f3bf3e256e10 100644
--- a/security/landlock/domain.h
+++ b/security/landlock/domain.h
@@ -24,6 +24,7 @@
 #include "access.h"
 #include "log.h"
 #include "ruleset.h"
+#include "supervisor.h"
 
 enum landlock_log_status {
 	/*
@@ -99,6 +100,14 @@ struct landlock_hierarchy {
 	 */
 	refcount_t usage;
 
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	/**
+	 * @supervisor: Owned supervisor reference for this layer, or NULL.
+	 * Set at creation and shared by all descendant domains.
+	 */
+	struct landlock_supervisor *supervisor;
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	/**
 	 * @log_status: Whether this domain should be logged or not.  Because
@@ -129,6 +138,13 @@ struct landlock_hierarchy {
 		 * %LANDLOCK_RESTRICT_SELF_LOG_NEW_EXEC_ON.  Set to false by default.
 		 */
 		log_new_exec : 1;
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	/**
+	 * @has_supervisor: This node or an ancestor has a supervisor.  Used to
+	 * fast-path non-supervised access checks.
+	 */
+	u32 has_supervisor : 1;
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 	/**
 	 * @quiet_access: Bitmasks of access that should be quieted (i.e. not
 	 * logged) if the related object is marked as quiet.
@@ -194,6 +210,9 @@ static inline void landlock_put_hierarchy(struct landlock_hierarchy *hierarchy)
 
 		landlock_log_free_domain(hierarchy);
 		landlock_free_hierarchy_details(hierarchy);
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+		landlock_put_supervisor(hierarchy->supervisor);
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 		hierarchy = hierarchy->parent;
 		kfree(freeme);
 	}
diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
index e37fcfc50f1b..d6ee8b2f46ff 100644
--- a/security/landlock/syscalls.c
+++ b/security/landlock/syscalls.c
@@ -897,7 +897,9 @@ SYSCALL_DEFINE4(landlock_add_rule, const int, ruleset_fd,
  * Return: 0 on success, or -errno on failure.  Possible returned errors are:
  *
  * - %EOPNOTSUPP: Landlock is supported by the kernel but disabled at boot time;
- * - %EINVAL: @flags contains an unknown bit.
+ * - %EINVAL: @flags contains an unknown bit;
+ * - %EINVAL: @ruleset_fd is a supervisee ruleset whose supervisor is already
+ *            applied to an earlier layer of the current domain;
  * - %EBADF: @ruleset_fd is not a file descriptor for the current thread;
  * - %EBADFD: @ruleset_fd is not a ruleset file descriptor;
  * - %EBADFD: @ruleset_fd is a supervisor ruleset;
-- 
2.56.1

