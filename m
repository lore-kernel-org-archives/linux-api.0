Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864785;
	b=4KnGsRVFVim7yygcqobAVXr2a+UYMVnC4AYUCSX74J3xxDTi/R01RI55mmen+UtJTvdM
	 jARcCzMHS+ZAYUskCQSii5IUhyGukHLYew4Ayf2xDo+2of+O1G9YiCOnGG8FkSgD6Hy7P
	 N+xP7y7mx4COKYlRNrylfO2DoOI+YoZmNZzXYcQ9pzbWLEkE6+pSx3GWztRcEVVUad9xe
	 UvsedTDOf0N8vJallO0frYN94kiDSxTwgbvbFbkejcp6rpjcR2YhdEopNHsULNv1u68hq
	 WH5ods/o/Aq19Xg9G9F4GEPSKTYCxiGE81EuvSJs7XHPFppGArrUS6/yWxQW3foFs1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864785;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=x01f2Oeguma1p76vCu9DF6MgeB1l8tov3g72Cl+L1jQ=;
	b=TnZzWJkRBo/h7AWbsOXGuuUUFk0Xi7XfGIaaoXgN8B0H03Zc7KNGmTokt1zAMNWjwMoL
	 QrfPkz2wjMyVRn7ZRK1jIZsatxT7j/8liAPq2C/YQFTt9c6zQepGVHaepm2UpdAwGOihZ
	 mKWq34Kbw0meP133OnbDHgv7uar/RpqNN8kghxw6+sBQNneySsNLtTewcJV/U9acxyd9c
	 irDDYsQ3glWZqF29ZFU3B7upE/35mUnvVVtZcuLtvZap5gJgCQLowpfzRMDCqARqr9QR8
	 KARflZY1WarJX4JiQQoJ9UfWowdTiyjuq+Uigrcc7bmqbgS8sSQP8M3wJzsXXbN6fZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=UN0NiMDy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jzeD1EWw;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73B84606A333
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73B84606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=UN0NiMDy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jzeD1EWw
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DE183140020E
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:03 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 21 Dec 2026 09:53:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864783; x=
	1797951183; bh=x01f2Oeguma1p76vCu9DF6MgeB1l8tov3g72Cl+L1jQ=; b=U
	N0NiMDyp9VZzqYxjRYFZNiCV+m8Mva/teFVoZrBU/oODUEp++KlPGc9lLP8B7G/n
	vG7hxm/Ng1EmAmcCz/7gfj8SAh9R2JdabQmxeclOMrZlSNrwiRUCHO+k9x7owcaP
	3gn+Ydh80B4Y9UI8p2HPdJ9cpuuQxYtZAocKDnNN0lrsZZeT8lwF5q8IwbGkqcJC
	5KWDA+zqBr6XiFCD4suTYG+a4gYaLjp391BXkCOyHkSR3+ph2w8DF+Pa54BJg+fh
	AG2tW6xo8l8VsTnYQt0zbSksEBILvZ0bISMptmp/HvVOyFKhNWjDwP+eV8qaDp8L
	g/65N1m2Lj0ETZxn1E97A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864783; x=1797951183; bh=x
	01f2Oeguma1p76vCu9DF6MgeB1l8tov3g72Cl+L1jQ=; b=jzeD1EWwzJm6UpVVz
	UJv2tNrNH/bMR1a+uZo4SUHrobxoICDiqxcDSjysTVqDZXQhtvjk/XPpXddoSfH7
	NDcLHKZ9hHq6p/zFZkycclmPxBUPmR3ahwzLC0tMjhLY2ygseroryVoDSPTjikGI
	Qv0jnGQTFk9xpdqSJKilfHNnQhv5et7u1eN0e05yCQOxDwTvy254wK3iSww25FHQ
	98W7RO9u9lOLarQSBpMVFlmOBl7ynoeCkNBn6B6edTl8yHfzMMCPGDddb0XR+KJZ
	CAUm8AQ0tsomILUh5IphIY7yqmHPumYxOAtOAlUD6ai18ifqN/DegOoyB2nC1/Wg
	Q7Siw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864783; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:KTTLj6WMm8lt0t3sHNk6bpyhXHjqteHuyAd9I/Fn8jMLZd2
	EY9fjTYtJ19K8tNEcbjq4cgMvlkRsKHn11KJwAf5fVwnr8Nw34e1InWZWIknYv7b
	wZoliA91LmhIqE+T6gRmNdOkZdgBNzy9bq9WDyIMUe3OH8PSyDtYVAHEigl9SeuJ
	3FP4vQhpRXzfkD0UFM9E3JDQO4PXEMDDanZLplNFCEn/kisnRSzgppagHy09uAiA
	k7wDxwzrOa+9IQqh2hOQ0tpUNdTCT2lw3IW4zBHsOykrJTCXaNnUlSpabgPVL8XT
	THW6ACOC/Clw1rXMOW1vLBNvH53FevCoeQPuX5g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zvbaB9KHtWEoiy4/Y6fDetPGMPwsgW4lZf8YS8ingT8=:cNKKX11M7o00VirqfblzP0ijaZRO1CN0C5UL3MNIiLI=;
