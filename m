Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864793;
	b=Rnmemy2lrID6Uc+ye/pFYlyW88ZTCdQ22ErMn4q8Yp6Ya1xrvggsT4qtUVMPgKh1i4hv
	 h4HpLQR9t/OIR4Ko3bSKnQPxCEnAtXT+idXwRtPftcsZCJLm7syjSus4GN5tVwk/frqxy
	 57jz1HqNWcRy7lwoZR5kvwFK8NgmYJQKzpQ09SW13UcF7OTnLOznoiryHHo8H3MJGVvap
	 IYJltI5zuRC+fVWrt1D+cvj2xrJnGLXYfRe7eRzJrRhaEtrgrQ+p9lFL/Bd6Ky5S7s7t7
	 bD5xh1RMyYTtrl8rDAhEC4CDk6qZwdcNrtjHntMjM1/9TX0SG+PZLa4dDrQ26sI7CEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864793;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=E+u1Vv/uy8WMml7kPOVuaisDL4IjAfk+XafJLtV26S0=;
	b=PsEcZaOcuRLAzjGfPkrWvfFFOpJEG/OJ2YLW9SCnK+CGCPxbxaw76EE2dBiaZfT5w1Zu
	 JCAPtuKGBOPWtmY3HPDv3DbrHFwJJN4pyvPOz1L5inh33e3F8k/miiugNSRQkrDyGP+SL
	 3lxgDFjjJgiRkg6kv2Dq7RQZTEu3nQWyL/ynEgEbpcEpm+Tul3O7qYI2otl6DzcZkE0z+
	 I7f+o9K9ApJLWfJA+4FsCvlYGU1OhnFDj27oIPnzdbhx8MQZyCjsNFGfJ0d2wW5QmjwhX
	 RwL7Bj4ymufVzV2T5gVWll7YtfTF5X8X4dXjueliVFhd0XO741w2u2L3vFD4lp1JJoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=qdugovHd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vaoY4WsX;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E9D606A336
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89E9D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=qdugovHd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vaoY4WsX
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 01066EC01C7
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:12 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 09:53:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864791; x=
	1797951191; bh=E+u1Vv/uy8WMml7kPOVuaisDL4IjAfk+XafJLtV26S0=; b=q
	dugovHdM1tRa2kHOy1VwFhVypjk4v+UIs7aq3DMd/ltWedmRK6kf0WRAD55lXWRB
	U8WxNKW4YGiKaXHJCJFf93ojf1NIHk8aWKqZFzNPB818QwgY9GQnGM8sPaZSWzRP
	9EMz9/O3BBNBRa6V4FlUK75ODoTUyc9Ra3a/GjH+GvSQM9fsg5/2/93TETih7Eq+
	1hoYKQiWNkh5MeCv1e4zbXsOSDQftiRvueYWAOsdSfukaTd9vuyQRcSksmtk0quJ
	V7ffzzlZjzIuWx5q49juFbMrMf/cD81+R32E/RxcXDMuDfAukDZa0be91jdCA/jr
	FBpQlVNeVIGlusabn0YWQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864791; x=1797951191; bh=E
	+u1Vv/uy8WMml7kPOVuaisDL4IjAfk+XafJLtV26S0=; b=vaoY4WsXWeLwXr/j+
	oLO5tlm2ZaYgdXj3e3NkvHsBhc0wPAzEV00buwnMeVBpcSHaFTgGBZrYslhTIoed
	kt8S0n0zKTFqxa/qGIFcHHFi/j8+OZ6nZnZ2iF6jLX9RVgH7WdyHjraLbzgJZFrf
	PZkNFon7WJ9p8xsj6pa5JK8lOSM3Z8v2HV3E+IuH5amiL05D1zKvquvsFGDj+wmE
	BFPmVqm9JDJ2zT4K2cNhpEMTO+EixevliFyldAqDeFycwSjdSShGud+GMp79MKIN
	7tq7ewN3WrNTW23nvJ1UCtmOnlVFnIhrSGNUqKkSjh+a9jw52bqC9vO1p8HZzXLf
	wmn7Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864791; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:MB24jSBy8+cFKGXp8dlZbUVr9h6LgpR8QLuOG0e2k7CXimi
	+YZDL4mLfZGCItXuQOEulCKU/WYUksIDZ7tfFNcGU0BH7MVaCTQ0Sn66rno0JZ3j
	Aq+zyqzWDNh7Io7aWMnt8dOScTOKCgsRaEoNWoRC9KKKvVfsrxSOaR2lF/fTjhMB
	po00RpbM7q0GfeGVQrUktRX7Q4GcdumrFaOZXTb6HvjHJLm5sZB3/kEkufUyOKlU
	oellrMcRzDzD48lblgwNrXMz2pd98C8UwUNVp6kjq38Xj5I1K8PJ4xA2ky1TFOlr
	r6mq2pfg7bVGIIUKNq7o6oFN0vS0Js2JaywEUOA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:th/Ty+g3ZGK8K3rmvJoqxZc3lquZpB/ExLckLWLPjeY=:qSUScM3p5EkeUeOn0PCTo3mTTgfTGh/BbVB9hHW4p70=;
