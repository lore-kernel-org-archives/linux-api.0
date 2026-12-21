Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864803;
	b=aOZp9V+YpWM1Ek96iXyoph33AamWdrsLcUOb4kFqtSzUudHc9onNwPc5S6dMv+gl49Tl
	 GUhf1oeCPXDu83NvtrZTOL8/JZUYObi6qQ0Fj3tt0fa0bLaoyCW7TxZZLPscAcx1OwCh3
	 UTLTBxvc7FojFbl9G1RQO68wf0s7RcqVQlwsIlqPm2nLGOLNJqEHgvqMUjrsZQGMIRKRy
	 0UPM1EKtdDhMThGVRyG+owL8BmSxbrJq8pfi4HI47yx4zy9Mzf1v5l72v3AvBj+vpzAob
	 h8Qay5dWMAK3iPDWcQ+2pK1jr4r8TvzRWpjfn1Y955V9r6FXGeuIvo6o96a+QYD7hfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864803;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=lW5XheDvLWwuAEp0rS9upTNymt+IIcMgmET/aWEggFM=;
	b=A9A3gVd+djtzbo3du+ITLpH+HsRSZ18oEmiT3uLUL1eD8+BbtwFujCKTVQM0JGhRf5Rj
	 FSjqVdChUvrAWkxC65VTnmqVLheqTpDu7aGbyje85EMJLMomXNyqZxbK6KERUILSVcIzx
	 v0FsEghuCTsqMpgOSGHz+mLIudKxnj+JDcMPzjQEod29sBudcmS2io0eiMfYy2kbLHuCD
	 ukDuLwU9T23W8PacJ/eLJbc+jv1IouARHAjFhrVMkudBhKBx2/p2elESaoDd12ni87YZ1
	 XTiHESfnz5/kRtnGk5JqR4lBKHeT22qNFQ1z9N6l2JBJwt7dvCeb6DcDg+uray44ViA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=INGdDKdI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S8tlzVzg;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBB27606A337
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 14:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBB27606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=INGdDKdI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=S8tlzVzg
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 323D31400216
	for <linux-api@vger.kernel.org>; Mon, 21 Dec 2026 09:53:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 09:53:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797864802; x=
	1797951202; bh=lW5XheDvLWwuAEp0rS9upTNymt+IIcMgmET/aWEggFM=; b=I
	NGdDKdIxL6CN2F/9LqkXyAiXJQJ6gYtJm6AvdE5ImZhNg/a1JcRMQdLebxncwcXO
	f53vi1ufN+GQDFsEUCFAgvNf7Xo5686zLoQjVAGEsnbCEFMeGt6dcg+kfrMW35pU
	H3tbTXfX2FAjjZVLEgGXUzj1Tpe2467flx7CTZpHckkp4eo/9/P4PA0cUyA0Bnpc
	p8oZysSdfKm/p+c/TC690BTH1cgtY7dfvq3dAfOhtEJxujp7QA0un87yGlnNWmeB
	SHHOclZb6SeXovQWqnAS8XDrzPMk5gJqHPJyE/4+GtB5XFnX3N/mDsYmOjbeWyoO
	p5TNSW+YTNkyYIC87gPQA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797864802; x=1797951202; bh=l
	W5XheDvLWwuAEp0rS9upTNymt+IIcMgmET/aWEggFM=; b=S8tlzVzgyFr13Xd0B
	Ll9HOdyduc/pfs4o1PUyomeFJ0AM8oLJx4+/P2NJYl3rgV1pPZhPBtGTL3T1KovB
	LfVqq8YNS1+KLtmmGRER2eAUF/XNq9S0H8dkDX+wI54uUv1Rifz1d4R3ikVxfh8l
	U1L+UR7c51mDf86PcUClR91bFoFIkM/KOTBNdYA1Pw2GSge2ifpb1tg2ZG5imKPv
	/1dCH9N6Wbj1rAsgJzKERWYfuAzp7n8ZLXq04dxYOm+KisagIzjJftPnMD0B794Z
	aLq2zIeLf2rZ2eja+wvqZg1BzaiKvJF0V6DMOaEncUEmpma+P/2J+BTmZAqWmrkT
	lBwbA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864802; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LWFwaUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:fwpTsERc+dPdo8sLNFw2x94TeQdBugAuG7ChyvLvJrCReQI
	tvwZc4XlpdxHQnvp2tJfC+cRskzektgA550nwi2zJ5P3K7rFXQJMajTeVwqZjgP3
	L2dJnQ0Cj9ckck/DEBvzIPwatUS6f/c/asAoToLm/CSX6biSPoaLg824tLCwMoxQ
	exSX5MYkKrePpJySWXgKivye5S/ogU9An0wghLIUuwsFWsWV3fBY3rQIXb7zCiSG
	YGgAs/SYd5VhJfbsyJRtTnAz1aY6H0+oQFhvoKBFrKz9Q5UvgLi0Q3LlYMbmzzTv
	eAlZvdLncwMxi63R/kMuXtfU0cr8YdzqcWY1MZg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:dOxKezAXhgMbxJnxYFnYkS33E8iD5ZRncK2XPPnRh+I=:hRGBcKlZgI5zejHvNjfgjBYbx+603xHXeZLUYC2otD4=;
