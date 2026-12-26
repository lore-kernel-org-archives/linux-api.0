Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798267270;
	b=becRmB40BA7zGIpqZ/3eXXs/hyGsfHeGfnNhLlK4DZsDnt/hdbO+pjKDKJO23hkS0+js
	 Kp7l29n8DdImeXVIy7gOKv2p0CJo3ih6hdl65o1iXURhJPxztaowt0ZP9PbnJ4d+OBH2x
	 GiYidr+OIaOR56kmMZNfUDetMBLao1WKXqhuvxrbIujuJKhCziwi46XgR2oTKHWdFSee6
	 aSHqjcM85ljTvH9Sochy8LKUXvYgtfWJXybONisWEf0tt8i21jRkeLddLBebv+ziO99+L
	 HNALzOlNmsqnyx4qPo+k1jn/SPOwlus/pY+ZMalQ3jA6szf1Mlk/drx3EoAHFInNF/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798267270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
	b=t56vereYuU0NJ3in4Td7LuxEAZ6H8No4jTQlSn/P7Jz7lLNjgK8bxxEK3OZ5P7SM5ssc
	 Piu5TZF4e6DKtfzUjOJ8IbtGAZjm9cRJMKdfpwyEGR2I38WCc23RmE5aViInErAL4KkYp
	 okUjTcYaJF+KAKY8z+x3sB4rN71R8dTfMHuu+GQcLLQiDm9pG8UderqvFGNmwd3UzCUHy
	 UeGKM89JYkHIWZFPatMS0sQJjgWZLcFYlgOW6p2iBEoanmkbIReehWZ+NbnnfVTm0O6mf
	 KXz3Kr1eNIHtWYCn6ahjVRHsfqmlGQsp8OQVy8taNX8uSWzN1jDsOrAWRG/+N3ezKZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CCBD606A322
	for <linux-api@vger.kernel.org>; Sat, 26 Dec 2026 06:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CCBD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UFNUtM+t
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so15791475ad.1
        for <linux-api@vger.kernel.org>; Fri, 25 Dec 2026 22:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798267270; x=1798872070; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=UFNUtM+twTTAYynOrCxukAwb1JeB36DHav6O6whHDhDN8TxH8XlUGYeFmZdfFfct97
         jppJg12HGu7wkrWqueUYk1AESd7sMUVk0eDwdWQ/zSLIdh2GvyuGaHLp/LlHdEYXtG0/
         L70ef3HcerGgADWaNjDf2FbcbsSajdD99EYeHg60a/1jSJ+8bu9kU21rGjGZaqx+82Jd
         dED4X/V70S6f2S1Y2M0prHSQnQtTM/QqMByhgcrLxG4D+gHTaUrWQzWbXRzUD7vPHAXK
         W2BwbCd1IiX5vjv6TH+p8SieTV8j+pMdQ0DMyiLwLmg+TbK9P0lUJOUPWiZpga22xu6w
         7/Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798267270; x=1798872070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jMKTEo4/g9sER63xssJ9WUowv+dGWR+AWRcTFbSa0G8=;
        b=REYWYutjtnfgIDceErcR8jfqa6opLh2uFKOeLRi+wh4jbClpwuQJDOpGPeFzqU+JMn
         IUB0kkmCHz3j3xh/mWCc3TG93b9AeqBBW3uDiN389pNGWzP3gK3JujUbktmWMchUBgVm
         KO7WJ3qK34Hip5AEDt4PCgxEtyLr2BhSIFmkbHy3lBuTUu0PeMZC7AldfBjSNkGq+LzB
         o1PFmwu86oilHreA47kiVcZY4yKrXV15l7a0fcKRTkGJmbY31iwQUFsKug4yR/yg3anv
         m9It9bTS8u3KqdDeoCrvmghrYH1G728ueow48LToJh6gRi7tId44PkI3QAojYq4UbkNZ
         SdBg==
X-Forwarded-Encrypted: i=1; AL+hErEr2RLPZeNu+d+EqJlXVnJbMCO9mW8dxHoJ/WI1NODhMVXUs/ZIN2+fTwY7bF7eaAU6sQLsCL+bXik=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPNUJqE1zMqdb1YKh62MdE5aJAwpXhy2J8qJQUYXmDckMP/tRO
	WkKB567XFe/2xgqA4bus0KqYZIJXTWyd2D3KLGtZKBHoGz0UP6uUWzuU
