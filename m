Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864800;
	b=wnMebjQy/+rz5e8yMa87rHAo2fobtRppjIYZF8YUx5EwHD1hkQIqopF7HQPgGUD4si2E
	 hDSsh2Oo6RZrF7wRWlV3p1jyn1XW9FH1ReofiTYgWFXGXyPiHTDLq/cqlFeUzM/yaQ9Pf
	 0h61BitW0xsi1dvtQ5kgJmBS/UhDbQaEkPG93agzUCZtbR8m0vpkHFVDHGvcmbUDW0y08
	 4EJF6DFCO+LY46Xm7aDoiNwLbJZjUpwqA4ky8hWhOdF6vFLDuYkH86aO//ipulBg1To4L
	 +VnM5q/3CSPNEfjcMfJ9fSZ6/1DHknwUoZ26IsJlv0/Q6lvwJbKaaI4sU8+jsIcV7sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864800;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=j1Y1IC8pGwlK1QaWRextdxobEmY873o7ut813SZe5Uo=;
	b=N4tpz8eeJX7ESQesI8XTM07y+ncuuXyuAtiihLQWYsnM/fz8cS3HtRWKdVFqTl25VQUe
	 McMqPGln98duZM0LDKoczVnl1O9VEO4e5krneYrmZGjBZFgHTxjWA5mDSdbnmY1of7Jg3
	 kckw1IkJO2K9n6aVOM4049/CG0Xc1veGQbRwf+qzrfFA7ILIYnvlHo8yOCURrWiq6LYhb
	 LJswsH4mlPu5JUm8g7T5I+d97mkiTKmWLbTdD9ADVAkhrjF1Sn8UAGvsFVUCAAFpmxb5H
	 XDqzQEuIXYZHHWLKk9ovqRcYOMFM7bNTb9yB1vHh+nMRjxaBkWuVdWvlS1jz+itYBAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=c+CS+bMq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SGLyM6ht;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DC4B606A33F
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DC4B606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=c+CS+bMq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SGLyM6ht
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 991BA1400212
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:19 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 09:53:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864799; x=
	1797951199; bh=j1Y1IC8pGwlK1QaWRextdxobEmY873o7ut813SZe5Uo=; b=c
	+CS+bMqcYWkjhIcOjyesQ6qVsvkWwX75pl+M+aJyvDgl+46kV5cgRohXrSqi7KG7
	M2rUwJwkIN51lEI9FK831pqHojGO23xe4W2xfGg0RU6lTb6YW+az8SDCZEsHPxhW
	0lgrVs7NbpyyQpgRQe94/ORcQQGdgU6EVJX3aIrGbox99+Q0w48c3EHMx38Mn8b/
	NXy4h1dGWowz8VCKxpS18mjdwaC2oFzeHWWkJ//lituWPkDqV/mvd5nX+El8irr4
	94GQvV7SY6la+hbR1axbiueJ/v/GK8W12XAEvZJeRsgOfsFhdsDiBOVwYcVGxu+a
	AUBEnEqqWwZdfIKZomKeA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864799; x=1797951199; bh=j
	1Y1IC8pGwlK1QaWRextdxobEmY873o7ut813SZe5Uo=; b=SGLyM6htK2tngyP85
	SdUs32HgQjjt6Qr5udpaYaL5PSIhMesOLODWmwfYYCPb/z45eMeatHAvSCklFzNu
	VMU2DaFN4QXDrMviJIPbaVy90pSYHjotbOCOccZeEU8M+1CxjuXrl1galDfadkyg
	bcHORIDKIiM51MIILSOcXVXBqRu8Fb7wuaSAuHooIKqYU3C/hXEj1/7/Hsp6XTi6
	ZBFgUVKFBwOiZjcd8HUQGBsLeN/eQZciw3Vs+AGCiRyGlRSYqYqUG0LrlAkWHzPe
	qZLo3LEhPVgwe/NuBXqIuFAFqpRrnYtOctT+v4X/aRCKDj+bKKtbvEUjWUpLBEXd
	N3ZAA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864799; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NPo7YAOYeTNeKWCP/ZRl5RzlA9+y2S/yFRpenzApawf6/d6
	e74D+CChTvc2dhECOdviU8uE8go5xv4/78zxdrRNLbJTgwVJ+cBWR28FuiwnzV8X
	VY1BXp4jDL10h/1NfWKRTYKjWOvdA4Of9xSoabVK5ofb2cVJ83dnbHrt9WcmVyS5
	9nMoVjHWx6DCnJ4C9Jjn7wTFgAD3fTCgVz5yolKh/Hzz4PXO2wCBzLCAiJSz7H4i
	IzVyNgJhP+3Won+AwnvPxJAq8P+hTd2kVPeLLArIPoZqVPrhSwEYKMVcpBkrB6Fu
	TS2vK8RQxswCkkeg5X4x+YPSZa1qIq2vbLptWhA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fonILHGWcOco9/zlUQZRBoJThWgrwZyKTz7S/YpUW6w=:F1STrTJeHufHVV63g4GGzlYxyPVEJf8uI1fzcwH0Hxk=;
