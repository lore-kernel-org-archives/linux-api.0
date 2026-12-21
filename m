Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864809;
	b=qDv5pHnieOjdxJI2CkeB4ZMig1WosBgDq5ga8Wl6RVCWln6YUSX4L92uiNp5usfqIDwr
	 gCs5teLfHG/CPOjLZI5sn104tSFvIeonn2e4PI3tlvPKKgX2DfpC2JKmp1qGbE1kaD+Om
	 LycZsgkoJUSa35JvASc2N2CuPUuw/wCAERp8Gli7S/u+iJgUa+CsIVw8htUf419rQqoiv
	 Gaf1jP8mJMpFG3cxzBlmt9JoJKJ4LfXU6Egimd2I/pX56QeGIIhaToyn2vcKbkPMgnYnL
	 eP9e5+OKT7LjP32PbEkxHe9hci2fCxVHLpujP975jtawX4Ibw0UxXCOMsRysDrzXECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864809;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=yMMM+2HA3A4lswMHnuQ+5reFKe1uhmuj+EK1x57y3es=;
	b=dsI2487EtzQDDGa3NnmGiT8tscZPc2KVMDu5ri9gzvfOqDkbJHq7a5caiUz5UPA99GyJ
	 AhpH3fK94ifQjEJ+hkfcmxfyWsG41fyUGUh8iqkGX66FQA/2YEL1/b6FZy6xuj5Pb+d9n
	 YCJEL5sCndJxmgezlNFRvjQI/sPbdh3if05a4kfK1yvNd1fBbgg3Wut8dlxuSTyeg0SaT
	 VsGvlLXZrYx9elfuMzdd7nmLwcKFEUIpTtjfWE6yO/b1RZQxZpPlhEEUD523DHkPKZhLv
	 HuU21LHPRZgAmQAxri58lwlGSKd9Q4hYN9T5zFfjPzvoultskQy9LZaUlYCxARoJLqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=N5oA97UI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WAlvhnh1;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D8C606A336
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D8C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=N5oA97UI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WAlvhnh1
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 824901400212
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:27 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 09:53:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864807; x=
	1797951207; bh=yMMM+2HA3A4lswMHnuQ+5reFKe1uhmuj+EK1x57y3es=; b=N
	5oA97UIDqoe+2EoBIvlpeX3y2upqnvSJ2NKWEBFHlONTYofo6qEklnaHCHJuvXm9
	l0WXPz42B7UpV4/czCNPp8z/nRzxXHVlMgnzvva/5boMWjGlYvL4bO9JDNnBrvKD
	j4cd1kz8BFmPGU1KhLjSDB8Nm6ZOr1yySzPG5pAHyqGz3f2O7a+KXWUHWpQTiYT8
	ZIzZHeAfIKBkk72lwjF4ABVlAFFcgmm8rEX6T2HaO/+qj/ETNlVKLgzuhv4aPQ3n
	m9cNzlEY59SIWVMCJjLvFuiGtTxG6II42pwhYF4RIeiukFWfPguxgoeCt8EvTI5M
	PSyg0l5rZUJUHlaQ90vLQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864807; x=1797951207; bh=y
	MMM+2HA3A4lswMHnuQ+5reFKe1uhmuj+EK1x57y3es=; b=WAlvhnh1c1UBV2sFp
	Mu/LwxWVjo75CBrkWRhz25UThZduPjOrEhnvS6zc67unC5+179BvhiyLXmrA1kwV
	vaj6/F+A8tSLqHsxkQjES+W73M/93L3BWSaIr22S4FR7ENZpng2P3b/B6idr9v6t
	GtT4j3c1/M2eBFtP5k72MzlyRCmq5SfZX8SNiy69u2aG1Ip0FVrL+V0/vYFcOD/Z
	EFm/fxOm6iDTX88JjyO2UeldsbiJEkyj8K+KsyCLXI4IEHdU5AhROlWdSRqweZzV
	x5sNl0qCwMqn7IYqkc9OcUXbVgFQ8AQ3nmcXWaPXt0TREVTDj7fjkPtDdSfD5w/R
	JsWbQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864807; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Mj+inLshUtdGSMYJ8HuabsoOi+VgYePpbKjxb36E06NDwiS
	sk5UheqWDFcxTdk+tYc+DuK2y3jSPLq3k6RbSGZsPkioRRRz0Kvf4KPJQrY+jQiC
	KGWZmfTI+wEgK27YF3i6J9oX/BcoSiJJuGAe+Gqaud8yZUF3wSR7Q08WyT1PtdDQ
	erTAvHZUNQetymgsQN+LFwpPbTJrhl7F/Bom7KMxt6Fxt5uFjJHBYJjCKiSo+kof
	bwVonxh7+qEAvsCCCGD79mZ4cGesGe9H4+Udd8GvUR4rBX/mcsUBGf7cExQ8obJr
	uto0Ld7cuyoNNfd5HF9VbvZD/OkNtiR1/BhzQ0Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:jj43jf/SYQH0AVr1jG9TWwbtu1xPweWvL7/GPUSJgyY=:sILQmyGA3rgiQoJNkiVLwt3hJWLZUNdLCCASvzGL3ec=;