X-ME-Sender: <xms:Yj0pa4MqXLgVRoAM2kAi_x3EEftVtmzQowVv3mNcfqs5pNjfKHd4wA>
    <xme:Yj0pa4UXmuloq0SR1lvkq80q9tqGGZKTHP3a3SWcRSnGD8Q5lM7KQe0Sb8TnZ4VVd
    FSFooOVWrZuPMl3PAJ6nbd6-3uOaspiJvcY0mgnxUP_Gh3qZWNzGs8>
X-ME-Received: <xmr:Yj0pa3y_WLw2nr_x__Qog0am_ifwwEqqnmdjL9K6WORA6VfS7DGo8De7HyxQFPt7psBYIbVPsL4u894R4t1vuKQQ>
X-ME-Proxy-Cause: dmFkZTGlVlsIUcDkCqaMX6TNNGtLi1PrlAhOwRMAz6PQcgWGxTtSlEFdhhpvMfYOud2bp1
    JOnFxDJI9bVQ5eB0WRS9PTsienK48mXRvKiIgoAdDp9Wpi9k6rC9yclc6+Zu3EnT9ljIiQ
    OPL1/wGLpR/3J1irIFRE63K+mSvTOEwbEcG1rHGSIAWXyL5O4SKE2UoM68buOIvpJLyBka
    0YT8sM8rr30fCVCNUJGUHd/nE/fGfRjPyM/72dcZ7swdlMRGCT8vJ93rr9mcScovzesdf3
    EnWes715fCav8NIN/aQQ7wR8+Q1viUsqrw0Dip0KzSmNZgEBPEqswdKIpo0oyz/3o9GJQ6
    Y6YtrhlQ52gE+qR2TPACbJXU6OJd13Ahsce30OiGu4rrf60lVqB5n3WEDlYM4EjXfmHPlG
    YOiuOqsiBSyVU19rq95sGk51vuQuF9Z6ZXxbJrukJGSgTEddiXnPawzKf3nKfJoRpPUEeI
    0NbPwpP51U+1lUwrUhmek7Zb8dLSNwgc8VA1XNzl245VW7ZJWPubvGXs0/TsTe1WnRHxEy
    VS6mWwdaKvJfTp2rIC63lZumBUwWF+f2chYgtbkaSPUmAUMw95vAgiwnCECWCA84HEYKQb
    nM5jsjOJWV38XjsSqfwbR2xZbs91hgfqyJvY2GBw55IYGMwFSNE9zT6Jw7FQ
X-ME-Proxy: <xmx:Yj0pawNuWzhiv3ELbMBK59hGd0fqt4xttlD1WIdofaP5EnFmxLgl8w>
    <xmx:Yj0paxqPNQfLXHVtcS_bIN1-D79iKUHATBXdgaNy8Y4czmlJMDGGMg>
    <xmx:Yj0pa_8T2VU4qvxC7oM6Ek95LuRAxV9ZpV0fQDSaB2b0EySq004k7g>
    <xmx:Yj0pa_0_buDHf1P3Wi1fFHYWWrwadwALfAy5iz49CxXCu7ITb4oF2Q>
    <xmx:Yj0paxCbo1ktwQo_i6y8-XPzHG75yr0aHfxclV_qvmPJb2bieBJHZNRD>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:53:19 -0500 (EST)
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
Subject: [RFC PATCH v1 10/19] landlock: Check supervisor ruleset for network access
Date: Mon, 21 Dec 2026 14:51:44 +0000
Message-ID: <20261221145202.843816-11-m@maowtm.org>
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

Call landlock_unmask_supervisor_layers() if the access is denied by the
regular landlock_unmask_layers(), and the current domain has supervisors.

Unlike the FS cache, no caching of the committed rules is needed here,
because only one lookup is done per layer for a single access check, and we
don't make any promises regarding the atomicity of access checks across
layers (only that it is atomic for one access check (i.e. the entire
pathwalk) of one layer.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---
 security/landlock/net.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/security/landlock/net.c b/security/landlock/net.c
index 8fd73cf4bd15..536de18a5b05 100644
--- a/security/landlock/net.c
+++ b/security/landlock/net.c
@@ -19,6 +19,7 @@
 #include "log.h"
 #include "net.h"
 #include "ruleset.h"
+#include "supervisor.h"
 
 #include <trace/events/landlock.h>
 
@@ -67,6 +68,19 @@ static bool unmask_layers_net(const struct landlock_domain *const domain,
 		trace_landlock_check_rule_net_port(
 			domain, rule, access_request,
 			ntohs((__force __be16)id.key.data));
+
+#ifdef CONFIG_SECURITY_LANDLOCK_SUPERVISE
+	if (!ret && domain->hierarchy->has_supervisor) {
+		/*
+		 * For supervisor checks on network denial, we pass NULL for the
+		 * committed rules cache so that it will fetch the committed rules
+		 * from the shared supervisor struct itself.  Because there is no
+		 * multi-step pathwalk here, atomicity is not a concern.
+		 */
+		ret = landlock_unmask_supervisor_layers(domain, id, masks,
+							NULL);
+	}
+#endif /* CONFIG_SECURITY_LANDLOCK_SUPERVISE */
 	return ret;
 }
 
-- 
2.56.1

