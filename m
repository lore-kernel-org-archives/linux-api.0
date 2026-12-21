Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864798;
	b=kzLIlUUYvHZ0ueNJbnjC6hj2auIiJGdYSY6+XCpBbj63EZSMNJmAAJvvYt36uNhIgfZL
	 qTizSkZvlJhQVjPzF4iK9vgPWcNZDty0Fwk1ONYLsIUdsyPBcssUVwoD40bJIbj/PzMPX
	 bQtOAEUOFemtDSh1CUNWKpkzURseiSk1e/l970AWPXYDyjqgnmTux9G+Cryq//bVtO4N+
	 0iq+tDijvofyXotui+P7d+jwHtJYKXxgdBKk0/TQ8eMUJq54ZjcZe+TzLQGeiuJtWuel7
	 QpFIKLFdtiy/6gOH6mv5zz6dYaE2cyiqCt5zeHv3QWA3BvARJ2opveVkULHawCnsT9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864798;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4F3Stcv/4047BHrPLDAInYee11qV1uLFIznSvmf9B6w=;
	b=bT8s9vfSe3F8eYqTtubnACxRsSXGAgX5Y61yyc5+XNMlXwHsMiaXdWpp3ZgsWr3brqSJ
	 gXRhCij9XqdCs7zQZYC604m1PU9AAHQbRPSvLkDQ0d+p/NzYvtfvZeK6Un2TszfjPU9oO
	 56c4J8DNpm1ZDlH9P4nBeUCnYNwwkQMxt2FVeo+BTWl+TcCbEkR8IF/kRkBrH/c4CCvOc
	 EBGbbuDdoc9yxfldSJhxVb20ZKXLP27gC/DYHkJHyzDJzdemcu1thDlqnfTBrPOOnevWv
	 7BLXcLHoJ+o3qTCT7EYN+7Gj4yk5/I3+M0kk1SPtEQFAXGumf29mmsUOy11WAg7eJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=OVOWd9PJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kzxBQcs0;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87E4606A31A
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D87E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=OVOWd9PJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kzxBQcs0
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 395931400201
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:17 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 09:53:17 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797864797;
	 x=1797951197; bh=4F3Stcv/4047BHrPLDAInYee11qV1uLFIznSvmf9B6w=; b=
	OVOWd9PJ0cX6n/po+yoCFxXQqv3fP3NCYRezMP8cy3x+R7Cr7ZeJFx55wqkSCIRg
	+zhJw6pmU8c/nceum97e+XgROy+7LboeqxxaiwmYXga+NBcmtebY9Q9+tzArQooO
	N1Yu38pzfGJ2Rs1GLDpNVHIIol3h4mj+BLNmeLaCYbhWjbzzzXkugu5VxsfwQrQO
	D/ZPnCks9tfxGIkixZIDaa0ZuCS2mHBBiQXJRLVH4gZNKqtnbO0MSfpovL3PLdOR
	bUlXRZRXOH0HgA2tu1vyuQmjSGfTiCCpsgGnv4uFZ4IhY7U5ZGWZupiaNipdTRSw
	E9qHF0uJi3K6lqm31x3agA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797864797; x=
	1797951197; bh=4F3Stcv/4047BHrPLDAInYee11qV1uLFIznSvmf9B6w=; b=k
	zxBQcs0xiaMmn+WnF8yxWeTR5JjU0eMK5C7RloCaZX0TbUeMig2L8XPGRdO3pXT6
	YxpGvxHDTeb+vrTSmHtTnKNLS5tyj/lwG0MsyEnJaDLWyja26eFNtCL0EhEMe6Om
	Hkl2b8NUssfV8M9JUNUX1RAh0z42xn0zV9o7Z6fg9qdfCfH30Ix19/VvzuTWKQet
	+BU/LH+0wzFQ6SBblmbCsYe4w+4n0codpzbu62SLsd0/mIafl50hWcIbYcyB5v9b
	mKCw5pQx7awmNAoofNyKZNuuXyRcoK0qpNXI40gsfDuKKNQRWkRCCd+vnXAE3yb5
	feFtlrvcJoxeDjGlghYew==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864797; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lbDZyCBVXRDnmQQ8XtCxx5EbZ7QhTJmRu0gMaqZxNYtwDGU
	SsQAnGTdi9176hOcjwo344aPfKjjlascjL3oBCNtRziwCOvXqiP6qv8bfpj633vb
	m7zmVPhHhkHJxSzY+Rgs2+3DexUxMImmiXEjJCEWuwnnmTQPSvvUoqO8mlIuJKRl
	WkuBUGCoKbKROzSuO5Wa1F7O44Ca26p1akt0uwjkre0oC208AtyGXZvuCq4vV81i
	6ALK8PR1Mmvsmmb4Op3D3DkEITFfbpCrkvhr++cXGnqfLGunb1FghniZUYJYaI9A
	NYmqOqKvv+ABEYdsNRM0+5xidhaTWMBXAJWyTFw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kp4tTsuGHXh9yh2IfCm0e8Zm8cgdjWunrtdbIOE7UQ0=:V52uerIQqnh7ECSuqXhuZd5tx0kjdzfdo5cUi6i06hw=;