X-ME-Sender: <xms:Zz0pa_G3FsJ4Z4qx49xfrBxhQJAqGEbxqgr3VdacXpd7uJtLYYaX9g>
    <xme:Zz0pa1sjgW4RQfHJplUct4ghFujW_2_i_rTWQ7qO39-Uji2XK-01UY-J3E_AQmjjL
    vYvJzV49X8ZqUVXhygl3_AObAjExxSLqKWiMO3A57Pgujg7hjGocGWo>
X-ME-Received: <xmr:Zz0pa5oNo2QRvtJGW2-jyu-outc80VV-Tuu9-lUsokOMg9UWtQqw2uS02lLFYWTAukkXeGP9jVlvx9wBE5mrLqSl>
X-ME-Proxy-Cause: dmFkZTEejjPdsaSCZ7LZVNlVN3J8s3mlCdGvbIl1H90xV3zQogoEknkunPn9TjWjbbK5ud
    ejlKREQroH3MG9qt0iFruhFJMSJC9HoDehbzGEoYyvw7jUJO3RQM29hXaYWNmdbxlujRj/
    0rxkLS8QjVfmRJzZQsDQ2RPXKPKnjyqWprJNiayPATuK8eEDbqTEt1SWEapANfZnk3sE3o
    zojIMhEhT/cdsEhcfgRVbQcDLYXaqIWybCRo3LbrIiLGclu+QD8O+HaGFKcj4aoebmNRJE
    4GTtWtpfgQiXvC5QlXqfY/oMJ8+P79zuZ+pS88PJE1y3QoMn86+c9+kWxbqQKMq1hma1lt
    7i/N0PXQQnBAb2jyTYndT/jyJ7ARaRjUVVYDkixV4X+G+24BA20WRtAkUT8HTs597NRiwf
    nNIguZQQuK2UThSxQdMyx6SNidEM+uVbN6sQCwByVmmtGkOXy9+FrFFTGlvU/aQngnWDpT
    E4zbkihWKkWeDpT64GNZSgu0VwQzFHsjLJtXmVXUe/w5VSvfULU1Wbr60aFmSMXD8vOEr7
    zB+RlrFTnQXUDozuuzfhPF3sA3nMGzqbymDBcYt40sSZHOjz/70dnEZgcjlY1A2HcJcxw/
    cmfgjTZHyDYCGebz+MrMHA2KQmIbQyXYhIsRJ0wpAN/uAFxLL4D/3esjQnVw
X-ME-Proxy: <xmx:Zz0pa8mk1alVRoBuyTXj8ToI-CG5z3qfexidCdYgUkrWG84tLxtCBw>
    <xmx:Zz0pa2jF_Fc-B3NFUSDpOUr0UGHaQ8poVnRmXY5BxcbQr7UWO-sTHQ>
    <xmx:Zz0pazVHXWmlXmD0zsSN-X02bF0LPFz-vA1MJlsiaRIcgH5kUz_Qvg>
    <xmx:Zz0pa_uRgv-yRtFKfQhnPTF9UvQ2LV6gzoBRtSHFRbmNPtY4eaBrCQ>
    <xmx:Zz0pa47Ef62ecQpVoHWK_2UNoipNWD2LxMQUXt8XObWlokxlifg1BJnD>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:25 -0500 (EST)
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
Subject: [RFC PATCH v1 12/19] landlock: Implement LANDLOCK_ADD_RULE_INTERSECT
Date: Mon, 21 Dec 2026 14:51:46 +0000
Message-ID: <20261221145202.843816-13-m@maowtm.org>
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