X-ME-Sender: <xms:Vz0pa1mUdllHJIS6P40qhTDH7LkMttstHxB-4U2vlP4H4Kb1WBvsqg>
    <xme:Vz0pa8Bd0GCpZJPGPNhlKP_w2T3xK2MHV3xyQPkOOGxnzhTIUGXtoNfxmkl5hEwxh
    hqLFEpjlD-F5r2etz4D--db4Cq93VlbR2IDNvma1u-FMd6l_L7Dg_8>
X-ME-Received: <xmr:Vz0pa_foKpaiDaL2RFSYBk_W13xdyTi3uz1CgzwDA986i5TPoACPpyMO0k_6bpN6t-He_lTpebYeQPzGe4O2oH2X>
X-ME-Proxy-Cause: dmFkZTEnuHCbYqDx7r41j3MFwthc1x2vnEbK9aQRAU4SQXwDnFDTNYy23kWOCn1tj7zuZk
    Hx3YSvhGo9d0nY38R8nkPoC51zeZImc7WD3hA15qDYYzhkGT6BBtPbsxaz7BJf1EXRkEKI
    qv55VPFiDC6nZmmO0YEe68yQMdP7zC7hbu+3z+JVzWn1QFQpxaq3SnoI6nYEB+x2uB4VjC
    YExmvcsR68aUGpE4fuAIqa5BUeGGL6sVqDR8YwRR4eeu0SJSU1FNw/bI5VgQw7ke6SXKz1
    8XoxRHfgvHh9OPI58aFj7h3nbvFRf7AaCLQKiz3nqj7s9ksR0WPcnGi853zwrDNAo+GzWE
    RUXNcSKK69CJ4dyjz7DZt6xinq2WBrogScJgQkwTy8+9voEH+lho5fDWxCwvFBl5vBQv8a
    A22cLgRcqP7BmkL2zIZzY6OqvoXoRNgbm7TZtee/ZVBqqOsuKExNgka/wi0Qo64jd1R7bz
    fJe6xTc6yxtYFpoWYQFQTognvtmlO3mCBPrF0mJ//HfIyp/iUiXr5XLDpDnBAUhkaO++ox
    tKTACKG0qviC/KkKnF2sqW/88Pq3MIAfycnTxElUqGlYO4eAFEpYUdwgxENc0iXqdxsRUL
    9V+y/TWGvn3MPOiHGYtFvIZdT/bWYCLhuIWe4V1Ap+RgKy7KgnLp2XBGpMgw