X-ME-Sender: <xms:XD0pa1WKn3FAzQcJfpdStlbVnUOd7Yq8TWiuC54VwUZujldXHdL4dQ>
    <xme:XD0pa--P-MQrxZqGvCSVjs8AVrNoH2X-2yn6ehj4yBJJhXFmqbejXYxHvVC1dJ4Qg
    mREahGCMuUFAHOxuKYtjHDk1RU3aFM7i2kt5LXUDB-DaOfuIVPWaQ>
X-ME-Received: <xmr:XD0pa55AefHsYD2DR3LH8UAwPTtT3f48qfALsStS_Z92AgUwKqt12lIau-bSgOGNA3rNrOifKN01xBOwkA5SnSxO>
X-ME-Proxy-Cause: dmFkZTFsD1GGQrVDOHxPxxIPHmw1MSP/JFgu7zlBWlacAvdDtyIDHC87s/Z9WMj8fSqSp5
    5unUo/Wq7hJFbTGAvzRLQ87/17w/ucF9hq8ad/jTxzyd2Z4N4q6MuAc9aPEstzHP/nBlQQ
    Zik8hOB5lyaFAjpyBxfGrS16LUg3tnt/gjeVAZaRKbafoDMniaDHdD9Di6CMmVgJ2sxnok
    k6NcVDuFm1Cb9pmyo8Wswd7Am1V5lU4zwL9O8GelCR5w4seDHmByjMLpRHbBpa3Ewz0gZ1
    /HGTZS289BWehOBaNK57zhWqZ8rC1qk/NSckyuN0SQhdXG27eti/SR7ZJYWxpSN9iO0ooK
    PEPC42lNtDb1WpCmOsaqXv9skLsqiAdp9bITK/88r7E+0KmsachhZagr15V0H2Kd2BR8di
    admd4RWcO6G2bkTaEJETutdz/wA/5UYUx7Lk+9HlOsAUQeKmycJ7fYlm6FyTld2VDpf9vt
    xbbWsJ2aaZoTlRweEKV2Nj1eckds2jcv18+JgWICwGYeOO5T5qP9mdq0mAgUPPzviar0iU
    79CRNQJzRrKw7GtIblqDTffUIQRMRtka4WEIRkaSR6T1kz8Pj9MG+qef1pQUV2sZ7yMT1z
    Jlq1AprgL5OGRNuSfbaDxQDkHSbXtj6XM6Uev3shjv2HiP0hjSw34VSpWd8w
X-ME-Proxy: <xmx:XD0pa331jpJacjQyLILaRvTUKpO2mQkBvrnK7H6aOGKjF55uGYXz0A>
    <xmx:XT0pawzaVWuhFbwnRSaBl3GEsGZI6cgtUB1iwmNXW0nouM8K2BXSRA>
    <xmx:XT0pawlpBu5XJjLy5TcFGu4wlCofLJgs9yDQGTTBiw0ZmZySX0FkQw>
    <xmx:XT0paz9xWncD5FlE92Zlnc2bCw3bfV24x4Wp_AeqplbjZ6H0xwqR5g>
    <xmx:XT0pa9LEeRuYd7vhzJdqys09Z97g66qFxQfWjPl27G2BcaqPGtKjnQNf>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:14 -0500 (EST)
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
Subject: [RFC PATCH v1 08/19] landlock: Check supervisor ruleset for non-refer FS accesses
Date: Mon, 21 Dec 2026 14:51:42 +0000
Message-ID: <20261221145202.843816-9-m@maowtm.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit implements access checks based on the committed supervisor
ruleset (in addition to the regular supervisee ruleset). At every step of
the pathwalk, if the current domain has supervised layers, we will also
unmask the current request from all the supervisor rulesets.