X-Gm-Gg: AZFdTZcLks9Wy0yCAboqpWpYTyWn0pht83HrALBEhWot7d/oxdK/io9Ia40aMK0m4Yt
	Fx6dYad1r/MMdif5VsXh8qLRSWrmtHtbD278GNa6Za8IRibbpmr80TeyQ4WWYVwuEteo/SN78Tu
	tjo6HkJYR0AMFkBp9EOiOyTpy+I4iksPra0Rcp0MEfhbYT7sCtTsXy0onuaQlwqob0dNW4+0osY
	rCSHe07giHA0Zaol6jbengbzl+D+3tZnsyq+TmK4uJeZ0lyaYuakvf11MtoA3YCmEP89e9s+YDh
	GXmQM77Uev6ubeiOXi8f3gX3jTniS/+xTxkUsAYk9ZHACo69LptD+PqnE4cEQmk8x5cLSISqyYU
	6xN9k80FySZ9j1dwfSCTx2GkR4Q1TG6i05/iQv2AfWALgOIj8MTi/J/MeeWhuoDq+5tr2WaKh6F
	573P5/fNElNPmAbaUKbbT08HF2g8py/e9zrH7yA5ieAf+LXVttixQdudlUBqtX7mHnqORA+GsgY
	j7ZmBcvnHOo8O8HSr/bnKvGJbAREWJ+4FosYBlf8RHxq503Ti2o6b7WKGaS5rPegdPb9MmwVLON
	JiSQzWTbm2kRCFq2B1pQpALeeoHJL1OU1A2F8N1OJ4S6RfAztpTK/IRDHbturBd1a3nTWfP/eba
	QHhbgoGs/0F62dtg5WrZh
X-Received: by 2002:a17:903:32c3:b0:2f5:a1c5:bdf5 with SMTP id d9443c01a7336-2f76549dc4fmr102820555ad.2.1798267269255;
        Fri, 25 Dec 2026 22:41:09 -0800 (PST)
Received: from zhenzhongw-System-Product-Name.tail07b66e.ts.net ([188.253.121.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7b3cb9493sm40953315ad.27.2026.12.25.22.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 22:41:08 -0800 (PST)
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
Subject: [PATCH bpf-next 2/2] bpftool: Show the expected attach type in prog show
Date: Sat, 26 Dec 2026 14:38:47 +0800
Message-ID: <20261226063847.400359-3-jt26wzz@gmail.com>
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

Include expected_attach_type in both plain and JSON output. Omit the
field when the attach type is unspecified or the field holds a
struct_ops member index.

Signed-off-by: Zhenzhong Wu <jt26wzz@gmail.com>
---
 tools/bpf/bpftool/prog.c | 43 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 39 insertions(+), 4 deletions(-)

diff --git a/tools/bpf/bpftool/prog.c b/tools/bpf/bpftool/prog.c
index 1d048f194ba0..eae005fc864f 100644
--- a/tools/bpf/bpftool/prog.c
+++ b/tools/bpf/bpftool/prog.c
@@ -443,7 +443,32 @@ static void print_prog_header_json(struct bpf_prog_info *info, int fd)
 		jsonw_uint_field(json_wtr, "recursion_misses", info->recursion_misses);
 }
 
-static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
+static void show_expected_attach_type(const struct bpf_prog_info *info)
+{
+	__u32 type = info->expected_attach_type;
+	const char *name;
+
+	/* struct_ops stores a member index in expected_attach_type. */
+	if (info->type == BPF_PROG_TYPE_STRUCT_OPS)
+		return;
+	if (!type && info->type != BPF_PROG_TYPE_CGROUP_SKB)
+		return;
+
+	name = libbpf_bpf_attach_type_str(type);
+	if (json_output) {
+		if (name)
+			jsonw_string_field(json_wtr, "expected_attach_type", name);
+		else
+			jsonw_uint_field(json_wtr, "expected_attach_type", type);
+	} else if (name) {
+		printf("\n\texpected_attach_type %s", name);
+	} else {
+		printf("\n\texpected_attach_type %u", type);
+	}
+}
+
+static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned,
+			    bool has_attach_type)
 {
 	char *memlock;
 
@@ -483,6 +508,9 @@ static void print_prog_json(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		jsonw_int_field(json_wtr, "btf_id", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		jsonw_uint_field(json_wtr, "owner_prog_id", info->owner_prog_id);
 
@@ -532,7 +560,8 @@ static void print_prog_header_plain(struct bpf_prog_info *info, int fd)
 	printf("\n");
 }
 
-static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
+static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned,
+			     bool has_attach_type)
 {
 	char *memlock;
 
@@ -575,6 +604,9 @@ static void print_prog_plain(struct bpf_prog_info *info, int fd, bool orphaned)
 	if (info->btf_id)
 		printf("\n\tbtf_id %u", info->btf_id);
 
+	if (has_attach_type)
+		show_expected_attach_type(info);
+
 	if (info->owner_prog_id)
 		printf("\n\towner_prog_id %u", info->owner_prog_id);
 
@@ -589,6 +621,7 @@ static int show_prog(int fd)
 {
 	struct bpf_prog_info info = {};
 	__u32 len = sizeof(info);
+	bool has_attach_type;
 	int err;
 
 	err = bpf_prog_get_info_by_fd(fd, &info, &len);
@@ -597,10 +630,12 @@ static int show_prog(int fd)
 		return -1;
 	}
 
+	has_attach_type = !err &&
+		len >= offsetofend(struct bpf_prog_info, expected_attach_type);
 	if (json_output)
-		print_prog_json(&info, fd, err == -ENODEV);
+		print_prog_json(&info, fd, err == -ENODEV, has_attach_type);
 	else
-		print_prog_plain(&info, fd, err == -ENODEV);
+		print_prog_plain(&info, fd, err == -ENODEV, has_attach_type);
 
 	return 0;
 }
-- 
2.43.0

