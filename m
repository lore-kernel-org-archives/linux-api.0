Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864782;
	b=1s3QN3nBP56XIGiIflxgtpTwEeQ3PRvrwEtZND5NJNZuIWZ7M+8ffiHuGnfjLNUN+7At
	 L1v2WgRhBOK9eq4rPT6/J2mXAmqimzSnbsKdW4wGW4c7SZQ7rtJNNzXERQVc/WcAsiaN6
	 scBqErK/DuFOe8ozZRmofUUJGmkh+lyb2CE2Mf1bFRuFsjF2/rZPl83IXeATkG30kWCDq
	 7AvA7WDvc9+Yx9foyhTSLKTkhEjgYyM0zn/hUqy+QE/ScfiNKbc5cltsbooXXCkrqfVRx
	 jD/ZW/pX62PpdNyZfF49xfq5ds12G28nW24YsWEv355K3xjmaLJBUYbX7wmHRVQ8Qwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864782;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=ltUqY5Jdm3f7wolXfAaYAwRyjjIxxhEVjeCOgoKSkz4=;
	b=aVqVbrvQ2E9uZM7iiw0M4+A7vZT+NO5oH+iddG+1vhbKNXINXVaeLnZsRQ3CxfNTBf/E
	 uJLfT2of0Y17l9Cu7d0CmnMmz7Ez5OLny48T6GqDPT+molKj5Tapo0Pz/DoQexLWNsHs+
	 Mke/O4DILQOOb+GXacnQF47qqskrtR2tLHxwHE7tzQXOEhfmgFjwfS2IrUJ2ZT5iXKj2S
	 AbE/xjb4MRQcFAc3Tq68IYkvKwo/XKcH+g7N2gMjuPgcrRqa4Yap5HvOzmo3dTbyQdIBx
	 R7WtOU7NI7sje3kTeXv2cigSfsScdD/tr6Jy5i+9m9KXP4rdJDkDli8LqDxX3MlzF9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=hdaFYrqZ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qHVk31F8;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F0F606A334
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F0F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=hdaFYrqZ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qHVk31F8
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 281DB1400207
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:01 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 09:53:01 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864781; x=
	1797951181; bh=ltUqY5Jdm3f7wolXfAaYAwRyjjIxxhEVjeCOgoKSkz4=; b=h
	daFYrqZ59gn0ktqIs0amiHoHdPm3ofkZCDnf9jOtJ4daU69uTfdoGO3WceBmQVfk
	Qt+iT+d0aLXMHw0h0np+J+B9G95lmPzdPcv+Dku1E8cY+VK5KQ/fZWYRhhGD7ufo
	KHW//U3+KiA0mfrHr7raQ6F0uTp2HDy6uXmjY+l04oNYV5fbaOV7G7RMqEJKDAvy
	QE/fnS/WGpAmkfV5CdickC/Y/zfAqknvTBr7xPrMEQDWZmGIDn6eQekExYu4pfc7
	KDJ8B0hfQc6K6XODX+ecd7l9JPe4oZhRxdxA5gKh9tzEQvxwqsKcrtBTviwrP6o2
	GxGh9w9XWW+6imCm04UMA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864781; x=1797951181; bh=l
	tUqY5Jdm3f7wolXfAaYAwRyjjIxxhEVjeCOgoKSkz4=; b=qHVk31F8OadDQNvLB
	dZoggml01OT9Ro2hTxwPiLULvWbgpnB/uOkSCctIJJUgspZ+Ws61Ipp+YS3r/xeD
	h3V5Kri2Shwy0RIpwxFClnks/QEhxZVV1/xpVQISVhZMx78ih3+Hkt5r2yvV5h66
	bLPIRM7bOTUl5hhVmbh+BNnIlxLN7NFF4I19RWYz6VuZZidTEfqhaMEIjHwJTkyG
	YMOcKyKBU1tfQ+myeNMmTLR0gzx8Bqxh/ID1VGGOUifWt8ZbL27AZkZvgAWiJqC1
	v3RY/qqWSoNYtshKPux00bOyhM/umM2iN0cSZkeQrW/RmL4JotBoRDFczSYOFcTB
	11hGQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864781; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EF+XcX7Owkqzv3FJejMGyMB8EganBnuusCYA3ZH6yGH4YAg
	K8q15sT2b9HF9ifgHeHXsvOVm0QpzQPQoXPnrfhYBxzQVBlooUmQd9SxxZOuk8gz
	1jxT2t/4JYMyUG1jSQE0JOqzarmv2G5DwmAJnaD0UFJHpi91H4/gkohVFlDdFIHi
	Pj/vtk8RVlYNYDTMdVlfp7meKulGhpO/I+pPsFdf/GVQGdDl6yNUFeuOZNpDUayC
	izhA33iJW171dEj66vinwfDzGQiEGsJnSy96A6T32upHB1KYjbKKGD8uamzT0sa7
	Ecj/KrCprM+R5njXruel7kQqoNcaFXtnU9n3atA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qaOSE0yjs6juT3/pi4eCIOA+UddRce6/5yyV287TDrk=:EMlM4rA/no8NrKIaziXe6DevIdpxvTrTnu2CI1/4EUo=;
