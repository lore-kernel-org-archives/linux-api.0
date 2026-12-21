Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864795;
	b=W9lnZSX+kIU0syJk3Vr+ndbEPwDFw6TqPSkgBtpoQbxMYV6evnMGfgtyGdHz4o2z+4CN
	 wo3bvvXS9+jFkriCkACaG4x2VilefkDae1ep4/bxZh8p3KSsH45HSojSK4dphR1dPetuS
	 3poF0USo+CXbaVM9g+RCkzMyPxNnZReGKNAGyP6VxhcTw8mp07Hma5cru2HnHMn1kpO4z
	 yef8RmGszmtwcCMhSQWBD24DdJLnVFPgWhYH5PKI7tWn3mqbHp8pB87bcs3AUxJZX4H67
	 BszeGSvhFFfeNOpIp1TQq7rmoNHfX8ASwiM96imWmMD0cNIxdyZwHgFY3RHRkqDTKKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864795;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=8rb3I/YuOapPvjljhTpn8poizTIqZdy377ZZhQnUyuk=;
	b=WuQZFfX50X87z5bAYuLdMYT1nS4//v28lFqMcyzYaBAwQjcMiXtC3kUdO282rwqOJSyL
	 0H1THHvTqM0J+Sw6Vh6ReJKyHAL51HjDmEHxU4K04YKxDHRHYbqivzBlyV6g1wv502qAn
	 tuvX62NkdDR5nIExDhmWCjiarSJRsh6InT1PJCJ+nVKb9Oc3tGk6nWeBaBK0IkPcatuUr
	 A+6vUvzucmZRdqPiF+gta7ZJ/MM9oLcjJoFQNwu/q5S7ciTRlRmn61ORS5kO411SGIOBx
	 UUfPYWvbvE6whHSLbY0dElouZVzhOwrAI8pP4sSUTCi31CYJT8HdV40ztPpvXqYUjPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=kRqQ+0xB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NuWf5Ylk;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B3A606A33D
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B3A606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=kRqQ+0xB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NuWf5Ylk
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 9A0D1EC0249
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 09:53:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864794; x=
	1797951194; bh=8rb3I/YuOapPvjljhTpn8poizTIqZdy377ZZhQnUyuk=; b=k
	RqQ+0xBmTRtxkCQRVuQVa8VthUt6McMahIvva5nMBiQtetZa5D/PsYuGNAtkaPda
	gGAcSUyNfBc3w0a1HOwhXRGxQooy5hVkzPnChMHxgdmttjeoEsZpV+6EBmpMd+Tz
	lS1EnAuW9GAoFnHjxUCWsdtJtEEvKI9hh4o/uQlyYGFlflROHBAnghdEZ20qqaUS
	0PWw0Ug22BucOjLl81UFNPvZ231pzfOoMkEY2LjXI44gST2SnIgKrE6Z0upzpcfO
	G8Y59QduEaizLlOgKk6irLI6fIngWe7Nxm8wdBV+ly9foheCLq3UYoDJO9h1jDaK
	ijcV/BtMuUKlY0V0GyBow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864794; x=1797951194; bh=8
	rb3I/YuOapPvjljhTpn8poizTIqZdy377ZZhQnUyuk=; b=NuWf5Ylkd13Cp0niC
	C26dVKQn2aJjTOlkRSnMIiIvXQgYzfJ5j8n1XbDrTqcapCorg2FsOhcW+HCtZHeZ
	ndu7zT6Ehf7OMCV1jCQDt1I7a8LJXi83hqeNIbvApWeke3doJ8qKEIkCM90ZZ3jB
	OwekPdxgl+wiJAFIgWDB5mqocl2Bco9m5AGl7+VM/JavfnfjaNH/4p/0aEzN6D3Q
	WH++myrYQ+bjtg7ONDYqiCJgEfJLhfM2xwimUo27bNplRDh+agVdQxenBqyfmVB6
	LtSdQ0w+1+oJlI/52aVtCkdqW9/qhJCXl5k822PC+lfzgW1Bi8EG8TyPgK38S2k7
	+lnNA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864794; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lAH6RmVTqtEevGyED1Aj+uv56ncJwLJmhXFX3SZrv09ueIe
	ISEJsaZTj8tVhLKHtkLDdhbvIeeCtFbN23O7NtYyNXPiLPxQdzDFKolLTuetSlbz
	VQN4BZHLAu7uT4l+tCkUFp1FC/p/764qNMZ2VVdqxLt+cVdnfLCORJlH92WL8F/g
	GAjXQfJX/RxcSDilzGTbFVSsR63uLbFsZOZpi9Yjro/QHBU1ztDVt/jNDNMcHnPT
	4tQc9GZQ7yxXSQdnzXjdQ7eCGvm7ccJr2oifJu1CyEmPiYZ7QCjChKT12Hxzr4G3
	VYtRGK8+ePX0Istvfit5Skxk8NR01NDzr6kwJrg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TMpM3l4b8RJwRswM1Jn9GmHF5fq/O1KEipiDWlOO5b4=:cCPz4Ca8DDPXaEz7iPXzLakOBz2VBgqg3ffQIt5HISQ=;