X-ME-Sender: <xms:Tz0paz_gO4zN5Bo2QIaqkuUVQtfF-OI0aUktta-i5jGLfAC_YBYknA>
    <xme:Tz0pa5Fgca5bvD8YXzuTMsvwK5DfSFPfkdQGKcka5PT_ZS9vi-uoTdXP2OAxSmASl
    ZS-JhB3VXUKG3eHro69j2TUgXoHZGVFojQm61hrtUc5i9MOj14tgKg>
X-ME-Received: <xmr:Tz0pa5ihs7bk6QfNfMOsuR9mOUHEfwWP_jjF5j3bmrbBd8Sf5bruFG54rzfLUuu6x3OiHBegrnLAOXxY9pz5NTTG>
X-ME-Proxy-Cause: dmFkZTE2dwOrADxX/2AjvjcSxnjdvcG0hk3v75dIyvUQMC2Pq9sDskcEgliafU6ycmCp27
    yendlXYGEtZ63vWpUo4WTZyPdOHna4dEBT2oEsqeRsX2FDOZ2dudwF3dpVU/uXRy6PPhq9
    yNmoPgKIn5Adg6WizhjZi8WHn+tpX0aye7EBdBSgGL3q+obzPeon6JG870gKkkTVn8O5jU
    ATrd77+CcqMM2ko3GTvBXxiQVcBcH85J+xBNXu7mlNpWcyrGl9295DElD3td+rUbr9K6gF
    l7Vo5y2FJvGvm22qgSau9JlGTLeK8ZZp9p6/yncrvvQCdc7jQNz1/Bhy2i/YK9rrO2tFLi
    /eJa74AyPVcawRJGXw14Pri36hyfhGQ+trV2x2M3yulM4cM6YDqWpyKN4GDkUM9u4Pa9zF
    Dh3iR1M8TDHAPAUZVJJSpLi2tWjco9oqtHRPA7hIfj2zBmWzPeeR0gSGcafJTM2z74CxeU
    YUdM+cL++mrtNCmx/ja3M1zBqenYr9nHXd9vPftXHNP0B+l/nYnSUoOyE3YLOmWDcxC2d+
    ExIsS+FZsolQ7arJHTZHThAoSk/hxqdT3pnxBgvuulbb7EyDnra/6q+Hp18hkLX3TvtxGi
    ilYeBlEx3Y7RnMlHN7ezaQsKlrH2HQRvJFwKsCUOoGGxNSyGSBwCVtNMsT8g
X-ME-Proxy: <xmx:Tz0pa-_bAjJ4ztPvW8_T3poU7_0csYWsx8mmTZGkFVdGKyOYttneLQ>
    <xmx:Tz0pa5Zk0b1A152YymgjWkgoTPMiuiAuqVgndvH2KLb0z1BIs8jzEg>
    <xmx:Tz0pa8thUG5ScR8dgSa93IRn90nNc7O5I5bdMlvDxCACiVdxaKRBaA>
    <xmx:Tz0pa9mnLxv27hNauchnebP6u7h3wnv9s11d1FBrG00RDtgrh28quQ>
    <xmx:Tz0pa-wpKzklJZChhL39oc-9aFkJ7CDiHR-azSpN9xx1wkM3vyXrtx6p>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:01 -0500 (EST)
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
Subject: [RFC PATCH v1 03/19] landlock: Implement the commit operation for a supervisor ruleset
Date: Mon, 21 Dec 2026 14:51:37 +0000
Message-ID: <20261221145202.843816-4-m@maowtm.org>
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

We add a pointer in struct landlock_ruleset to point to the previously
created supervisor struct.

In the non-supervised case, rules from different layers in a domain can be
"flattened" into one rbtree.  This is not possible for supervisor rulesets,
since an earlier layer that is supervised may have its rules changed at any
time, and processes running in nested domains of that supervisor must still
see the update.  Therefore, we simply store the rules for each supervisor
layer in a new structure protected by RCU, which is locklessly read by
processes in the supervised domain on access checks.