A landlock_add_rule() flag that allows removing previously added rules and
access rights in existing rules.  This is intended to be used with the
supervisor ruleset, in which dynamically taking away access is useful, but
this API can also be used for "normal" rulesets too, for consistency.

The API works by "intersecting" the user-provided allowed access bits with
the one in the existing rule (if any), and updating the rule with the
result.  If a rule becomes empty (i.e. no access and not quiet), it is then
removed from the rbtree.

The slightly involved KUnit test verifies that the intersect operation
results in the correct rbtree.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 Documentation/userspace-api/landlock.rst |   4 +-
 include/uapi/linux/landlock.h            |  11 +
 security/landlock/ruleset.c              | 370 ++++++++++++++++++++++-
 security/landlock/syscalls.c             |  74 +++--
 4 files changed, 421 insertions(+), 38 deletions(-)

diff --git a/Documentation/userspace-api/landlock.rst b/Documentation/userspace-api/landlock.rst
index 25c834f066d2..b1648a21e1a4 100644
--- a/Documentation/userspace-api/landlock.rst
+++ b/Documentation/userspace-api/landlock.rst
@@ -431,8 +431,8 @@ A supervisor ruleset is created with the
 
 Rules are added to the supervisor ruleset using ``landlock_add_rule()``,
 and must be explicitly committed using the ``LANDLOCK_IOCTL_COMMIT`` ioctl.
-Any number of rules (including zero) may be added before a commit
-operation:
+Any number of rules (including zero) may be added or removed (via
+``LANDLOCK_ADD_RULE_INTERSECT``) before a commit operation:
 
 .. code-block:: c
 