We introduce a struct supervisor_committed_cache. This is a 128 bytes
stack-allocated structure to store a point-in-time snapshot of the
committed supervisor ruleset pointers for all the supervised layers. This
can be used across a sleepable pathwalk, even if a supervisor commits in
the middle, and ensures that the entire pathwalk only sees one single
committed state for any supervisor (but atomicity is not guaranteed across
multiple supervisors that are committing in parallel).

In order to not increase the stack usage for domains without a supervisor,
we create a wrapper for is_access_to_paths_allowed() (check_paths) which
dynamically dispatches, based on whether the current domain has supervised
layer(s), to either the regular is_access_to_paths_allowed(), or to
check_paths_supervised() which allocates the supervisor_committed_cache on
its stack frame, fills the cache, calls is_access_to_paths_allowed()
sending in the pointer for the cache, release the cache, and return the
result. In addition to the reduced stack usage for non-supervised case,
this is also a nicer way to encapsulate the acquire/release of the cache
The wrapper can also later be extended to send supervisor notifications
(not in this series) without further complicating
is_access_to_paths_allowed().

Because we can't hold RCU across a sleepable pathwalk,
supervisor_committed_cache does actually need to own a refcount'd reference
to the committed rules, which will be released when the cache is released.
While there is the possibility of using SRCU to avoid taking a refcount, it
requires additional setup and is likely not worth the complication
(especially since the pathwalk itself already takes refcounts).

This commit does not implement supervisor ruleset checking for the refer
case yet, this will be handled in following commits.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/fs.c         |  77 +++++--
 security/landlock/supervisor.c | 385 +++++++++++++++++++++++++++++++++
 security/landlock/supervisor.h |  64 ++++++
 3 files changed, 511 insertions(+), 15 deletions(-)

diff --git a/security/landlock/fs.c b/security/landlock/fs.c
index 3653ecf7ccaf..b476067f7ebc 100644
--- a/security/landlock/fs.c
+++ b/security/landlock/fs.c
@@ -52,6 +52,7 @@
 #include "object.h"
 #include "ruleset.h"
 #include "setup.h"
+#include "supervisor.h"
 
 #include <trace/events/landlock.h>
 
@@ -404,19 +405,20 @@ static bool get_inode_id(const struct dentry *const dentry,
 	/*
 	 * rcu_access_pointer() is sufficient: the pointer is used only as a
 	 * numeric comparison key for rule lookup, not dereferenced.  The object
-	 * cannot be freed while the domain exists because the domain's rule
-	 * tree holds its own reference to it.
+	 * cannot be freed if it matches a rule: the domain or captured
+	 * supervisor snapshot holds a reference to it.
 	 */
 	id->key.object = rcu_access_pointer(
 		landlock_inode(d_backing_inode(dentry))->object);
 	return !!id->key.object;
 }
 