X-ME-Proxy: <xmx:Vz0pa_4g9FGD9hGFYyphyv-yvQLsXX6ne4D-AZDsbgt5oCRiwlUerg>
    <xmx:Vz0paxMKQJZCrSngEvytk-YDTdy_vSG1c00wbZqF2PqGCmFN2FkqDA>
    <xmx:Vz0pa4H-yv9LFw8kL8rs0oevoD3tgStZf2gkdxZVxitvwcbvrc7SyA>
    <xmx:Vz0pa9QBRxAKByP9nWifssJKmVIAWu1MswMl-edrGYkZlyDGMUSBGg>
    <xmx:Vz0pa1Xulf9AZU658EJ34hYyqFEU9cXnCBZapv6T0WMWyhYN-TX0_Wvu>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:09 -0500 (EST)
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
Subject: [RFC PATCH v1 06/19] landlock: move arguments for is_access_to_paths_allowed() into a struct
Date: Mon, 21 Dec 2026 14:51:40 +0000
Message-ID: <20261221145202.843816-7-m@maowtm.org>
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

Move the arguments of is_access_to_paths_allowed() into struct
path_access_check_data, keeping the masks and log requests caller-owned.
This prepares for a supervisor-check wrapper without forwarding ten
individual arguments.

With GCC 16.2.1 on x86-64, -fstack-usage reports 40-48 bytes of additional
caller stack usage for various callers, while the frame for
is_access_to_paths_allowed() shrinks from 312 to 264 bytes. Combined caller
and callee frame sizes therefore remain unchanged or decrease:

Command:
    scripts/config --disable KASAN && \
    make KCFLAGS=-fstack-usage security/landlock/fs.o

Stack size of each function + is_access_to_paths_allowed()
                              Before  After / bytes
  current_check_access_path()   520    520 (+0)
  current_check_refer_path()    720    712 (-8)
  hook_unix_find()              544    536 (-8)
  hook_file_open()              560    552 (-8)

The original parameter docs has been moved as-is to document each struct
fields.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---

Declaration and definition for any `struct path_access_check_data data`
variables are done right before they are used to call the function, rather
than forcing the declaration at the top of the caller function, for
convenience.  scripts/checkpatch.pl is clean on this patch.

 security/landlock/fs.c | 318 ++++++++++++++++++++++++++---------------
 1 file changed, 204 insertions(+), 114 deletions(-)

diff --git a/security/landlock/fs.c b/security/landlock/fs.c
index 2ab67bcad198..3653ecf7ccaf 100644
--- a/security/landlock/fs.c
+++ b/security/landlock/fs.c
@@ -751,37 +751,81 @@ static void test_is_eacces_with_write(struct kunit *const test)
 #undef IE_TRUE
 #undef IE_FALSE
 