X-ME-Sender: <xms:Xz0paycCqYFZPgRimq2Ht85Guf03C0jMrx-r3cGe6hZQScsz_cS9kA>
    <xme:Xz0pa1lAP6zUxvusu_EE68lIEEqmw2x6L-z2O6slZTIMjn7EoVvq_R3z40ZNuiYX1
    iCBEpNUPokl9r5uzt3I0rQiCFG_dtHApYTvS1tPdGULIdtsrOUWYYBb>
X-ME-Received: <xmr:Xz0pa8CZyXo3UHnpeYdXENQjcSY0_RAJgcrjRF4kp66PlhaeVdWZFYE8oWLemR7cYlqHCx2-hjFp9HhbS5VKne8Q>
X-ME-Proxy-Cause: dmFkZTEhvpOAdXw1YkKtKxDp1wfsSjmL0pOein9wTzOA+OIU0C7f+BiNoWvkwKTnjkkzRq
    fcRtpqGZ8m8rVG4avfhB+DG+Vdz7aiZGRqDUcN8stNLnvwo+/fQoQ1+R4i+c3j2rl5dPqU
    NyTbFdxHsAky/6AlNnmBlpfVh6SYzgo9uo/oIRaFVz7xkqOUc6c7c7k7RMQxq6CA4I0aGF
    TQjKHauSkJK5jM8wrx+7GPgGNIBGKCBACnHrnyLWkhLmx0Gli0YogBz1jrYBKMyn0fPKmo
    U6ezQwLGT9uDtUqswFqFt6pzr6cNKPApMfZ5Kz0CAWh+g74vVfv9cm5s/jFN56ABfrGWrE
    lGH32Mp5VD+l7I/1AMa5ZpiNk50EgVFSFC+M6jlHRH89UqsqkHiXXslBgDGBZz5ceC3ZGj
    TMTCcTJQpOsloqltu3AZ3DX97GyHB0Yd5r4fWhh//h3AyHDf+2d7wYkMOWvR+Be6mGoT92
    cmKrt0D5yxqKvw1QfDcQog9zdvt679sy5/FTIqBu67SI+mlr8xE5wLoJIJq1tf0mM3geQA
    Z7OubK/cezoxmIbYFCtILB+4drOgnpAu9WDsD1BaQS7Hx2i6GF9w5y0KF3Qiev0kwPjpqc
    stvFfY6PVcqHWh78nqaEnL/r7tlZcgaDpg7iI0hlWiuKsb9IgFfSBMXC0S8w
X-ME-Proxy: <xmx:Xz0pa_d0MeHeye0UH4iCMa3YvsQkUWUJGa66lCrTLAzpe7-ODiuP4g>
    <xmx:Xz0pa_68hTVCwOdMSIPKJzdvFPnT8l5c4MEe2Z5wmQZ6WZY8WcoSFA>
    <xmx:Xz0paxN2Zx3ud7x7Xw2nb1t944stCNTGzos2ULG7XMG0LOQNMvbKOA>
    <xmx:Xz0pa4H6m4ZjrtW06P0S0TJN7zkxrUEu_1FNnrtMoNfs8Zj-y-oVdA>
    <xmx:Xz0pa5RG21sQCYUe5fbx9yUKac5EVoFoFupV3xJCfnFbRIlpdReLKVX8>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:17 -0500 (EST)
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
Subject: [RFC PATCH v1 09/19] landlock: Check supervisor ruleset for FS refer access
Date: Mon, 21 Dec 2026 14:51:43 +0000
Message-ID: <20261221145202.843816-10-m@maowtm.org>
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