-static bool unmask_layers_fs(const struct landlock_domain *const domain,
-			     const struct landlock_id id,
-			     const access_mask_t access_request,
-			     struct layer_masks *masks,
-			     const struct dentry *const dentry)
+static bool
+unmask_layers_fs(const struct landlock_domain *const domain,
+		 const struct landlock_id id,
+		 const access_mask_t access_request, struct layer_masks *masks,
+		 const struct dentry *const dentry,
+		 const struct supervisor_committed_cache *const cache)
 {
 	const struct landlock_rule *rule = NULL;
 	bool ret;
@@ -425,6 +427,11 @@ static bool unmask_layers_fs(const struct landlock_domain *const domain,
 	if (rule)
 		trace_landlock_check_rule_inode(domain, rule, access_request,
 						dentry);
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	if (!ret && cache)
+		ret = landlock_unmask_supervisor_layers(domain, id, masks,
+							cache);
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 	return ret;
 }
 
@@ -808,6 +815,13 @@ struct path_access_check_data {
 	 * otherwise.
 	 */
 	struct dentry *dentry_child2;
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	/**
+	 * @supervisor_cache: Snapshots owned by the supervised wrapper.
+	 * NULL for checks without supervisor grants.
+	 */
+	const struct supervisor_committed_cache *supervisor_cache;
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	/**
 	 * @log_request_parent1: Audit request to fill if the related access is
@@ -848,6 +862,11 @@ is_access_to_paths_allowed(const struct path_access_check_data *const data)
 	struct layer_masks _layer_masks_child1, _layer_masks_child2;
 	struct layer_masks *layer_masks_child1 = NULL,
 			   *layer_masks_child2 = NULL;
+	const struct supervisor_committed_cache *cache = NULL;
+
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	cache = data->supervisor_cache;
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 
 	if (!data->access_request_parent1 && !data->access_request_parent2)
 		return true;
@@ -908,7 +927,7 @@ is_access_to_paths_allowed(const struct path_access_check_data *const data)
 		if (handled && get_inode_id(data->dentry_child1, &id))
 			unmask_layers_fs(data->domain, id, handled,
 					 &_layer_masks_child1,
-					 data->dentry_child1);
+					 data->dentry_child1, cache);
 		layer_masks_child1 = &_layer_masks_child1;
 		child1_is_directory = d_is_dir(data->dentry_child1);
 	}
@@ -925,7 +944,7 @@ is_access_to_paths_allowed(const struct path_access_check_data *const data)
 		if (handled && get_inode_id(data->dentry_child2, &id))
 			unmask_layers_fs(data->domain, id, handled,
 					 &_layer_masks_child2,
-					 data->dentry_child2);
+					 data->dentry_child2, cache);
 		layer_masks_child2 = &_layer_masks_child2;
 		child2_is_directory = d_is_dir(data->dentry_child2);
 	}
@@ -984,13 +1003,13 @@ is_access_to_paths_allowed(const struct path_access_check_data *const data)
 				unmask_layers_fs(data->domain, id,
 						 access_masked_parent1,
 						 data->layer_masks_parent1,
-						 walker_path.dentry);
+						 walker_path.dentry, cache);
 			allowed_parent2 =
 				allowed_parent2 ||
 				unmask_layers_fs(data->domain, id,
 						 access_masked_parent2,
 						 data->layer_masks_parent2,
-						 walker_path.dentry);
+						 walker_path.dentry, cache);
 		}
 
 		/* Stops when a rule from each layer grants access. */
@@ -1063,6 +1082,33 @@ is_access_to_paths_allowed(const struct path_access_check_data *const data)
 	return allowed_parent1 && allowed_parent2;
 }
 
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+/* Keep the snapshot array off the unsupervised call path's stack. */
+static noinline bool
+check_paths_supervised(struct path_access_check_data *const data)
+{
+	struct supervisor_committed_cache cache;
+	bool allowed;
+
+	landlock_capture_supervisor_committed_cache(data->domain, &cache);
+	data->supervisor_cache = &cache;
+	allowed = is_access_to_paths_allowed(data);
+	data->supervisor_cache = NULL;
+	landlock_release_supervisor_committed_cache(&cache);
+	return allowed;
+}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
+static bool check_paths(struct path_access_check_data *const data)
+{
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	if (data->domain->hierarchy->has_supervisor)
+		return check_paths_supervised(data);
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
+
+	return is_access_to_paths_allowed(data);
+}
+
 static int current_check_access_path(const struct path *const path,
 				     access_mask_t access_request)
 {
@@ -1091,7 +1137,7 @@ static int current_check_access_path(const struct path *const path,
 		.log_request_parent1 = &request,
 #endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 	};
-	if (is_access_to_paths_allowed(&data))
+	if (check_paths(&data))
 		return 0;
 
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
@@ -1196,7 +1242,7 @@ static bool collect_domain_accesses(const struct landlock_domain *const domain,
 		/* Gets all layers allowing all domain accesses. */
 		if (get_inode_id(dir, &id) &&
 		    unmask_layers_fs(domain, id, access_masked_dom,
-				     layer_masks_dom, dir)) {
+				     layer_masks_dom, dir, NULL)) {
 			/*
 			 * Stops when all handled accesses are allowed by at
 			 * least one rule in each layer.
@@ -1279,6 +1325,7 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 				    const bool removable, const bool exchange,
 				    const bool whiteout)
 {
+	/* TODO: Share one supervisor snapshot across all refer pathwalks. */
 	const struct landlock_cred_security *const subject =
 		landlock_get_applicable_subject(current_cred(), any_fs, NULL);
 	bool allow_parent1, allow_parent2;
@@ -1874,7 +1921,7 @@ static int hook_unix_find(const struct path *const path, struct sock *other,
 		.log_request_parent1 = &request,
 #endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 	};
-	if (is_access_to_paths_allowed(&data))
+	if (check_paths(&data))
 		return 0;
 
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
@@ -1975,7 +2022,7 @@ static int hook_file_open(struct file *const file)
 		.log_request_parent1 = &request,
 #endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 	};
-	if (is_access_to_paths_allowed(&data)) {
+	if (check_paths(&data)) {
 		allowed_access = full_access_request;
 	} else {
 		/*
diff --git a/security/landlock/supervisor.c b/security/landlock/supervisor.c
index c1d2c84e88ea..3d4e4bbbe744 100644
--- a/security/landlock/supervisor.c
+++ b/security/landlock/supervisor.c
@@ -5,10 +5,15 @@
  * Copyright © 2026 Tingmao Wang <m@maowtm.org>
  */
 
+#include <linux/err.h>
+#include <linux/errno.h>
 #include <linux/mutex.h>
+#include <linux/rcupdate.h>
 #include <linux/refcount.h>
 #include <linux/slab.h>
 
+#include "domain.h"
+#include "ruleset.h"
 #include "supervisor.h"
 
 /**
@@ -99,3 +104,383 @@ int landlock_commit_supervisor(struct landlock_ruleset *ruleset)
 
 	return 0;
 }
+
+/**
+ * landlock_capture_supervisor_committed_cache - Pre-capture committed
+ *         supervisor rulesets
+ *
+ * Captures a snapshot of all the committed rules for each supervised layer
+ * in a domain.  Caller does not need to hold RCU.
+ *
+ * This function captures the committed rulesets from the innermost layer
+ * to the outermost layer sequentially and non-atomically.  This means that
+ * if multiple supervised layers commit rules concurrently, the captured
+ * snapshot is not guaranteed to be an atomic view of all layers.
+ *
+ * @domain: The domain
+ * @cache: Output structure to store captured ruleset pointers (stack-allocated)
+ */
+void landlock_capture_supervisor_committed_cache(
+	const struct landlock_domain *const domain,
+	struct supervisor_committed_cache *cache)
+{
+	const struct landlock_hierarchy *hierarchy = domain->hierarchy;
+	int layer;
+
+	memset(cache, 0, sizeof(*cache));
+
+	scoped_guard(rcu) {
+		for (layer = domain->num_layers - 1; layer >= 0;
+		     layer--, hierarchy = hierarchy->parent) {
+			struct landlock_supervisor *supervisor;
+			struct landlock_committed_supervisor_rules *committed;
+
+			if (WARN_ON_ONCE(!hierarchy))
+				break;
+			supervisor = hierarchy->supervisor;
+			if (!supervisor)
+				continue;
+
+			committed = landlock_get_supervisor_committed_rules_rcu(
+				supervisor);
+			if (committed)
+				refcount_inc(&committed->usage);
+			cache->rules[layer] = committed;
+		}
+	}
+}
+
+/**
+ * landlock_release_supervisor_committed_cache - Release captured committed
+ *         supervisor rulesets
+ *
+ * @cache: The cache to release.
+ *
+ * Decrements the reference count on all captured rulesets.  Must be called
+ * after landlock_capture_supervisor_committed_cache() when the cache is no
+ * longer needed.  This function might sleep due to freeing of landlock
+ * rules.
+ */
+void landlock_release_supervisor_committed_cache(
+	struct supervisor_committed_cache *cache)
+{
+	size_t i;
+
+	might_sleep();
+	for (i = 0; i < LANDLOCK_MAX_NUM_LAYERS; i++) {
+		put_committed_supervisor_rules(cache->rules[i]);
+		cache->rules[i] = NULL;
+	}
+}
+
+/**
+ * landlock_unmask_supervisor_layers - Remove the access right bits in
+ *                                     @masks which are granted by
+ *                                     supervisor rulesets of the
+ *                                     corresponding layers in a domain.
+ *
+ * This is like landlock_unmask_layers(), except it operates on the
+ * supervisor rulesets of each layer (if present).  Caller does not need to
+ * hold RCU.
+ *
+ * @domain: The Landlock domain to check against.
+ * @id: Identifier for the rule target (e.g. inode, port).
+ * @masks: A matrix of unfulfilled access rights for each layer.
+ * @cache: A pre-captured snapshot of all committed_rules pointers for
+ *         atomicity of any single supervised layer across multiple checks
+ *         (e.g. across a path walk).  This can be NULL if only one check
+ *         is performed (e.g. for net ports), in which case the function
+ *         will fetch committed rules of each supervised layer from
+ *         @domain, from the innermost layer to the outermost layer.
+ *
+ * Returns: true if all unfulfilled accesses are satisfied by supervisor
+ *          rulesets, false otherwise.
+ */
+bool landlock_unmask_supervisor_layers(
+	const struct landlock_domain *const domain, const struct landlock_id id,
+	struct layer_masks *const masks,
+	const struct supervisor_committed_cache *cache)
+{
+	int layer;
+	struct landlock_hierarchy *hierarchy;
+
+	if (!masks)
+		return true;
+
+	if (!cache)
+		hierarchy = domain->hierarchy;
+
+	/*
+	 * Technically we only need this if cache == NULL, but RCU is cheap
+	 * enough to get to worth not complicating this code.
+	 */
+	guard(rcu)();
+
+	for (layer = domain->num_layers - 1; layer >= 0; layer--) {
+		struct landlock_committed_supervisor_rules *committed;
+
+		if (WARN_ON_ONCE(!cache && !hierarchy))
+			return false;
+
+		/*
+		 * If this layer already has all checked access allowed, there is
+		 * no point in looking up the rule in the supervisor ruleset and
+		 * unmasking it anymore.
+		 */
+		if (!masks->layers[layer].access) {
+			if (!cache)
+				hierarchy = hierarchy->parent;
+			continue;
+		}
+
+		if (cache) {
+			committed = cache->rules[layer];
+		} else {
+			committed = landlock_get_supervisor_committed_rules_rcu(
+				hierarchy->supervisor);
+			hierarchy = hierarchy->parent;
+		}
+		const struct landlock_rule *rule;
+
+		/*
+		 * Even though an unfulfilled layer that is not supervised means
+		 * that the request necessarily won't be fulfilled after this
+		 * function returns, we can't return early here even if that is the
+		 * case, and must still unmask the supervisor rules of other
+		 * layers.  The next pathwalk step may mean that the currently
+		 * unfulfilled unsupervised layers could see rules which allows the
+		 * request.
+		 */
+		if (!committed)
+			continue;
+
+		rule = landlock_find_rule(&committed->rules, id);
+		if (!rule)
+			continue;
+		if (WARN_ON_ONCE(rule->num_layers != 1 ||
+				 rule->layers[0].level != 0))
+			return false;
+
+		masks->layers[layer].access &= ~rule->layers[0].access;
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		if (rule->layers[0].flags.quiet)
+			masks->layers[layer].quiet = true;
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	}
+
+	for (layer = 0; layer < ARRAY_SIZE(masks->layers); layer++) {
+		if (masks->layers[layer].access)
+			return false;
+	}
+
+	return true;
+}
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
+static void release_test_cache(void *cache)
+{
+	landlock_release_supervisor_committed_cache(cache);
+}
+
+static int add_test_rule(struct landlock_ruleset *ruleset,
+			 const struct landlock_id id, access_mask_t access)
+{
+	guard(mutex)(&ruleset->lock);
+	return landlock_insert_rule(ruleset, id, access, 0);
+}
+
+static void test_committed_rule_snapshot(struct kunit *test)
+{
+	struct landlock_domain *domain;
+	struct landlock_hierarchy hierarchy = {
+		.has_supervisor = true,
+	};
+	struct landlock_ruleset *ruleset;
+	struct landlock_supervisor *supervisor;
+	struct landlock_object *object;
+	struct supervisor_committed_cache *cache;
+	struct landlock_committed_supervisor_rules *old;
+	struct layer_masks masks = {};
+
+	domain =
+		kunit_kzalloc(test, struct_size(domain, layers, 1), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, domain);
+	domain->num_layers = 1;
+	domain->hierarchy = &hierarchy;
+
+	cache = kunit_kzalloc(test, sizeof(*cache), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, cache);
+
+	object = landlock_create_object(&test_underops, test);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, object);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, put_test_object,
+						  object));
+
+	ruleset = landlock_create_ruleset(LANDLOCK_ACCESS_FS_READ_FILE |
+						  LANDLOCK_ACCESS_FS_WRITE_FILE,
+					  0, 0, 0);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ruleset);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, put_test_ruleset,
+						  ruleset));
+
+	supervisor = landlock_create_supervisor();
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, supervisor);
+	ruleset->supervisor = supervisor;
+	hierarchy.supervisor = supervisor;
+
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, release_test_cache,
+						  cache));
+
+	const struct landlock_id id = {
+		.type = LANDLOCK_KEY_INODE,
+		.key.object = object,
+	};
+
+	landlock_capture_supervisor_committed_cache(domain, cache);
+	KUNIT_ASSERT_EQ(test, 0,
+			add_test_rule(ruleset, id,
+				      LANDLOCK_ACCESS_FS_READ_FILE));
+	KUNIT_ASSERT_EQ(test, 0, landlock_commit_supervisor(ruleset));
+	masks.layers[0].access = LANDLOCK_ACCESS_FS_READ_FILE;
+	/*
+	 * Snapshot was captured before anything was committed, so should not
+	 * see the READ_FILE grant.
+	 */
+	KUNIT_EXPECT_FALSE(test, landlock_unmask_supervisor_layers(
+					 domain, id, &masks, cache));
+	KUNIT_EXPECT_EQ(test, LANDLOCK_ACCESS_FS_READ_FILE,
+			(access_mask_t)masks.layers[0].access);
+	landlock_release_supervisor_committed_cache(cache);
+
+	landlock_capture_supervisor_committed_cache(domain, cache);
+	KUNIT_EXPECT_TRUE(test, landlock_unmask_supervisor_layers(
+					domain, id, &masks, cache));
+	KUNIT_EXPECT_EQ(test, 0, (access_mask_t)masks.layers[0].access);
+
+	old = cache->rules[0];
+	KUNIT_ASSERT_NOT_NULL(test, old);
+	/* One ref from the struct supervisor, one from the snapshot */
+	KUNIT_EXPECT_EQ(test, 2, refcount_read(&old->usage));
+
+	KUNIT_ASSERT_EQ(test, 0,
+			add_test_rule(ruleset, id,
+				      LANDLOCK_ACCESS_FS_WRITE_FILE));
+	KUNIT_ASSERT_EQ(test, 0, landlock_commit_supervisor(ruleset));
+	KUNIT_EXPECT_EQ(test, 1, refcount_read(&old->usage));
+
+	masks.layers[0].access = LANDLOCK_ACCESS_FS_READ_FILE |
+				 LANDLOCK_ACCESS_FS_WRITE_FILE;
+	KUNIT_EXPECT_FALSE(test, landlock_unmask_supervisor_layers(
+					 domain, id, &masks, cache));
+	KUNIT_EXPECT_EQ(test, LANDLOCK_ACCESS_FS_WRITE_FILE,
+			(access_mask_t)masks.layers[0].access);
+
+	/*
+	 * Releasing the snapshot must drop the ref of objects held by the
+	 * copied rules.
+	 */
+	KUNIT_EXPECT_EQ(test, 4, refcount_read(&object->usage));
+	landlock_release_supervisor_committed_cache(cache);
+	KUNIT_EXPECT_EQ(test, 3, refcount_read(&object->usage));
+
+	/* A new snapshot should sees the newly committed rule. */
+	landlock_capture_supervisor_committed_cache(domain, cache);
+	masks.layers[0].access = LANDLOCK_ACCESS_FS_READ_FILE |
+				 LANDLOCK_ACCESS_FS_WRITE_FILE;
+	KUNIT_EXPECT_TRUE(test, landlock_unmask_supervisor_layers(
+					domain, id, &masks, cache));
+}
+
+#if IS_ENABLED(CONFIG_INET)
+static void test_unmask_supervisor_without_cache(struct kunit *test)
+{
+	struct landlock_domain *domain;
+	struct landlock_hierarchy hierarchy = {
+		.has_supervisor = true,
+	};
+	struct landlock_ruleset *ruleset;
+	struct landlock_supervisor *supervisor;
+	const struct landlock_id port_id = {
+		.type = LANDLOCK_KEY_NET_PORT,
+		.key.data = 1234,
+	};
+	struct layer_masks masks = {};
+
+	domain =
+		kunit_kzalloc(test, struct_size(domain, layers, 1), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, domain);
+	domain->num_layers = 1;
+	domain->hierarchy = &hierarchy;
+
+	ruleset =
+		landlock_create_ruleset(0, LANDLOCK_ACCESS_NET_BIND_TCP, 0, 0);
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, ruleset);
+	KUNIT_ASSERT_EQ(test, 0,
+			kunit_add_action_or_reset(test, put_test_ruleset,
+						  ruleset));
+
+	supervisor = landlock_create_supervisor();
+	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, supervisor);
+	ruleset->supervisor = supervisor;
+	hierarchy.supervisor = supervisor;
+
+	/* Before committing, adding a rule does not unmask it. */
+	KUNIT_ASSERT_EQ(test, 0,
+			add_test_rule(ruleset, port_id,
+				      LANDLOCK_ACCESS_NET_BIND_TCP));
+	masks.layers[0].access = LANDLOCK_ACCESS_NET_BIND_TCP;
+	KUNIT_EXPECT_FALSE(test, landlock_unmask_supervisor_layers(
+					 domain, port_id, &masks, NULL));
+	KUNIT_EXPECT_EQ(test, LANDLOCK_ACCESS_NET_BIND_TCP,
+			(access_mask_t)masks.layers[0].access);
+
+	/* After committing, the port is unmasked. */
+	KUNIT_ASSERT_EQ(test, 0, landlock_commit_supervisor(ruleset));
+	KUNIT_EXPECT_TRUE(test, landlock_unmask_supervisor_layers(
+					domain, port_id, &masks, NULL));
+	KUNIT_EXPECT_EQ(test, 0, (access_mask_t)masks.layers[0].access);
+}
+#endif /* IS_ENABLED(CONFIG_INET) */
+
+static struct kunit_case supervisor_test_cases[] = {
+	KUNIT_CASE(test_committed_rule_snapshot),
+#if IS_ENABLED(CONFIG_INET)
+	KUNIT_CASE(test_unmask_supervisor_without_cache),
+#endif /* IS_ENABLED(CONFIG_INET) */
+	{}
+};
+
+static struct kunit_suite supervisor_test_suite = {
+	.name = "landlock_supervisor",
+	.test_cases = supervisor_test_cases,
+};
+
+kunit_test_suite(supervisor_test_suite);
+
+#endif /* CONFIG_SECURITY_LANDLOCK_KUNIT_TEST */
diff --git a/security/landlock/supervisor.h b/security/landlock/supervisor.h
index 5285417c9b47..9e8058dc9680 100644
--- a/security/landlock/supervisor.h
+++ b/security/landlock/supervisor.h
@@ -10,11 +10,16 @@
 
 #ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
 
