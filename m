Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267262;
	b=g09hSgEbf+kan4iv0N0eHNLSEdXMee1DpuR0hqOUmflAOGk1O6q9lwiWIEIeWOcxHk3+
	 q8ZStGCbOsQrnexK1PMitm1CTzLC+z2LxBPcHZRmrLhpabkhTCjc/f0kXqAzrFWajdTeV
	 bYZQTncHgTpisDknAdsVe0bJh8kazzx7yw6YMgIbw6oGPAlp8bAMzL/+RR17EvHkInzTb
	 j8Zb4Oa7GpHf9NZxFvZ59eZrU8ldwTEe8tJAjpfDNO7THi25J/MfKJeTPl0l3uqvsQy30
	 yYJxdTxG7se4uq3srMLAdyY/fTSxnGzXrsg920fg6uBmEhxNWQHxHJfeXK1dPaQVGwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
	b=Xr1Io7n8ZLRjyVxbBc8VxYZq6+r80O7Ar8gHYPByrRq6nDnnLz527hUSYVJB4rsWlhKL
	 jh9WAI2tzvDC7IrF5hQmNdHhmwF0zoXIt0QQQVRGv6XqK+sZp4j0+DZTzrRimUt/RGs4J
	 jn9V/36cwn2QL0o9MFexnMhhCkSH3s9Wbd0yV5M+rFunUUGdZ3mrwKwI4O5w6sVqfQg7a
	 Z7ImN1dvUslca8RCcKop7yERedtSCoK1hp3IJ3sAtvyr1Fc4c4Cyws5KXuVgKxJ9qxiEn
	 nBIUlyutU0T8QKx7W6SGnKSputBuOz/1OQ/sv1zxWXmWg7PZ8lxc3tnwMCDXwLuk+yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw0XtrP0;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF710606A322
	for <linux-api@vger.kernel.org>; Sat, 26 Dec 2026 06:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF710606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hw0XtrP0
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f72cbf9d45so27699075ad.0
        for <linux-api@vger.kernel.org>; Fri, 25 Dec 2026 22:41:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267261; x=1798872061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
        b=hw0XtrP0jj3M+5Z8xckcH7IGp6wUjaIuponMK1g+KUg92q0lSOGLHn5a47tlkcY/z9
         iDTLT0nVmbKoTQz+bqsRmX+unfvosQprNKpzCXK1AhMedCYveEEw2CJQNyfGUpU6+pGD
         vd4T1oX8hHn1PpqCzZChN6EA/yqOM4r5DKQ+116uuhHhiGcWHWvBGKZbzli1UuYYuJwc
         Fvx5W8W0VMOsdj2djS0q9cRgueXDy54Dywk+3FiEg3g9FBsOmagXkbYRkghBitNGDSRN
         4sZZggspvujiCyxUNX5PCYKJJjFAyLHXKHsmnrpnd6vRxpM74A1NopGWogHTJuK5DJq/
         m1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267261; x=1798872061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J83Orb5Jf6dcg1VYTOE+nKSsTKX5+N5MKWNaGirjkto=;
        b=fwBqt2wJgAtA9v91Dlobz43sF/uxHdwF7xbPWQvlMwhs03KWayXCaBR2r/UgbQ5ZvB
         x/MfOQklx1ISff3Mz6R10lzyXlF+jbTcmyVG61sriPz8SBXGZ4dJOVCtSna1IXrRs6fk
         +uJ6bQRtKrAmWgVeA2Nh/hf4khVTBFVQbN+cO63Gy2jL8pwySdLyE2wMaKqyyy9LNYIf
         SucVQrUXEflu2gnOD638k5krJNsSD9xo9uliL04D8uCtxf2zz0MhgaYiz/Dsi/Zzsq8h
         HEFB8Wq/yJSTW9hFHsM15JBCjxpNoYot9SmI3+S5clRP9Y5iI5bWMjsZwSQ1qECcQu9W
         tMDw==
X-Forwarded-Encrypted: i=1; AL+hErElDuJEHD3/13csqkpzSYaVBizMQUUZEUR57oo7tjNXbCceawSbjX1TR5+Pg1dcZWfITMPgaqHhaHc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEOJV8J5ZFywIuseLWR1gtHhOfRLz8h0TK7YvJUGh95ezIpDgKq
	NKvb0sMF/3t0jkJ+U3VpPW7XvV0DL0zXVEBybi3W2h3c/SEfqyn4khPC
X-Gm-Gg: AZFdTZfPGa8s9eqbqkowaxfGYJZx+zaKTBHFLhTU5DOrhbsqfZZ907FHPzu1rsiunZg
	9wqic2cSC/u0+v1XQdz0JK/N9bcmxaI39Pm0/qRuI6m16ykZNSwJe0KuOLDfQdttzponlyCDkQI
	iuYiLNSW8+M81R95qBTYdPDdsVSkSF2dANUQdPLAUMkYVlDSxcnr88nt/KCz05fzq/jLdYxi93M
	A8ZqoWw8AXohS/tbQcgPO4XXSW4NcFz4WhpwF/PnaLzUsLikNkhlT8a7X6MPhh9tMa20c52WJpq
	0cbidfK370dzQCiaLydMXkPpJqgkfNocuZf6PMNIuzXfS5a6LCPaZ0QGHetDK+dL7pTYhkYa+Wr
	V4Z+RJ2TV4CMxt+e13LoQPtN2qtcxkyI37p2FIsW57OPM5HBfZ8/6FSq8zyd2lNrTNmOzx7141c
	LkTgOxLJlnzKdfYEjdJmDDqJuMT0O9BoIt3PS61otAF4ehfPLIfwhp17nh9LorWa4s/i2pzfWzI
	+1vQd/Y0zS0rQWV1O+DN5xfJlUSfrcX249689cFfJ+c5uf0rGu83Dso8APsSqyTfIMWYLrQe6c1
	Y9SEnzFSkg5AHwDTxn5NBbfs79zhXQNPnVT+pJhcmxyXSTepHhi1qYOIBKsP3QR8jdg9KHmeTDY
	nmGUybVT/yl0+eJDj8GqC