diff --git a/include/uapi/linux/landlock.h b/include/uapi/linux/landlock.h
index a21c83dbf598..48de3d449805 100644
--- a/include/uapi/linux/landlock.h
+++ b/include/uapi/linux/landlock.h
@@ -145,10 +145,21 @@ struct landlock_ruleset_attr {
  *     allowed_access in the passed in rule_attr.  When this flag is
  *     present, the caller is also allowed to pass in an empty
  *     allowed_access.
+ *
+ * %LANDLOCK_ADD_RULE_INTERSECT
+ *     Instead of adding to the existing access rights or quiet flag for a
+ *     rule, intersect the existing access rights or quiet flag with the
+ *     values specified by the caller.  If the intersection results in an
+ *     empty rule (i.e. no access rights and not quiet), the rule is
+ *     removed.
+ *
+ *     This can be used to remove rules or reduce access rights on
+ *     supervisor rulesets.
  */
 
 /* clang-format off */
 #define LANDLOCK_ADD_RULE_QUIET			(1U << 0)
+#define LANDLOCK_ADD_RULE_INTERSECT		(1U << 1)
 /* clang-format on */
 
 /**
diff --git a/security/landlock/ruleset.c b/security/landlock/ruleset.c
index 3f1d06620e78..99bb483b15d9 100644
--- a/security/landlock/ruleset.c
+++ b/security/landlock/ruleset.c
@@ -197,7 +197,7 @@ static void build_check_ruleset(void)
  *
  * When user space requests to add a new rule to a ruleset, @layers only
  * contains one entry and this entry is not assigned to any level.  In this
- * case, the new rule will extend @rules, similarly to a boolean OR between
+ * case, the new rule will extend @rules, similar to a boolean OR between
  * access rights.
  *
  * When merging a ruleset in a domain, or copying a domain, @layers will be
@@ -241,7 +241,11 @@ int landlock_store_rule(struct landlock_rules *const rules,
 			continue;
 		}
 
-		/* Only a single-level layer should match an existing rule. */
+		/*
+		 * If we match an existing rule, we either are extending a ruleset,
+		 * or we are merging a ruleset into a domain.  Either case, we
+		 * should only have a single layer to add.
+		 */
 		if (WARN_ON_ONCE(num_layers != 1))
 			return -EINVAL;
 
@@ -264,8 +268,9 @@ int landlock_store_rule(struct landlock_rules *const rules,
 			return -EINVAL;
 
 		/*
-		 * Intersects access rights when it is a merge between a
-		 * ruleset and a domain.
+		 * Add the new layer to the existing rule (effectively intersects
+		 * access rights) when it is a merge between a ruleset and a
+		 * domain.
 		 */
 		new_rule = create_rule(id, &this->layers, this->num_layers,
 				       &(*layers)[0]);
@@ -343,27 +348,111 @@ static void build_check_layer(void)
 	BUILD_BUG_ON(layer.access < LANDLOCK_MASK_ACCESS_FS);
 }
 
+/**
+ * intersect_rule - Intersects with a stored rule in place, removing it if
+ * it becomes empty.
+ *
+ * @ruleset: The ruleset to operate on.
+ * @id: The target rule to intersect.
+ * @access: Access mask to intersect with the existing rule.
+ * @quiet: If false, clears the quiet flag on the rule.
+ *
+ * @ruleset must be locked by the caller.
+ *
+ * Return: 0 on success, negative error code on failure.
+ */
+static int intersect_rule(struct landlock_ruleset *const ruleset,
+			  const struct landlock_id id,
+			  const access_mask_t access, const bool quiet)
+{
+	struct rb_root *root;
+	struct landlock_rule *rule;
+	access_mask_t handled;
+
+	might_sleep();
+	lockdep_assert_held(&ruleset->lock);
+
+	if (is_object_pointer(id.type) && WARN_ON_ONCE(!id.key.object))
+		return -ENOENT;
+
+	/*
+	 * Get the handled access for this ruleset so that we can remove empty
+	 * rules.  Empty rules do not necessarily have no access bits set,
+	 * instead the only access left are unhandled accesses (excluding
+	 * refer), because access masks in rules are absolute (i.e. ORed with
+	 * unhandled accesses when inserting them).
+	 */
+	switch (id.type) {
+	case LANDLOCK_KEY_INODE:
+		/*
+		 * No need to worry about refer here: If refer is unhandled, it is
+		 * not possible to insert rules with refer access in the first
+		 * place.
+		 */
+		handled = ruleset->layer.handled.fs;
+		break;
+#if IS_ENABLED(CONFIG_INET)
+	case LANDLOCK_KEY_NET_PORT:
+		handled = ruleset->layer.handled.net;
+		break;
+#endif /* IS_ENABLED(CONFIG_INET) */
+	default:
+		WARN_ON_ONCE(1);
+		return -EINVAL;
+	}
+
+	root = landlock_get_rule_root(&ruleset->rules, id.type);
+	if (IS_ERR(root))
+		return PTR_ERR(root);
+
+	/* We're going to modify *rule, so need a pointer to non-const */
+	rule = find_rule_in_tree(root, id);
+	if (!rule)
+		return 0;
+
+	if (WARN_ON_ONCE(rule->num_layers != 1 || rule->layers[0].level != 0))
+		return -EINVAL;
+
+	rule->layers[0].access &= access;
+	rule->layers[0].flags.quiet &= quiet;
+	if (!(rule->layers[0].access & handled) &&
+	    !rule->layers[0].flags.quiet) {
+		rb_erase(&rule->node, root);
+		free_rule(rule, id.type);
+		WARN_ON_ONCE(!ruleset->rules.num_rules);
+		ruleset->rules.num_rules--;
+	}
+	return 0;
+}
+
 /* @ruleset must be locked by the caller. */
 int landlock_insert_rule(struct landlock_ruleset *const ruleset,
 			 const struct landlock_id id,
 			 const access_mask_t access, const u32 flags)
 {
-	struct landlock_layer layers[] = { {
-		.access = access,
-		/*
-		 * When @level is zero, landlock_store_rule() extends @ruleset.
-		 */
-		.level = 0,
-		.flags = {
-			.quiet = !!(flags & LANDLOCK_ADD_RULE_QUIET),
-		},
-	} };
+	const bool quiet = !!(flags & LANDLOCK_ADD_RULE_QUIET);
 	int err;
 
 	build_check_layer();
 	lockdep_assert_held(&ruleset->lock);
-	err = landlock_store_rule(&ruleset->rules, id, &layers,
-				  ARRAY_SIZE(layers));
+	if (flags & LANDLOCK_ADD_RULE_INTERSECT) {
+		err = intersect_rule(ruleset, id, access, quiet);
+	} else {
+		struct landlock_layer layers[] = { {
+			.access = access,
+			/*
+			 * When @level is zero, landlock_store_rule() extends
+			 * @ruleset.
+			 */
+			.level = 0,
+			.flags = {
+				.quiet = quiet,
+			},
+		} };
+
+		err = landlock_store_rule(&ruleset->rules, id, &layers,
+					  ARRAY_SIZE(layers));
+	}
 
 #ifdef CONFIG_TRACEPOINTS
 	if (!err)
@@ -470,3 +559,252 @@ void landlock_put_ruleset(struct landlock_ruleset *const ruleset)
 	if (ruleset && refcount_dec_and_test(&ruleset->usage))
 		free_ruleset(ruleset);
 }
+
+#ifdef CONFIG_SECURITY_LANDLOCK_KUNIT_TEST
+
+#include <kunit/test.h>
+
+static void release_test_object(struct landlock_object *const object)
+	__releases(object->lock)
+{
+	spin_unlock(&object->lock);
+}
+
+static const struct landlock_object_underops test_underops = {
+	.release = release_test_object,
+};
+
+static void put_test_object(void *object)
+{
+	landlock_put_object(object);
+}
+
+static void put_test_ruleset(void *ruleset)
+{
+	landlock_put_ruleset(ruleset);
+}
+
+#define TEST_HANDLED_FS \
+	(LANDLOCK_ACCESS_FS_READ_FILE | LANDLOCK_ACCESS_FS_WRITE_FILE)
+#define TEST_UNHANDLED_FS          \
+	(LANDLOCK_MASK_ACCESS_FS & \
+	 ~(TEST_HANDLED_FS | _LANDLOCK_ACCESS_FS_INITIALLY_DENIED))
+
+struct intersect_fixture {
+	struct landlock_ruleset *ruleset;
+	struct landlock_object *obj1;
+	struct landlock_object *obj2;
+};
+
+static int intersect_test_init(struct kunit *const test)
+{
+	struct intersect_fixture *fix;
+
+	fix = kunit_kzalloc(test, sizeof(*fix), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, fix);
+
+	fix->obj1 = landlock_create_object(&test_underops, test);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fix->obj1);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, put_test_object,
+						  fix->obj1));
+
+	fix->obj2 = landlock_create_object(&test_underops, test);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fix->obj2);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, put_test_object,
+						  fix->obj2));
+
+	fix->ruleset = landlock_create_ruleset(TEST_HANDLED_FS, 0, 0, 0);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, fix->ruleset);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, put_test_ruleset,
+						  fix->ruleset));
+
+	test->priv = fix;
+	return 0;
+}
+
+struct intersect_test_case {
+	const char *name;
+	access_mask_t initial_access;
+	bool initial_quiet;
+	bool intersect_existing_rule;
+	access_mask_t intersect_access;
+	bool intersect_quiet;
+	bool expect_deleted;
+	access_mask_t expect_access;
+	bool expect_quiet;
+};
+
+static const struct intersect_test_case intersect_cases[] = {
+	{
+		.name = "no_access_removed",
+		.initial_access = TEST_HANDLED_FS,
+		.intersect_existing_rule = true,
+		.intersect_access = TEST_HANDLED_FS,
+		.expect_deleted = false,
+		.expect_access = TEST_HANDLED_FS,
+	},
+	{
+		.name = "some_access_removed",
+		.initial_access = TEST_HANDLED_FS,
+		.intersect_existing_rule = true,
+		.intersect_access = LANDLOCK_ACCESS_FS_READ_FILE,
+		.expect_deleted = false,
+		.expect_access = LANDLOCK_ACCESS_FS_READ_FILE,
+	},
+	{
+		.name = "all_access_removed",
+		.initial_access = TEST_HANDLED_FS,
+		.intersect_existing_rule = true,
+		.intersect_access = 0,
+		.expect_deleted = true,
+	},
+	{
+		.name = "disjoint_access_removed",
+		.initial_access = LANDLOCK_ACCESS_FS_WRITE_FILE,
+		.intersect_existing_rule = true,
+		.intersect_access = LANDLOCK_ACCESS_FS_READ_FILE,
+		.expect_deleted = true,
+	},
+	{
+		.name = "disjoint_access_keep_quiet",
+		.initial_access = LANDLOCK_ACCESS_FS_WRITE_FILE,
+		.initial_quiet = true,
+		.intersect_existing_rule = true,
+		.intersect_access = LANDLOCK_ACCESS_FS_READ_FILE,
+		.intersect_quiet = true,
+		.expect_access = 0,
+		.expect_deleted = false,
+		.expect_quiet = true,
+	},
+	{
+		.name = "all_access_removed_keeps_quiet",
+		.initial_access = TEST_HANDLED_FS,
+		.initial_quiet = true,
+		.intersect_existing_rule = true,
+		.intersect_access = 0,
+		.intersect_quiet = true,
+		.expect_deleted = false,
+		.expect_access = 0,
+		.expect_quiet = true,
+	},
+	{
+		.name = "all_access_and_quiet_removed",
+		.initial_access = TEST_HANDLED_FS,
+		.initial_quiet = true,
+		.intersect_existing_rule = true,
+		.intersect_access = 0,
+		.intersect_quiet = false,
+		.expect_deleted = true,
+	},
+	{
+		.name = "intersect_non_quiet_keep_access",
+		.initial_access = TEST_HANDLED_FS,
+		.initial_quiet = false,
+		.intersect_existing_rule = true,
+		.intersect_access = TEST_HANDLED_FS,
+		.intersect_quiet = true,
+		.expect_deleted = false,
+		.expect_access = TEST_HANDLED_FS,
+	},
+	{
+		.name = "intersect_non_quiet_no_access",
+		.initial_access = TEST_HANDLED_FS,
+		.initial_quiet = false,
+		.intersect_existing_rule = true,
+		.intersect_access = 0,
+		.intersect_quiet = true,
+		.expect_deleted = true,
+	},
+	{
+		.name = "no_matching_rule",
+		.initial_access = TEST_HANDLED_FS,
+		.intersect_existing_rule = false,
+		.intersect_access = LANDLOCK_ACCESS_FS_READ_FILE,
+		.expect_deleted = false,
+		.expect_access = TEST_HANDLED_FS,
+	},
+};
+
+KUNIT_ARRAY_PARAM_DESC(intersect, intersect_cases, name);
+
+static void test_intersect_rule(struct kunit *const test)
+{
+	const struct intersect_test_case *const tc = test->param_value;
+	struct intersect_fixture *const fix = test->priv;
+	const struct landlock_id id1 = {
+		.type = LANDLOCK_KEY_INODE,
+		.key.object = fix->obj1,
+	};
+	const struct landlock_id id2 = {
+		.type = LANDLOCK_KEY_INODE,
+		.key.object = fix->obj2,
+	};
+	const struct landlock_rule *rule;
+	const u32 init_flags = tc->initial_quiet ? LANDLOCK_ADD_RULE_QUIET : 0;
+	const u32 int_flags =
+		LANDLOCK_ADD_RULE_INTERSECT |
+		(tc->intersect_quiet ? LANDLOCK_ADD_RULE_QUIET : 0);
+
+	/*
+	 * Insert rule on obj1 using absolute access masks (including unhandled
+	 * bits), matching landlock_append_fs_rule().
+	 */
+	scoped_guard(mutex, &fix->ruleset->lock) {
+		KUNIT_ASSERT_EQ(test, 0,
+				landlock_insert_rule(fix->ruleset, id1,
+						     tc->initial_access |
+							     TEST_UNHANDLED_FS,
+						     init_flags));
+		KUNIT_ASSERT_EQ(test, 1, fix->ruleset->rules.num_rules);
+		KUNIT_ASSERT_EQ(test, 2, refcount_read(&fix->obj1->usage));
+
+		KUNIT_ASSERT_EQ(test, 0,
+				landlock_insert_rule(
+					fix->ruleset,
+					tc->intersect_existing_rule ? id1 : id2,
+					tc->intersect_access |
+						TEST_UNHANDLED_FS,
+					int_flags));
+	}
+
+	KUNIT_EXPECT_PTR_EQ(test, NULL,
+			    landlock_find_rule(&fix->ruleset->rules, id2));
+	KUNIT_EXPECT_EQ(test, 1, refcount_read(&fix->obj2->usage));
+
+	rule = landlock_find_rule(&fix->ruleset->rules, id1);
+	if (tc->expect_deleted) {
+		KUNIT_EXPECT_PTR_EQ(test, NULL, rule);
+		KUNIT_EXPECT_TRUE(
+			test, RB_EMPTY_ROOT(&fix->ruleset->rules.root_inode));
+		KUNIT_EXPECT_EQ(test, 0, fix->ruleset->rules.num_rules);
+		KUNIT_EXPECT_EQ(test, 1, refcount_read(&fix->obj1->usage));
+	} else {
+		KUNIT_ASSERT_NOT_NULL(test, rule);
+		KUNIT_EXPECT_FALSE(
+			test, RB_EMPTY_ROOT(&fix->ruleset->rules.root_inode));
+		KUNIT_EXPECT_EQ(test, 1, fix->ruleset->rules.num_rules);
+		KUNIT_EXPECT_EQ(test, tc->expect_access | TEST_UNHANDLED_FS,
+				rule->layers[0].access);
+		KUNIT_EXPECT_EQ(test, tc->expect_quiet,
+				(bool)rule->layers[0].flags.quiet);
+		KUNIT_EXPECT_EQ(test, 2, refcount_read(&fix->obj1->usage));
+	}
+}
+
+static struct kunit_case ruleset_test_cases[] = {
+	KUNIT_CASE_PARAM(test_intersect_rule, intersect_gen_params),
+	{}
+};
+
+static struct kunit_suite ruleset_test_suite = {
+	.name = "landlock_ruleset",
+	.init = intersect_test_init,
+	.test_cases = ruleset_test_cases,
+};
+
+kunit_test_suite(ruleset_test_suite);
+
+#endif /* CONFIG_SECURITY_LANDLOCK_KUNIT_TEST */
diff --git a/security/landlock/syscalls.c b/security/landlock/syscalls.c
index d6ee8b2f46ff..07393aa4e4b7 100644
--- a/security/landlock/syscalls.c
+++ b/security/landlock/syscalls.c
@@ -643,13 +643,14 @@ static int add_rule_namespace(struct landlock_ruleset *const ruleset,
 	struct landlock_namespace_attr ns_attr;
 	access_mask_t mask;
 	u64 allowed_types, quiet_types;
+	const bool intersect = !!(flags & LANDLOCK_ADD_RULE_INTERSECT);
 	int ret;
 
 	/*
-	 * Namespace rules support no add-rule flags.  In particular,
-	 * LANDLOCK_ADD_RULE_QUIET is filesystem/network only.
+	 * LANDLOCK_ADD_RULE_QUIET is filesystem/network only; namespace rules
+	 * carry quiet_namespace_types in struct landlock_namespace_attr.
 	 */
-	if (flags)
+	if (flags & ~LANDLOCK_ADD_RULE_INTERSECT)
 		return -EINVAL;
 
 	/* Copies raw user space buffer. */
@@ -680,9 +681,11 @@ static int add_rule_namespace(struct landlock_ruleset *const ruleset,
 
 	/*
 	 * Informs about useless rule: neither allows nor quiets anything.  A
-	 * quiet-only rule (empty allowed set) is legal.
+	 * quiet-only rule (empty allowed set) or an intersect rule (which can
+	 * clear all bits) is legal.
 	 */
-	if (!ns_attr.allowed_namespace_types && !ns_attr.quiet_namespace_types)
+	if (!intersect && !ns_attr.allowed_namespace_types &&
+	    !ns_attr.quiet_namespace_types)
 		return -ENOMSG;
 
 	/*
@@ -697,12 +700,21 @@ static int add_rule_namespace(struct landlock_ruleset *const ruleset,
 	quiet_types = ns_attr.quiet_namespace_types & CLONE_NS_ALL;
 
 	mutex_lock(&ruleset->lock);
-	ruleset->layer.allowed.ns_types |=
-		landlock_ns_types_to_bits(allowed_types);
+	if (intersect) {
+		ruleset->layer.allowed.ns_types &=
+			landlock_ns_types_to_bits(allowed_types);
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
-	ruleset->quiet_permission.ns_types |=
-		landlock_ns_types_to_bits(quiet_types);
+		ruleset->quiet_permission.ns_types &=
+			landlock_ns_types_to_bits(quiet_types);
 #endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	} else {
+		ruleset->layer.allowed.ns_types |=
+			landlock_ns_types_to_bits(allowed_types);
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		ruleset->quiet_permission.ns_types |=
+			landlock_ns_types_to_bits(quiet_types);
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	}
 #ifdef CONFIG_TRACEPOINTS
 	ruleset->version++;
 #endif /* CONFIG_TRACEPOINTS */
@@ -719,13 +731,14 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
 	struct landlock_capability_attr cap_attr;
 	access_mask_t mask;
 	u64 allowed_caps, quiet_caps;
+	const bool intersect = !!(flags & LANDLOCK_ADD_RULE_INTERSECT);
 	int ret;
 
 	/*
-	 * Capability rules support no add-rule flags.  In particular,
-	 * LANDLOCK_ADD_RULE_QUIET is filesystem/network only.
+	 * LANDLOCK_ADD_RULE_QUIET is filesystem/network only; capability rules
+	 * carry quiet_capabilities in struct landlock_capability_attr.
 	 */
-	if (flags)
+	if (flags & ~LANDLOCK_ADD_RULE_INTERSECT)
 		return -EINVAL;
 
 	/* Copies raw user space buffer. */
@@ -756,9 +769,11 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
 
 	/*
 	 * Informs about useless rule: neither allows nor quiets anything.  A
-	 * quiet-only rule (empty allowed set) is legal.
+	 * quiet-only rule (empty allowed set) or an intersect rule (which can
+	 * clear all bits) is legal.
 	 */
-	if (!cap_attr.allowed_capabilities && !cap_attr.quiet_capabilities)
+	if (!intersect && !cap_attr.allowed_capabilities &&
+	    !cap_attr.quiet_capabilities)
 		return -ENOMSG;
 
 	/*
@@ -773,10 +788,21 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
 	quiet_caps = cap_attr.quiet_capabilities & CAP_VALID_MASK;
 
 	mutex_lock(&ruleset->lock);
-	ruleset->layer.allowed.caps |= landlock_caps_to_bits(allowed_caps);
+	if (intersect) {
+		ruleset->layer.allowed.caps &=
+			landlock_caps_to_bits(allowed_caps);
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		ruleset->quiet_permission.caps &=
+			landlock_caps_to_bits(quiet_caps);
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	} else {
+		ruleset->layer.allowed.caps |=
+			landlock_caps_to_bits(allowed_caps);
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
-	ruleset->quiet_permission.caps |= landlock_caps_to_bits(quiet_caps);
+		ruleset->quiet_permission.caps |=
+			landlock_caps_to_bits(quiet_caps);
 #endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	}
 #ifdef CONFIG_TRACEPOINTS
 	ruleset->version++;
 #endif /* CONFIG_TRACEPOINTS */
@@ -795,7 +821,10 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
  *             %LANDLOCK_RULE_PATH_BENEATH, %LANDLOCK_RULE_NET_PORT,
  *             %LANDLOCK_RULE_NAMESPACE, or %LANDLOCK_RULE_CAPABILITY.
  * @rule_attr: Pointer to a rule (matching the @rule_type).
- * @flags: Must be 0 or %LANDLOCK_ADD_RULE_QUIET.
+ * @flags: Must be 0 or a combination of:
+ *
+ *         - %LANDLOCK_ADD_RULE_QUIET
+ *         - %LANDLOCK_ADD_RULE_INTERSECT
  *
  * This system call enables to define a new rule and add it to an existing
  * ruleset.
@@ -822,10 +851,12 @@ static int add_rule_capability(struct landlock_ruleset *const ruleset,
  *   0) and no flags;
  * - %ENOMSG: &landlock_namespace_attr.permissions is 0, or both
  *   &landlock_namespace_attr.allowed_namespace_types and
- *   &landlock_namespace_attr.quiet_namespace_types are 0;
+ *   &landlock_namespace_attr.quiet_namespace_types are 0 without
+ *   %LANDLOCK_ADD_RULE_INTERSECT;
  * - %ENOMSG: &landlock_capability_attr.permissions is 0, or both
  *   &landlock_capability_attr.allowed_capabilities and
- *   &landlock_capability_attr.quiet_capabilities are 0;
+ *   &landlock_capability_attr.quiet_capabilities are 0 without
+ *   %LANDLOCK_ADD_RULE_INTERSECT;
  * - %EBADF: @ruleset_fd is not a file descriptor for the current thread, or a
  *   member of @rule_attr is not a file descriptor as expected;
  * - %EBADFD: @ruleset_fd is not a ruleset file descriptor, or a member of
@@ -848,7 +879,10 @@ SYSCALL_DEFINE4(landlock_add_rule, const int, ruleset_fd,
 	if (!is_initialized())
 		return -EOPNOTSUPP;
 
-	if (flags && flags != LANDLOCK_ADD_RULE_QUIET)
+	const u32 valid_flags = LANDLOCK_ADD_RULE_QUIET |
+				LANDLOCK_ADD_RULE_INTERSECT;
+
+	if (flags & ~valid_flags)
 		return -EINVAL;
 
 	/* Gets and checks the ruleset. */
-- 
2.56.1