This implement supervisor ruleset checking for current_check_refer_path().

Unlike the non-refer case, just wrapping is_access_to_paths_allowed() is
insufficient.  Instead, we create a new current_check_refer_path() which
dynamically dispatches to either the original current_check_refer_path()
(renamed to check_refer_path()), or to a new check_refer_path_supervised()
which allocates the space for the supervisor_committed_cache on its stack
frame, fills the cache, then make the same cache available throughout the
refer check, covering both the collect_domain_accesses() phase and the
final walk upward from the common mount point.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/fs.c | 88 +++++++++++++++++++++++++++++++++---------
 1 file changed, 69 insertions(+), 19 deletions(-)

diff --git a/security/landlock/fs.c b/security/landlock/fs.c
index b476067f7ebc..b16da116ba0d 100644
--- a/security/landlock/fs.c
+++ b/security/landlock/fs.c
@@ -1196,6 +1196,8 @@ static access_mask_t maybe_remove(const struct dentry *const dentry)
  * @mnt_root: Last directory to check.
  * @dir: Directory to start the walk from.
  * @layer_masks_dom: Where to store the collected accesses.
+ * @cache: Supervisor snapshots shared by all walks in this refer check,
+ *     or NULL for an unsupervised domain.
  *
  * This helper is useful to begin a path walk from the @dir directory to a
  * @mnt_root directory used as a mount point.  This mount point is the common
@@ -1213,10 +1215,11 @@ static access_mask_t maybe_remove(const struct dentry *const dentry)
  * Return: True if all the domain access rights are allowed for @dir, false if
  * the walk reached @mnt_root.
  */