X-ME-Sender: <xms:TD0payKBqP0rtXO3SNE8zpGnnOHZ3vCqze-3ZXKxpCLxmk-brU0XJQ>
    <xme:TD0pa1XFGrwop5LzQikIevNsdnIr7dDrlpnHIio6CDb20t0w95cSESSrdHZ1PPrB8
    yJ8bzokgu5Znr-J_cqztpXk6JLnLlnwCHI1gluIYDH4__8GJzE_eA0>
X-ME-Received: <xmr:TD0pa2jhRAEEpwxNufvCLSJV0RQdOnGbZ0Irk5mWkjh-osaYbQjkxxIGH6uUBnDzlXqxn4DVdu7YY23VE1cDcV2->
X-ME-Proxy-Cause: dmFkZTE2dwOrADxX/2AjvjcSxnjdvcG0hk3v75dIyvUQMC2Pq9sDskcEgliafU6ycmCp27
    yendlXYGEtZ63vWpUo4WTZyPdOHna4dEBT2oEsqeRsX2FDOZ2dudwF3dpVU/uXRy6PPhq9
    yNmoPgKIn5Adg6WizhjZi8WHn+tpX0aye7EBdBSgGL3q+obzPeon6JG870gKkkTVn8O5jU
    ATrd77+CcqMM2ko3GTvBXxiQVcBcH85J+xBNXu7mlNpWcyrGl9295DElD3td+rUbr9K6gF
    l7Vo5y2FJvGvm22qgSau9JlGTLeK8ZZp9p6/yncrvvQCdc7jQNz1/Bhy2i/YK9rrO2tFB1
    8W6XLxvQPhtek7mnf8TmbajS45DadTaeCH9rJIpv9wOvtwx4rdl2XaWHh5XFoiROBiwlII
    PlamvkOKHC2xaw/yr3D9aHcc3OSAN+ZsXq5WYEkGAK5Umkd4rtb0JXDFcClEpqleCF6n7d
    xPmpudqn2vaCpE4hexGdljHVF2WWorOZSxUH5Nel3soaEqlqMPd67wzCEY/qfpUC8+JqGi
    Dg9t25vQBYbhm8XzoQUTdILBcv4ssOWCGp32Z1PvFD813+TzWQshhnU+YQf1DQFTnKX2Aj
    rPzFotu7uUoB6ts18m+DsGWHqwhJa817Ndl5jVKzDL/LzCoK7+H6opSf5SRQ
X-ME-Proxy: <xmx:TD0paxtvZEeEuZ3ltNtzX1rkinogJxVYUAI7fuhjxQUdkPq7TtUkxA>
    <xmx:TD0pa2xa-yWAIH8Uf0PL7XGn9syIbeiYEa3thKbA1crVl63Sc0Jnfg>
    <xmx:TD0pa2YqyLzMDcqCYPPdFvyucsBbsJfoQoKALTxLJxUYi7IgOjuo2g>
    <xmx:TD0pa1Vwngq07IEt11GXjgbrUWNP_pSqBh5ffASy75FVQ3rfUzItHw>
    <xmx:TT0pa0__qeWLABxcSzPKUwQPvix4VbNZvImO98r1rPQA0jiA73dv8coq>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:52:58 -0500 (EST)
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
Subject: [RFC PATCH v1 02/19] landlock: Split inherit_tree into copy_rules and copy_ruleset
Date: Mon, 21 Dec 2026 14:51:36 +0000
Message-ID: <20261221145202.843816-3-m@maowtm.org>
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

This is so that the next patch can use this function to copy a
landlock_rules outside of a ruleset.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/domain.c  | 41 +-----------------------
 security/landlock/ruleset.c | 64 +++++++++++++++++++++++++++++++++++++
 security/landlock/ruleset.h |  3 ++
 3 files changed, 68 insertions(+), 40 deletions(-)

diff --git a/security/landlock/domain.c b/security/landlock/domain.c
index 71756c68d08e..2aba99e11ffb 100644
--- a/security/landlock/domain.c
+++ b/security/landlock/domain.c
@@ -346,37 +346,6 @@ static int merge_ruleset(struct landlock_domain *const dst,
 	return 0;
 }
 