Rules added to a supervisor ruleset does not take effect immediately. In
order to make them take effect, they need to be copied ("committed") to a
new instance of this structure.  Afterwards, an atomic pointer swap is done
to make the new rules live.

This commit stage also means that application does not see a half
constructed ruleset when the supervisor is updating the rules.

To reduce complexity, this initial implementation uses synchronize_rcu()
directly in the calling thread of the commit operation, and frees the old
supervisor ruleset afterwards, but this can be rewritten to use call_rcu()
in a future iteration if necessary.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/ruleset.c    |  4 ++
 security/landlock/ruleset.h    | 10 +++++
 security/landlock/supervisor.c | 65 ++++++++++++++++++++++++++++-
 security/landlock/supervisor.h | 76 ++++++++++++++++++++++++++++++++++
 4 files changed, 154 insertions(+), 1 deletion(-)

diff --git a/security/landlock/ruleset.c b/security/landlock/ruleset.c
index 748338837342..6dea3456b4b4 100644
--- a/security/landlock/ruleset.c
+++ b/security/landlock/ruleset.c
@@ -28,6 +28,7 @@
 #include "limits.h"
 #include "object.h"
 #include "ruleset.h"
+#include "supervisor.h"
 
 #include <trace/events/landlock.h>
 
@@ -418,6 +419,9 @@ static void free_ruleset(struct landlock_ruleset *const ruleset)
 	might_sleep();
 	trace_landlock_free_ruleset(ruleset);
 	landlock_free_rules(&ruleset->rules);
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	landlock_put_supervisor(ruleset->supervisor);
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 	kfree(ruleset);
 }
 