-static bool collect_domain_accesses(const struct landlock_domain *const domain,
-				    const struct dentry *const mnt_root,
-				    struct dentry *dir,
-				    struct layer_masks *layer_masks_dom)
+static bool
+collect_domain_accesses(const struct landlock_domain *const domain,
+			const struct dentry *const mnt_root, struct dentry *dir,
+			struct layer_masks *layer_masks_dom,
+			const struct supervisor_committed_cache *const cache)
 {
 	bool ret = false;
 	access_mask_t access_masked_dom;
@@ -1242,7 +1245,7 @@ static bool collect_domain_accesses(const struct landlock_domain *const domain,
 		/* Gets all layers allowing all domain accesses. */
 		if (get_inode_id(dir, &id) &&
 		    unmask_layers_fs(domain, id, access_masked_dom,
-				     layer_masks_dom, dir, NULL)) {
+				     layer_masks_dom, dir, cache)) {
 			/*
 			 * Stops when all handled accesses are allowed by at
 			 * least one rule in each layer.
@@ -1267,14 +1270,17 @@ static bool collect_domain_accesses(const struct landlock_domain *const domain,
 }
 
 /**
- * current_check_refer_path - Check if a rename or link action is allowed
+ * check_refer_path - Check if a rename or link action is allowed
  *
+ * @subject: Subject whose domain is checked.
  * @old_dentry: File or directory requested to be moved or linked.
  * @new_dir: Destination parent directory.
  * @new_dentry: Destination file or directory.
  * @removable: Sets to true if it is a rename operation.
  * @exchange: Sets to true if it is a rename operation with RENAME_EXCHANGE.
  * @whiteout: Sets to true if it is a rename operation with RENAME_WHITEOUT.
+ * @cache: Supervisor snapshots captured before either parent pathwalk, or
+ *     NULL for an unsupervised domain.
  *
  * Because of its unprivileged constraints, Landlock relies on file hierarchies
  * (and not only inodes) to tie access rights to files.  Being able to link or
@@ -1319,15 +1325,14 @@ static bool collect_domain_accesses(const struct landlock_domain *const domain,
  * access rights from @new_dir, or -EACCES if file removal or creation is
  * denied.
  */
-static int current_check_refer_path(struct dentry *const old_dentry,
-				    const struct path *const new_dir,
-				    struct dentry *const new_dentry,
-				    const bool removable, const bool exchange,
-				    const bool whiteout)
+static int
+check_refer_path(const struct landlock_cred_security *const subject,
+		 struct dentry *const old_dentry,
+		 const struct path *const new_dir,
+		 struct dentry *const new_dentry, const bool removable,
+		 const bool exchange, const bool whiteout,
+		 const struct supervisor_committed_cache *const cache)
 {
-	/* TODO: Share one supervisor snapshot across all refer pathwalks. */
-	const struct landlock_cred_security *const subject =
-		landlock_get_applicable_subject(current_cred(), any_fs, NULL);
 	bool allow_parent1, allow_parent2;
 	access_mask_t access_request_parent1, access_request_parent2;
 	struct path mnt_dir;
@@ -1337,9 +1342,6 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 	struct landlock_request request1 = {}, request2 = {};
 #endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 
-	if (!subject)
-		return 0;
-
 	if (unlikely(d_is_negative(old_dentry)))
 		return -ENOENT;
 	if (exchange) {
@@ -1379,6 +1381,9 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 			.path = new_dir,
 			.access_request_parent1 = access_request_parent1,
 			.layer_masks_parent1 = &layer_masks_parent1,
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+			.supervisor_cache = cache,
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
 			.log_request_parent1 = &request1,
 #endif /* CONFIG_SECURITY_LANDLOCK_LOG */
@@ -1412,10 +1417,10 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 	/* new_dir->dentry is equal to new_dentry->d_parent */
 	allow_parent1 = collect_domain_accesses(subject->domain, mnt_dir.dentry,
 						old_parent,
-						&layer_masks_parent1);
+						&layer_masks_parent1, cache);
 	allow_parent2 = collect_domain_accesses(subject->domain, mnt_dir.dentry,
 						new_dir->dentry,
-						&layer_masks_parent2);
+						&layer_masks_parent2, cache);
 	if (allow_parent1 && allow_parent2) {
 		dput(old_parent);
 		return 0;
@@ -1436,6 +1441,9 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 		.layer_masks_parent2 = &layer_masks_parent2,
 		.dentry_child1 = old_dentry,
 		.dentry_child2 = exchange ? new_dentry : NULL,
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+		.supervisor_cache = cache,
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
 		.log_request_parent1 = &request1,
 		.log_request_parent2 = &request2,
@@ -1475,6 +1483,48 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 	return -EXDEV;
 }
 
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+/* Keep one snapshot for both parent walks, child rules and common ancestry. */
+static noinline int check_refer_path_supervised(
+	const struct landlock_cred_security *const subject,
+	struct dentry *const old_dentry, const struct path *const new_dir,
+	struct dentry *const new_dentry, const bool removable,
+	const bool exchange, const bool whiteout)
+{
+	struct supervisor_committed_cache cache;
+	int err;
+
+	landlock_capture_supervisor_committed_cache(subject->domain, &cache);
+	err = check_refer_path(subject, old_dentry, new_dir, new_dentry,
+			       removable, exchange, whiteout, &cache);
+	landlock_release_supervisor_committed_cache(&cache);
+	return err;
+}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
+static int current_check_refer_path(struct dentry *const old_dentry,
+				    const struct path *const new_dir,
+				    struct dentry *const new_dentry,
+				    const bool removable, const bool exchange,
+				    const bool whiteout)
+{
+	const struct landlock_cred_security *const subject =
+		landlock_get_applicable_subject(current_cred(), any_fs, NULL);
+
+	if (!subject)
+		return 0;
+
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	if (subject->domain->hierarchy->has_supervisor)
+		return check_refer_path_supervised(subject, old_dentry, new_dir,
+						   new_dentry, removable,
+						   exchange, whiteout);
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
+	return check_refer_path(subject, old_dentry, new_dir, new_dentry,
+				removable, exchange, whiteout, NULL);
+}
+
 /* Inode hooks */
 
 static void hook_inode_free_security_rcu(void *inode_security)
-- 
2.56.1