+/**
+ * struct path_access_check_data - Requests with a common path to check
+ */
+struct path_access_check_data {
+	/**
+	 * @domain: Domain to check against.
+	 */
+	const struct landlock_domain *domain;
+	/**
+	 * @path: File hierarchy to walk through.  For refer checks, this would
+	 * be the common mountpoint.
+	 */
+	const struct path *path;
+	/**
+	 * @access_request_parent1: Accesses to check, once
+	 * @layer_masks_parent1 is equal to @layer_masks_parent2 (if any).
+	 * This is tied to the unique requested path for most actions, or the
+	 * source in case of a refer action (i.e. rename or link), or the
+	 * source and destination in case of RENAME_EXCHANGE.
+	 */
+	access_mask_t access_request_parent1;
+	/**
+	 * @access_request_parent2: Similar to @access_request_parent1 but for
+	 * a request involving a source and a destination.  This refers to the
+	 * destination, except in case of RENAME_EXCHANGE where it also refers
+	 * to the source.  Must be set to 0 when using a simple path request.
+	 */
+	access_mask_t access_request_parent2;
+	/**
+	 * @layer_masks_parent1: Pointer to a matrix of layer masks per access
+	 * masks, identifying the layers that forbid a specific access.  Bits
+	 * from this matrix can be unset according to the @path walk.  An empty
+	 * matrix means that @domain allows all possible Landlock accesses
+	 * (i.e. not only those identified by @access_request_parent1).  This
+	 * matrix can initially refer to domain layer masks and, when the
+	 * accesses for the destination and source are the same, to requested
+	 * layer masks.
+	 */
+	struct layer_masks *layer_masks_parent1;
+	/**
+	 * @layer_masks_parent2: Similar to @layer_masks_parent1 but for a
+	 * refer action.  This must be NULL otherwise.
+	 */
+	struct layer_masks *layer_masks_parent2;
+	/**
+	 * @dentry_child1: Dentry to the initial child of the parent1 path.
+	 * This pointer must be NULL for non-refer actions (i.e. not link nor
+	 * rename).
+	 */
+	struct dentry *dentry_child1;
+	/**
+	 * @dentry_child2: Dentry to the initial child of the parent2 path.
+	 * This pointer is only set for RENAME_EXCHANGE actions and must be
+	 * NULL
+	 * otherwise.
+	 */
+	struct dentry *dentry_child2;
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+	/**
+	 * @log_request_parent1: Audit request to fill if the related access is
+	 * denied.
+	 */
+	struct landlock_request *log_request_parent1;
+	/**
+	 * @log_request_parent2: Audit request to fill if the related access is
+	 * denied.
+	 */
+	struct landlock_request *log_request_parent2;
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+};
+
 /**
  * is_access_to_paths_allowed - Check accesses for requests with a common path
  *
- * @domain: Domain to check against.
- * @path: File hierarchy to walk through.  For refer checks, this would be
- *     the common mountpoint.
- * @access_request_parent1: Accesses to check, once @layer_masks_parent1 is
- *     equal to @layer_masks_parent2 (if any).  This is tied to the unique
- *     requested path for most actions, or the source in case of a refer action
- *     (i.e. rename or link), or the source and destination in case of
- *     RENAME_EXCHANGE.
- * @layer_masks_parent1: Pointer to a matrix of layer masks per access
- *     masks, identifying the layers that forbid a specific access.  Bits from
- *     this matrix can be unset according to the @path walk.  An empty matrix
- *     means that @domain allows all possible Landlock accesses (i.e. not only
- *     those identified by @access_request_parent1).  This matrix can
- *     initially refer to domain layer masks and, when the accesses for the
- *     destination and source are the same, to requested layer masks.
- * @log_request_parent1: Audit request to fill if the related access is denied.
- * @dentry_child1: Dentry to the initial child of the parent1 path.  This
- *     pointer must be NULL for non-refer actions (i.e. not link nor rename).
- * @access_request_parent2: Similar to @access_request_parent1 but for a
- *     request involving a source and a destination.  This refers to the
- *     destination, except in case of RENAME_EXCHANGE where it also refers to
- *     the source.  Must be set to 0 when using a simple path request.
- * @layer_masks_parent2: Similar to @layer_masks_parent1 but for a refer
- *     action.  This must be NULL otherwise.
- * @log_request_parent2: Audit request to fill if the related access is denied.
- * @dentry_child2: Dentry to the initial child of the parent2 path.  This
- *     pointer is only set for RENAME_EXCHANGE actions and must be NULL
- *     otherwise.
+ * @data: Check parameters and pointers to caller-owned masks and log requests.
  *
  * This helper first checks that the destination has a superset of restrictions
  * compared to the source (if any) for a common path.  Because of
@@ -792,16 +836,7 @@ static void test_is_eacces_with_write(struct kunit *const test)
  * Return: True if the access request is granted, false otherwise.
  */
 static bool