X-Received: by 2002:a17:903:2cb:b0:2f7:1f0c:8fdb with SMTP id d9443c01a7336-2f77216027cmr101387645ad.62.1798267260603;
        Fri, 25 Dec 2026 22:41:00 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.40.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:41:00 -0800 (PST)
From: Zhenzhong Wu <jt26wzz@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Quentin Monnet <qmo@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-api@vger.kernel.org,
	Alejandro Colomar <alx@kernel.org>,
	linux-man@vger.kernel.org
Subject: [PATCH bpf-next 1/2] bpf: Expose expected_attach_type in bpf_prog_info
Date: Sat, 26 Dec 2026 14:38:46 +0800
Message-ID: <20261226063847.400359-2-jt26wzz@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261226063847.400359-1-jt26wzz@gmail.com>
References: <20261226063847.400359-1-jt26wzz@gmail.com>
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

A process reopening a pinned program may need to attach it without
access to the original ELF object. For example, a regular kprobe and
a multi-kprobe both report BPF_PROG_TYPE_KPROBE, but require different
attachment mechanisms.

Expose prog->expected_attach_type through bpf_prog_info so userspace
can determine how to attach an already loaded program.

Signed-off-by: Zhenzhong Wu <jt26wzz@gmail.com>
---
 include/uapi/linux/bpf.h                               | 1 +
 kernel/bpf/syscall.c                                   | 3 ++-
 tools/include/uapi/linux/bpf.h                         | 1 +
 tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c | 2 +-
 tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c | 2 ++
 5 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/include/uapi/linux/bpf.h b/include/uapi/linux/bpf.h
index 4cc342c8163a..d88261897f85 100644
--- a/include/uapi/linux/bpf.h
+++ b/include/uapi/linux/bpf.h
@@ -6919,6 +6919,7 @@ struct bpf_prog_info {
 	__u32 attach_btf_obj_id;
 	__u32 attach_btf_id;
 	__u32 owner_prog_id; /* the program that has the code, see struct bpf_prog_entry */
+	__u32 expected_attach_type;
 } __attribute__((aligned(8)));
 
 struct bpf_map_info {
diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 53b4d5c840fc..800e7548bdfa 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -5468,7 +5468,7 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 	u32 ulen, len;
 	int err;
 
-	len = offsetofend(struct bpf_prog_info, owner_prog_id);
+	len = offsetofend(struct bpf_prog_info, expected_attach_type);
 	err = bpf_check_uarg_tail_zero(USER_BPFPTR(uinfo), len, info_len);
 	if (err)
 		return err;
@@ -5479,6 +5479,7 @@ static int bpf_prog_get_info_by_fd(struct file *file,
 		return -EFAULT;
 
 	info.type = prog->type;
+	info.expected_attach_type = prog->expected_attach_type;
 	info.id = prog->aux->id;
 	info.load_time = prog->aux->load_time;
 	info.created_by_uid = from_kuid_munged(current_user_ns(),
diff --git a/tools/include/uapi/linux/bpf.h b/tools/include/uapi/linux/bpf.h
index 4cc342c8163a..d88261897f85 100644
--- a/tools/include/uapi/linux/bpf.h
+++ b/tools/include/uapi/linux/bpf.h
@@ -6919,6 +6919,7 @@ struct bpf_prog_info {
 	__u32 attach_btf_obj_id;
 	__u32 attach_btf_id;
 	__u32 owner_prog_id; /* the program that has the code, see struct bpf_prog_entry */
+	__u32 expected_attach_type;
 } __attribute__((aligned(8)));
 
 struct bpf_map_info {
diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c b/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
index 559e4aa5f56d..2b58c6fea011 100644
--- a/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
+++ b/tools/testing/selftests/bpf/prog_tests/bpf_attr_size.c
@@ -93,7 +93,7 @@ static void test_prog_info_tail_zero(void)
 		BPF_EXIT_INSN(),
 	};
 	struct bpf_prog_info_fake {
-		__u8 info[offsetofend(struct bpf_prog_info, owner_prog_id)];
+		__u8 info[offsetofend(struct bpf_prog_info, expected_attach_type)];
 		__u32 pad;
 	} info = {
 		.pad = 1,
diff --git a/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c b/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
index d2f2dcc0f2e1..648a38ce1f70 100644
--- a/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
+++ b/tools/testing/selftests/bpf/prog_tests/fexit_bpf2bpf.c
@@ -538,6 +538,8 @@ static void test_fentry_to_cgroup_bpf(void)
 		  "bpf_prog_get_info_by_fd");
 
 	ASSERT_EQ(info.btf_id, 0, "info.btf_id");
+	ASSERT_EQ(info.expected_attach_type, BPF_TRACE_FENTRY,
+		  "info.expected_attach_type");
 	ASSERT_EQ(info.attach_btf_id, btf_id, "info.attach_btf_id");
 	ASSERT_GT(info.attach_btf_obj_id, 0, "info.attach_btf_obj_id");
 
-- 
2.43.0