X-ME-Sender: <xms:Wj0pa2Td0QXlt0zwUpr6bejgjClLpUYHZOxExWpayfAu6fuwYkeRmw>
    <xme:Wj0pa1Jn2ai1LgEaufqxk-aZnjZPQbPLqZif4jgUfQMk2Xn58MjC4zi-vSa6eAcun
    52JBiaYvonmkIzwUgCWvN3c84C6dcuxiTmQ9hnw2PAwI5k62STpnXoZ>
X-ME-Received: <xmr:Wj0pa8Xn-2LZgYne72opTf3HBAbuXVt6nHzUNFwTDh_B8dH0nddcv4nZKE47NLoIiTahq4mtUYpi70L5wgM2T8NB>
X-ME-Proxy-Cause: dmFkZTGlVlsIUcDkCqaMX6TNNGtLi1PrlAhOwRMAz6PQcgWGxTtSlEFdhhpvMfYOud2bp1
    JOnFxDJI9bVQ5eB0WRS9PTsienK48mXRvKiIgoAdDp9Wpi9k6rC9yclc6+Zu3EnT9ljIiQ
    OPL1/wGLpR/3J1irIFRE63K+mSvTOEwbEcG1rHGSIAWXyL5O4SKE2UoM68buOIvpJLyBka
    0YT8sM8rr30fCVCNUJGUHd/nE/fGfRjPyM/72dcZ7swdlMRGCT8vJ93rr9mcScovzesdf3
    EnWes715fCav8NIN/aQQ7wR8+Q1viUsqrw0Dip0KzSmNZgEBPEqswdKIpo0oyz/3o9GJa5
    OfU975Jt+h73550jS7Jl7L5UoskolM84PlZsHc9kyw7tsinncjq08QHTyP4871KeExlNjG
    KTaoKP2GdIZNbqYaz8ObsbzlX8zolJZP5zjcN3n+5oh6tRfekIvtyvNBhxOCaejXP9Npza
    eD6FD3HAGs80zY21C2W3n0kdshw8ECUPjT3vk0SKZ0CBs6fR+wwZl6Z9c0sIM/WF07gZAE
    gPEwptoBtDYFalLnFpejKT3Mdrr+K97uwQ42mt7BjYattcfX3abiWa72OaULqQNUJ222c7
    v/B10IXXR3mSfihuT7bSAn6DIKuO5nFMDmhIPIRZ0DHuklfxWxLbiLjJ4l5Q
X-ME-Proxy: <xmx:Wj0paxgrUTNaAuax7Q9FCmVmgsOHlX_xXLfYJzMqxXMLpHBwe4ivfQ>
    <xmx:Wj0pawvvEy85NuIDJaZ7wMFk4oc6eBVbqxaCPQU_eW3HJ-RV0gABqQ>
    <xmx:Wj0pa5xz5okp2_F3VjRvI60HH2lrjI_jYM4i1LrVvsDz20NpvcEy7g>
    <xmx:Wj0pa9YDw1jT5qYrR1DMzhPg1Z1MKfNIpyhNEYtHszy4-f8jnTnniQ>
    <xmx:Wj0pa_8fimM2x7NOwd2Df-pzvbNhT72f9sy1oNObvUkYeHcjKDQnXj6c>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:12 -0500 (EST)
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
Subject: [RFC PATCH v1 07/19] landlock: Refactor find_rule(domain) as landlock_find_rule(landlock_rules)
Date: Mon, 21 Dec 2026 14:51:41 +0000
Message-ID: <20261221145202.843816-8-m@maowtm.org>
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