+#include <linux/bug.h>
+#include <linux/mutex.h>
+#include <linux/rcupdate.h>
 #include <linux/refcount.h>
 #include <linux/slab.h>
 
 #include "ruleset.h"
 
+struct landlock_domain;
+
 /**
  * struct landlock_committed_supervisor_rules - dynamic set of rules,
  *            allowed and quieted permissions committed to a supervisor.
@@ -113,6 +118,65 @@ void landlock_put_supervisor(struct landlock_supervisor *supervisor);
 
 int landlock_commit_supervisor(struct landlock_ruleset *ruleset);
 
+/**
+ * landlock_get_supervisor_committed_rules_rcu - Get committed rules
+ *            from a landlock_supervisor struct assuming caller holds a RCU
+ *            read lock.
+ *
+ * @supervisor: The supervisor to get the committed ruleset from, can be
+ *              NULL.
+ *
+ * Returns: The committed ruleset, or NULL if no rules has been committed
+ *          yet or @supervisor is NULL.
+ */
+static inline struct landlock_committed_supervisor_rules *
+landlock_get_supervisor_committed_rules_rcu(
+	struct landlock_supervisor *supervisor)
+{
+	if (!supervisor)
+		return NULL;
+
+	RCU_LOCKDEP_WARN(
+		!rcu_read_lock_held(),
+		"landlock_get_supervisor_committed_rules_rcu() requires RCU");
+	return rcu_dereference(supervisor->committed_rules);
+}
+
+/**
+ * struct supervisor_committed_cache - Snapshot of committed rules for each
+ *                                     layer.
+ *
+ * This structure holds references to committed rules for each supervised
+ * layer, and can be used across a sleeping pathwalk, even if a supervisor
+ * commits in the middle.
+ */
+struct supervisor_committed_cache {
+	/**
+	 * @rules: Snapshot for each domain layer, or NULL when there is none.
+	 */
+	struct landlock_committed_supervisor_rules
+		*rules[LANDLOCK_MAX_NUM_LAYERS];
+};
+
+void landlock_capture_supervisor_committed_cache(
+	const struct landlock_domain *const domain,
+	struct supervisor_committed_cache *cache);
+
+void landlock_release_supervisor_committed_cache(
+	struct supervisor_committed_cache *cache);
+
+bool landlock_unmask_supervisor_layers(
+	const struct landlock_domain *const domain, const struct landlock_id id,
+	struct layer_masks *const masks,
+	const struct supervisor_committed_cache *cache);
+
+#else
+/*
+ * Make this an opaque struct so that even if
+ * !CONFIG_SECURITY_LANDLOCK_SUPERVISE, a pointer variable of this type can
+ * be declared
+ */
+struct supervisor_committed_cache;
 #endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 
 #endif /* _SECURITY_LANDLOCK_SUPERVISOR_H */
-- 
2.56.1