diff --git a/security/landlock/ruleset.h b/security/landlock/ruleset.h
index f2f0e06ca169..c7d1eaaf8fe3 100644
--- a/security/landlock/ruleset.h
+++ b/security/landlock/ruleset.h
@@ -159,6 +159,8 @@ struct landlock_ruleset {
 	/**
 	 * @lock: Protects against concurrent modifications of @rules, if @usage
 	 * is greater than zero.
+	 *
+	 * For a supervisor ruleset, this also synchronizes committing of rules.
 	 */
 	struct mutex lock;
 	/**
@@ -200,6 +202,14 @@ struct landlock_ruleset {
 	 * @layer: Access configuration for this ruleset's single mutable layer.
 	 */
 	struct layer_config layer;
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	/**
+	 * @supervisor: Pointer to the shared supervisor struct for mutable
+	 * domains.  This is set for both the supervisor and supervisee
+	 * rulesets.
+	 */
+	struct landlock_supervisor *supervisor;
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 };
 
 struct landlock_ruleset *landlock_create_ruleset(
diff --git a/security/landlock/supervisor.c b/security/landlock/supervisor.c
index d11863f10c77..c1d2c84e88ea 100644
--- a/security/landlock/supervisor.c
+++ b/security/landlock/supervisor.c
@@ -33,6 +33,69 @@ struct landlock_supervisor *landlock_create_supervisor(void)
 
 void landlock_put_supervisor(struct landlock_supervisor *supervisor)
 {
-	if (supervisor && refcount_dec_and_test(&supervisor->usage))
+	struct landlock_committed_supervisor_rules *committed;
+
+	might_sleep();
+	if (supervisor && refcount_dec_and_test(&supervisor->usage)) {
+		/*
+		 * Since we are the last reference owner, nobody else can be trying
+		 * to update or read our committed_rules, so we can just free it
+		 * without locking.
+		 */
+		committed = rcu_dereference_protected(
+			supervisor->committed_rules, true);
+		put_committed_supervisor_rules(committed);
 		kfree(supervisor);
+	}
+}
+
+/**
+ * landlock_commit_supervisor - Change the dynamic rules of a supervisor.
+ *
+ * @ruleset: The supervisor ruleset.  This is given to the supervisor user
+ *           process from the initial landlock_create_ruleset() call.
+ *
+ * Atomically copy all rules and permissions from the user-accessible
+ * supervisor ruleset to the committed rules of the supervisor
+ * corresponding to it.  After this call, access checks against domains
+ * using this supervisor will see the new rules.
+ *
+ * Returns: 0 on success, negative error code on failure.
+ */
+int landlock_commit_supervisor(struct landlock_ruleset *ruleset)
+{
+	struct landlock_supervisor *supervisor;
+	struct landlock_committed_supervisor_rules *new_rules, *old_rules;
+	int err;
+
+	if (!ruleset || !ruleset->supervisor)
+		return -EINVAL;
+
+	supervisor = ruleset->supervisor;
+	new_rules = create_committed_supervisor_rules();
+	if (!new_rules)
+		return -ENOMEM;
+
+	mutex_lock(&ruleset->lock);
+
+	err = landlock_copy_rules(&new_rules->rules, &ruleset->rules);
+	if (err) {
+		mutex_unlock(&ruleset->lock);
+		/* We haven't exposed new_rules yet, no need to synchronize_rcu */
+		put_committed_supervisor_rules(new_rules);
+		return err;
+	}
+
+	old_rules = rcu_replace_pointer(supervisor->committed_rules, new_rules,
+					lockdep_is_held(&ruleset->lock));
+
+	mutex_unlock(&ruleset->lock);
+
+	/* Wait for all readers to finish, then free the old ruleset */
+	if (old_rules) {
+		synchronize_rcu();
+		put_committed_supervisor_rules(old_rules);
+	}
+
+	return 0;
 }
diff --git a/security/landlock/supervisor.h b/security/landlock/supervisor.h
index 57905844aa2f..5285417c9b47 100644
--- a/security/landlock/supervisor.h
+++ b/security/landlock/supervisor.h
@@ -13,6 +13,72 @@
 #include <linux/refcount.h>
 #include <linux/slab.h>
 
+#include "ruleset.h"
+
+/**
+ * struct landlock_committed_supervisor_rules - dynamic set of rules,
+ *            allowed and quieted permissions committed to a supervisor.
+ *
+ * This is effectively a stripped down struct landlock_ruleset, without the
+ * (unneeded by supervisor) lock, id and handled accesses.
+ */
+struct landlock_committed_supervisor_rules {
+	/**
+	 * @usage: Reference count for this structure to keep it alive outside
+	 * of RCU.
+	 */
+	refcount_t usage;
+	/**
+	 * @rules: Red-black tree storage for rules.
+	 */
+	struct landlock_rules rules;
+	/**
+	 * @allowed_permission: Additional permissions allowed by this layer.
+	 */
+	struct permission_masks allowed_permission;
+	/**
+	 * @quiet_permission: Additional permissions quieted by this layer.
+	 */
+	struct permission_masks quiet_permission;
+};
+
+static inline struct landlock_committed_supervisor_rules *
+create_committed_supervisor_rules(void)
+{
+	struct landlock_committed_supervisor_rules *rules;
+
+	rules = kzalloc_obj(*rules, GFP_KERNEL_ACCOUNT);
+	if (!rules)
+		return NULL;
+	rules->rules.root_inode = RB_ROOT;
+
+#if IS_ENABLED(CONFIG_INET)
+	rules->rules.root_net_port = RB_ROOT;
+#endif /* IS_ENABLED(CONFIG_INET) */
+
+	refcount_set(&rules->usage, 1);
+	return rules;
+}
+
+/**
+ * put_committed_supervisor_rules - Release a reference to committed rules
+ *                                  without synchronizing RCU.
+ *
+ * @rules: Snapshot to release, or NULL.  The caller must be able to sleep.
+ */
+static inline void put_committed_supervisor_rules(
+	struct landlock_committed_supervisor_rules *rules)
+{
+	if (!rules)
+		return;
+
+	might_sleep();
+	if (refcount_dec_and_test(&rules->usage)) {
+		landlock_free_rules(&rules->rules);
+		kfree(rules);
+	}
+}
+
 /**
  * struct landlock_supervisor - Shared state between a supervisor ruleset
  *                              and a supervisee ruleset or domain.
@@ -22,6 +88,14 @@ struct landlock_supervisor {
 	 * @usage: Reference count for this structure.
 	 */
 	refcount_t usage;
+	/**
+	 * @committed_rules: A RCU-protected container of "live" rules for this
+	 * supervisor.  On update, a new copy is created and this pointer is
+	 * swapped, with the old struct freed after an RCU grace period.
+	 *
+	 * This field may be NULL if no rules have been committed yet.
+	 */
+	struct landlock_committed_supervisor_rules __rcu *committed_rules;
 };
 
 struct landlock_supervisor *landlock_create_supervisor(void);
@@ -37,6 +111,8 @@ landlock_get_supervisor(struct landlock_supervisor *supervisor)
 
 void landlock_put_supervisor(struct landlock_supervisor *supervisor);
 
+int landlock_commit_supervisor(struct landlock_ruleset *ruleset);
+
 #endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 
 #endif /* _SECURITY_LANDLOCK_SUPERVISOR_H */
-- 
2.56.1