This refactor out the RB tree searching code for reuse later on the
committed supervisor ruleset during access checks, and also in the
implementation of LANDLOCK_ADD_RULE_INTERSECT.

Deliberately creates a private find_rule_in_tree() function which returns
non-const pointer for use later for LANDLOCK_ADD_RULE_INTERSECT.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/domain.c  | 30 +---------------------------
 security/landlock/ruleset.c | 39 +++++++++++++++++++++++++++++++++++++
 security/landlock/ruleset.h |  4 ++++
 3 files changed, 44 insertions(+), 29 deletions(-)

diff --git a/security/landlock/domain.c b/security/landlock/domain.c
index 58cce37eb126..54c71330ef2b 100644
--- a/security/landlock/domain.c
+++ b/security/landlock/domain.c
@@ -97,34 +97,6 @@ void landlock_put_domain_deferred(struct landlock_domain *const domain)
 	}
 }
 
-/* The returned access has the same lifetime as the domain. */
-static const struct landlock_rule *
-find_rule(const struct landlock_domain *const domain,
-	  const struct landlock_id id)
-{
-	const struct rb_root *root;
-	const struct rb_node *node;
-
-	root = landlock_get_rule_root((struct landlock_rules *)&domain->rules,
-				      id.type);
-	if (IS_ERR(root))
-		return NULL;
-	node = root->rb_node;
-
-	while (node) {
-		struct landlock_rule *this =
-			rb_entry(node, struct landlock_rule, node);
-
-		if (this->key.data == id.key.data)
-			return this;
-		if (this->key.data < id.key.data)
-			node = node->rb_right;
-		else
-			node = node->rb_left;
-	}
-	return NULL;
-}
-
 /**
  * landlock_unmask_layers - Remove the access rights in @masks which are
  *                          granted by a matching rule
@@ -152,7 +124,7 @@ bool landlock_unmask_layers(const struct landlock_domain *const domain,
 	if (!masks)
 		return true;
 
-	rule = find_rule(domain, id);
+	rule = landlock_find_rule(&domain->rules, id);
 	if (!rule)
 		return false;
 
diff --git a/security/landlock/ruleset.c b/security/landlock/ruleset.c
index 6dea3456b4b4..3f1d06620e78 100644
--- a/security/landlock/ruleset.c
+++ b/security/landlock/ruleset.c
@@ -289,6 +289,45 @@ int landlock_store_rule(struct landlock_rules *const rules,
 	return 0;
 }
 
+static struct landlock_rule *find_rule_in_tree(const struct rb_root *const root,
+					       const struct landlock_id id)
+{
+	struct rb_node *node = root->rb_node;
+
+	while (node) {
+		struct landlock_rule *this =
+			rb_entry(node, struct landlock_rule, node);
+
+		if (this->key.data == id.key.data)
+			return this;
+		if (this->key.data < id.key.data)
+			node = node->rb_right;
+		else
+			node = node->rb_left;
+	}
+	return NULL;
+}
+
+/**
+ * landlock_find_rule - Look up a rule in stable rule storage
+ *
+ * @rules: Storage kept alive and unchanged by the caller.
+ * @id: Rule identifier to look up.
+ *
+ * Return: A matching rule with the lifetime of @rules, or NULL.
+ */
+const struct landlock_rule *
+landlock_find_rule(const struct landlock_rules *const rules,
+		   const struct landlock_id id)
+{
+	const struct rb_root *root;
+
+	root = landlock_get_rule_root((struct landlock_rules *)rules, id.type);
+	if (IS_ERR(root))
+		return NULL;
+	return find_rule_in_tree(root, id);
+}
+
 static void build_check_layer(void)
 {
 	const struct landlock_layer layer = {
diff --git a/security/landlock/ruleset.h b/security/landlock/ruleset.h
index c7d1eaaf8fe3..231e638f6509 100644
--- a/security/landlock/ruleset.h
+++ b/security/landlock/ruleset.h
@@ -235,6 +235,10 @@ int landlock_copy_rules(struct landlock_rules *const dst,
 
 void landlock_free_rules(struct landlock_rules *const rules);
 
+const struct landlock_rule *
+landlock_find_rule(const struct landlock_rules *const rules,
+		   const struct landlock_id id);
+
 /**
  * landlock_get_rule_root - Get the root of a rule tree by key type
  *
-- 
2.56.1