-is_access_to_paths_allowed(const struct landlock_domain *const domain,
-			   const struct path *const path,
-			   const access_mask_t access_request_parent1,
-			   struct layer_masks *layer_masks_parent1,
-			   struct landlock_request *const log_request_parent1,
-			   struct dentry *const dentry_child1,
-			   const access_mask_t access_request_parent2,
-			   struct layer_masks *layer_masks_parent2,
-			   struct landlock_request *const log_request_parent2,
-			   struct dentry *const dentry_child2)
+is_access_to_paths_allowed(const struct path_access_check_data *const data)
 {
 	bool allowed_parent1 = false, allowed_parent2 = false, is_dom_check,
 	     child1_is_directory = true, child2_is_directory = true;
@@ -814,25 +849,26 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 	struct layer_masks *layer_masks_child1 = NULL,
 			   *layer_masks_child2 = NULL;
 
-	if (!access_request_parent1 && !access_request_parent2)
+	if (!data->access_request_parent1 && !data->access_request_parent2)
 		return true;
 
-	if (WARN_ON_ONCE(!path))
+	if (WARN_ON_ONCE(!data->path))
 		return true;
 
-	if (is_nouser_or_private(path->dentry))
+	if (is_nouser_or_private(data->path->dentry))
 		return true;
 
-	if (WARN_ON_ONCE(!layer_masks_parent1))
+	if (WARN_ON_ONCE(!data->layer_masks_parent1))
 		return false;
 
-	allowed_parent1 = is_layer_masks_allowed(layer_masks_parent1);
+	allowed_parent1 = is_layer_masks_allowed(data->layer_masks_parent1);
 
-	if (unlikely(layer_masks_parent2)) {
-		if (WARN_ON_ONCE(!dentry_child1))
+	if (unlikely(data->layer_masks_parent2)) {
+		if (WARN_ON_ONCE(!data->dentry_child1))
 			return false;
 
-		allowed_parent2 = is_layer_masks_allowed(layer_masks_parent2);
+		allowed_parent2 =
+			is_layer_masks_allowed(data->layer_masks_parent2);
 
 		/*
 		 * For a double request, first check for potential privilege
@@ -840,14 +876,14 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 		 * a superset of the meaningful requested accesses).
 		 */
 		access_masked_parent1 = access_masked_parent2 =
-			landlock_union_access_masks(domain).fs;
+			landlock_union_access_masks(data->domain).fs;
 		is_dom_check = true;
 	} else {
-		if (WARN_ON_ONCE(dentry_child1 || dentry_child2))
+		if (WARN_ON_ONCE(data->dentry_child1 || data->dentry_child2))
 			return false;
 		/* For a simple request, only check for requested accesses. */
-		access_masked_parent1 = access_request_parent1;
-		access_masked_parent2 = access_request_parent2;
+		access_masked_parent1 = data->access_request_parent1;
+		access_masked_parent2 = data->access_request_parent2;
 		/*
 		 * Simple requests have no parent2 to check, so parent2 is
 		 * trivially allowed.  This must be set explicitly because the
@@ -859,40 +895,42 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 		is_dom_check = false;
 	}
 
-	if (unlikely(dentry_child1)) {
+	if (unlikely(data->dentry_child1)) {
 		struct landlock_id id = {
 			.type = LANDLOCK_KEY_INODE,
 		};
 		access_mask_t handled;
 
-		handled = landlock_init_layer_masks(domain,
+		handled = landlock_init_layer_masks(data->domain,
 						    LANDLOCK_MASK_ACCESS_FS,
 						    &_layer_masks_child1,
 						    LANDLOCK_KEY_INODE);
-		if (handled && get_inode_id(dentry_child1, &id))
-			unmask_layers_fs(domain, id, handled,
-					 &_layer_masks_child1, dentry_child1);
+		if (handled && get_inode_id(data->dentry_child1, &id))
+			unmask_layers_fs(data->domain, id, handled,
+					 &_layer_masks_child1,
+					 data->dentry_child1);
 		layer_masks_child1 = &_layer_masks_child1;
-		child1_is_directory = d_is_dir(dentry_child1);
+		child1_is_directory = d_is_dir(data->dentry_child1);
 	}
-	if (unlikely(dentry_child2)) {
+	if (unlikely(data->dentry_child2)) {
 		struct landlock_id id = {
 			.type = LANDLOCK_KEY_INODE,
 		};
 		access_mask_t handled;
 
-		handled = landlock_init_layer_masks(domain,
+		handled = landlock_init_layer_masks(data->domain,
 						    LANDLOCK_MASK_ACCESS_FS,
 						    &_layer_masks_child2,
 						    LANDLOCK_KEY_INODE);
-		if (handled && get_inode_id(dentry_child2, &id))
-			unmask_layers_fs(domain, id, handled,
-					 &_layer_masks_child2, dentry_child2);
+		if (handled && get_inode_id(data->dentry_child2, &id))
+			unmask_layers_fs(data->domain, id, handled,
+					 &_layer_masks_child2,
+					 data->dentry_child2);
 		layer_masks_child2 = &_layer_masks_child2;
-		child2_is_directory = d_is_dir(dentry_child2);
+		child2_is_directory = d_is_dir(data->dentry_child2);
 	}
 
-	walker_path = *path;
+	walker_path = *data->path;
 	path_get(&walker_path);
 	/*
 	 * We need to walk through all the hierarchy to not miss any relevant
@@ -912,27 +950,28 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 		 * foot.
 		 */
 		if (unlikely(is_dom_check &&
-			     no_more_access(
-				     layer_masks_parent1, layer_masks_child1,
-				     child1_is_directory, layer_masks_parent2,
-				     layer_masks_child2,
-				     child2_is_directory))) {
+			     no_more_access(data->layer_masks_parent1,
+					    layer_masks_child1,
+					    child1_is_directory,
+					    data->layer_masks_parent2,
+					    layer_masks_child2,
+					    child2_is_directory))) {
 			/*
 			 * Now, downgrades the remaining checks from domain
 			 * handled accesses to requested accesses.
 			 */
 			is_dom_check = false;
-			access_masked_parent1 = access_request_parent1;
-			access_masked_parent2 = access_request_parent2;
+			access_masked_parent1 = data->access_request_parent1;
+			access_masked_parent2 = data->access_request_parent2;
 
 			allowed_parent1 =
 				allowed_parent1 ||
 				scope_to_request(access_masked_parent1,
-						 layer_masks_parent1);
+						 data->layer_masks_parent1);
 			allowed_parent2 =
 				allowed_parent2 ||
 				scope_to_request(access_masked_parent2,
-						 layer_masks_parent2);
+						 data->layer_masks_parent2);
 
 			/* Stops when all accesses are granted. */
 			if (allowed_parent1 && allowed_parent2)
@@ -942,15 +981,15 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 		if (get_inode_id(walker_path.dentry, &id)) {
 			allowed_parent1 =
 				allowed_parent1 ||
-				unmask_layers_fs(domain, id,
+				unmask_layers_fs(data->domain, id,
 						 access_masked_parent1,
-						 layer_masks_parent1,
+						 data->layer_masks_parent1,
 						 walker_path.dentry);
 			allowed_parent2 =
 				allowed_parent2 ||
-				unmask_layers_fs(domain, id,
+				unmask_layers_fs(data->domain, id,
 						 access_masked_parent2,
-						 layer_masks_parent2,
+						 data->layer_masks_parent2,
 						 walker_path.dentry);
 		}
 
@@ -1001,26 +1040,23 @@ is_access_to_paths_allowed(const struct landlock_domain *const domain,
 	}
 	path_put(&walker_path);
 
-	/*
-	 * Check CONFIG_SECURITY_LANDLOCK_LOG to enable elision of
-	 * log_request_parent* and associated caller's stack variables thanks to
-	 * dead code elimination.
-	 */
 #ifdef CONFIG_SECURITY_LANDLOCK_LOG
-	if (!allowed_parent1 && log_request_parent1) {
-		log_request_parent1->type = LANDLOCK_REQUEST_FS_ACCESS;
-		log_request_parent1->audit.type = LSM_AUDIT_DATA_PATH;
-		log_request_parent1->audit.u.path = *path;
-		log_request_parent1->access = access_masked_parent1;
-		log_request_parent1->layer_masks = layer_masks_parent1;
+	if (!allowed_parent1 && data->log_request_parent1) {
+		data->log_request_parent1->type = LANDLOCK_REQUEST_FS_ACCESS;
+		data->log_request_parent1->audit.type = LSM_AUDIT_DATA_PATH;
+		data->log_request_parent1->audit.u.path = *data->path;
+		data->log_request_parent1->access = access_masked_parent1;
+		data->log_request_parent1->layer_masks =
+			data->layer_masks_parent1;
 	}
 
-	if (!allowed_parent2 && log_request_parent2) {
-		log_request_parent2->type = LANDLOCK_REQUEST_FS_ACCESS;
-		log_request_parent2->audit.type = LSM_AUDIT_DATA_PATH;
-		log_request_parent2->audit.u.path = *path;
-		log_request_parent2->access = access_masked_parent2;
-		log_request_parent2->layer_masks = layer_masks_parent2;
+	if (!allowed_parent2 && data->log_request_parent2) {
+		data->log_request_parent2->type = LANDLOCK_REQUEST_FS_ACCESS;
+		data->log_request_parent2->audit.type = LSM_AUDIT_DATA_PATH;
+		data->log_request_parent2->audit.u.path = *data->path;
+		data->log_request_parent2->access = access_masked_parent2;
+		data->log_request_parent2->layer_masks =
+			data->layer_masks_parent2;
 	}
 #endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 
@@ -1036,7 +1072,9 @@ static int current_check_access_path(const struct path *const path,
 	const struct landlock_cred_security *const subject =
 		landlock_get_applicable_subject(current_cred(), masks, NULL);
 	struct layer_masks layer_masks;
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	struct landlock_request request = {};
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 
 	if (!subject)
 		return 0;
@@ -1044,12 +1082,21 @@ static int current_check_access_path(const struct path *const path,
 	access_request = landlock_init_layer_masks(subject->domain,
 						   access_request, &layer_masks,
 						   LANDLOCK_KEY_INODE);
-	if (is_access_to_paths_allowed(subject->domain, path, access_request,
-				       &layer_masks, &request, NULL, 0, NULL,
-				       NULL, NULL))
+	struct path_access_check_data data = {
+		.domain = subject->domain,
+		.path = path,
+		.access_request_parent1 = access_request,
+		.layer_masks_parent1 = &layer_masks,
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		.log_request_parent1 = &request,
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	};
+	if (is_access_to_paths_allowed(&data))
 		return 0;
 
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	landlock_log_denial(subject, &request);
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 	return -EACCES;
 }
 
@@ -1239,7 +1286,9 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 	struct path mnt_dir;
 	struct dentry *old_parent;
 	struct layer_masks layer_masks_parent1 = {}, layer_masks_parent2 = {};
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	struct landlock_request request1 = {}, request2 = {};
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 
 	if (!subject)
 		return 0;
@@ -1278,13 +1327,21 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 			subject->domain,
 			access_request_parent1 | access_request_parent2,
 			&layer_masks_parent1, LANDLOCK_KEY_INODE);
-		if (is_access_to_paths_allowed(subject->domain, new_dir,
-					       access_request_parent1,
-					       &layer_masks_parent1, &request1,
-					       NULL, 0, NULL, NULL, NULL))
+		struct path_access_check_data data = {
+			.domain = subject->domain,
+			.path = new_dir,
+			.access_request_parent1 = access_request_parent1,
+			.layer_masks_parent1 = &layer_masks_parent1,
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+			.log_request_parent1 = &request1,
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+		};
+		if (is_access_to_paths_allowed(&data))
 			return 0;
 
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 		landlock_log_denial(subject, &request1);
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 		return -EACCES;
 	}
 
@@ -1323,15 +1380,26 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 	 * parent access rights.  This will be useful to compare with the
 	 * destination parent access rights.
 	 */
-	if (is_access_to_paths_allowed(
-		    subject->domain, &mnt_dir, access_request_parent1,
-		    &layer_masks_parent1, &request1, old_dentry,
-		    access_request_parent2, &layer_masks_parent2, &request2,
-		    exchange ? new_dentry : NULL)) {
+	struct path_access_check_data data = {
+		.domain = subject->domain,
+		.path = &mnt_dir,
+		.access_request_parent1 = access_request_parent1,
+		.access_request_parent2 = access_request_parent2,
+		.layer_masks_parent1 = &layer_masks_parent1,
+		.layer_masks_parent2 = &layer_masks_parent2,
+		.dentry_child1 = old_dentry,
+		.dentry_child2 = exchange ? new_dentry : NULL,
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		.log_request_parent1 = &request1,
+		.log_request_parent2 = &request2,
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	};
+	if (is_access_to_paths_allowed(&data)) {
 		dput(old_parent);
 		return 0;
 	}
 
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	if (request1.access) {
 		request1.audit.u.path.dentry = old_parent;
 		landlock_log_denial(subject, &request1);
@@ -1340,6 +1408,7 @@ static int current_check_refer_path(struct dentry *const old_dentry,
 		request2.audit.u.path.dentry = new_dir->dentry;
 		landlock_log_denial(subject, &request2);
 	}
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 	dput(old_parent);
 
 	/*
@@ -1752,7 +1821,9 @@ static int hook_unix_find(const struct path *const path, struct sock *other,
 	const struct landlock_domain *dom_other;
 	const struct landlock_cred_security *subject;
 	struct layer_masks layer_masks;
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	struct landlock_request request = {};
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 	static const struct access_masks fs_resolve_unix = {
 		.fs = LANDLOCK_ACCESS_FS_RESOLVE_UNIX,
 	};
@@ -1794,12 +1865,21 @@ static int hook_unix_find(const struct path *const path, struct sock *other,
 	unix_state_unlock(other);
 
 	/* Checks the connections to allow-listed paths. */
-	if (is_access_to_paths_allowed(subject->domain, path,
-				       fs_resolve_unix.fs, &layer_masks,
-				       &request, NULL, 0, NULL, NULL, NULL))
+	struct path_access_check_data data = {
+		.domain = subject->domain,
+		.path = path,
+		.access_request_parent1 = fs_resolve_unix.fs,
+		.layer_masks_parent1 = &layer_masks,
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		.log_request_parent1 = &request,
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	};
+	if (is_access_to_paths_allowed(&data))
 		return 0;
 
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	landlock_log_denial(subject, &request);
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 	return -EACCES;
 }
 
@@ -1860,7 +1940,9 @@ static int hook_file_open(struct file *const file)
 		optional_access;
 	const struct landlock_cred_security *const subject =
 		landlock_get_applicable_subject(file->f_cred, any_fs, NULL);
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	struct landlock_request request = {};
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 
 	if (!subject)
 		return 0;
@@ -1882,12 +1964,18 @@ static int hook_file_open(struct file *const file)
 
 	full_access_request = open_access_request | optional_access;
 
-	if (is_access_to_paths_allowed(
-		    subject->domain, &file->f_path,
-		    landlock_init_layer_masks(subject->domain,
-					      full_access_request, &layer_masks,
-					      LANDLOCK_KEY_INODE),
-		    &layer_masks, &request, NULL, 0, NULL, NULL, NULL)) {
+	struct path_access_check_data data = {
+		.domain = subject->domain,
+		.path = &file->f_path,
+		.access_request_parent1 = landlock_init_layer_masks(
+			subject->domain, full_access_request, &layer_masks,
+			LANDLOCK_KEY_INODE),
+		.layer_masks_parent1 = &layer_masks,
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
+		.log_request_parent1 = &request,
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
+	};
+	if (is_access_to_paths_allowed(&data)) {
 		allowed_access = full_access_request;
 	} else {
 		/*
@@ -1919,9 +2007,11 @@ static int hook_file_open(struct file *const file)
 	if (access_mask_subset(open_access_request, allowed_access))
 		return 0;
 
+#ifdef CONFIG_SECURITY_LANDLOCK_LOG
 	/* Sets access to reflect the actual request. */
 	request.access = open_access_request;
 	landlock_log_denial(subject, &request);
+#endif /* CONFIG_SECURITY_LANDLOCK_LOG */
 	return -EACCES;
 }
 
-- 
2.56.1