-static int inherit_tree(struct landlock_domain *const parent,
-			struct landlock_domain *const child,
-			const enum landlock_key_type key_type)
-{
-	struct landlock_rule *walker_rule, *next_rule;
-	struct rb_root *parent_root;
-	int err = 0;
-
-	might_sleep();
-
-	parent_root = landlock_get_rule_root(&parent->rules, key_type);
-	if (IS_ERR(parent_root))
-		return PTR_ERR(parent_root);
-
-	/* Copies the @parent inode or network tree. */
-	rbtree_postorder_for_each_entry_safe(walker_rule, next_rule,
-					     parent_root, node) {
-		const struct landlock_id id = {
-			.key = walker_rule->key,
-			.type = key_type,
-		};
-
-		err = landlock_store_rule(&child->rules, id,
-					  &walker_rule->layers,
-					  walker_rule->num_layers);
-		if (err)
-			return err;
-	}
-	return err;
-}
-
 static int inherit_ruleset(struct landlock_domain *const parent,
 			   struct landlock_domain *const child)
 {
@@ -386,18 +355,10 @@ static int inherit_ruleset(struct landlock_domain *const parent,
 	if (!parent)
 		return 0;
 
-	/* Copies the @parent inode tree. */
-	err = inherit_tree(parent, child, LANDLOCK_KEY_INODE);
+	err = landlock_copy_rules(&child->rules, &parent->rules);
 	if (err)
 		return err;
 
-#if IS_ENABLED(CONFIG_INET)
-	/* Copies the @parent network port tree. */
-	err = inherit_tree(parent, child, LANDLOCK_KEY_NET_PORT);
-	if (err)
-		return err;
-#endif /* IS_ENABLED(CONFIG_INET) */
-
 	if (WARN_ON_ONCE(child->num_layers <= parent->num_layers))
 		return -EINVAL;
 
diff --git a/security/landlock/ruleset.c b/security/landlock/ruleset.c
index 11776b138a56..748338837342 100644
--- a/security/landlock/ruleset.c
+++ b/security/landlock/ruleset.c
@@ -333,6 +333,70 @@ int landlock_insert_rule(struct landlock_ruleset *const ruleset,
 	return err;
 }
 
+static int copy_tree(struct landlock_rules *const dst,
+		     struct landlock_rules *const src,
+		     const enum landlock_key_type key_type)
+{
+	struct landlock_rule *walker_rule, *next_rule;
+	struct rb_root *src_root;
+	int err = 0;
+
+	might_sleep();
+
+	src_root = landlock_get_rule_root(src, key_type);
+	if (IS_ERR(src_root))
+		return PTR_ERR(src_root);
+
+	rbtree_postorder_for_each_entry_safe(walker_rule, next_rule, src_root,
+					     node) {
+		const struct landlock_id id = {
+			.key = walker_rule->key,
+			.type = key_type,
+		};
+
+		err = landlock_store_rule(dst, id, &walker_rule->layers,
+					  walker_rule->num_layers);
+		if (err)
+			return err;
+	}
+	return err;
+}
+
+/**
+ * landlock_copy_rules - Copy all rules from @src into @dst
+ *
+ * @dst: Empty rule storage to copy into.
+ * @src: Rule storage to copy.
+ *
+ * Insert a copy of each rule in @src into @dst.  References to underlying
+ * landlock objects are acquired for @dst.  On failure, the caller must
+ * still free any partially copied rules.
+ *
+ * The caller must ensure no concurrent modifications is possible on either
+ * @src or @dst.  In the case where @src is contained within a ruleset, the
+ * caller must hold the ruleset lock.
+ *
+ * Return: 0 on success, -errno on failure.
+ */
+int landlock_copy_rules(struct landlock_rules *const dst,
+			struct landlock_rules *const src)
+{
+	int err;
+
+	might_sleep();
+	err = copy_tree(dst, src, LANDLOCK_KEY_INODE);
+	if (err)
+		return err;
+
+#if IS_ENABLED(CONFIG_INET)
+	err = copy_tree(dst, src, LANDLOCK_KEY_NET_PORT);
+	if (err)
+		return err;
+#endif /* IS_ENABLED(CONFIG_INET) */
+
+	return 0;
+}
+
 void landlock_free_rules(struct landlock_rules *const rules)
 {
 	struct landlock_rule *freeme, *next;
diff --git a/security/landlock/ruleset.h b/security/landlock/ruleset.h
index 3a38d7079dc2..f2f0e06ca169 100644
--- a/security/landlock/ruleset.h
+++ b/security/landlock/ruleset.h
@@ -220,6 +220,9 @@ int landlock_store_rule(struct landlock_rules *const rules,
 			const struct landlock_layer (*layers)[],
 			const size_t num_layers);
 
+int landlock_copy_rules(struct landlock_rules *const dst,
+			struct landlock_rules *const src);
+
 void landlock_free_rules(struct landlock_rules *const rules);
 
 /**
-- 
2.56.1

