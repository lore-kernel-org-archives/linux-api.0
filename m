Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705124;
	b=s45mUZ5ApxQockbsfC1xu7AnwIQYNIqXdlqKsPlvFel5IhNYrhXf2nSQqrI/n4XVcOSE
	 wiiuDfkbLVAE//MILqLJwX57wB0JSjhO6yPvOkN7wAC0XPVZJ69rq/5S0LEe4pBpKREN8
	 OmoWEn1MUvOrZMN4RfRArl248UjsWx0q7aXiW4/TJNbMD0FFKQ2BjRCM+44kwsygJhIgt
	 0BSpF/iWKzv0cSk7DdDCxcN5hNDGh47BqjG6vRQ2z7Nk6GiRMRwKvNf34vUih0ImoXu6S
	 45mZsNcB9apyfyJ53SQ02cnYsIo4t3zxUDX4NPtq4UOrbQqae8Lbf8KqG3bbvFE0juw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kdcOdWpmBsWUb6EMW6NCH7cSbr8R4nubujLjZ4f/Dws=;
	b=AWlDC0i1cqQPA9qm0D2a6nN+jhX6naQStxa2MfG8nuYOOUSqEI/PaDSNZXSmmZd6jwMu
	 irzyLuJ2dQEq1Fxx7ktzFNR2YGdbLh+L3tqZgRP0Wt4dCXsF9kZ0JdPQu1kAnVIpCiaI8
	 dlNid2W3+B5COTRbl2/8wZYAZA7/5KpQBx8lklVkF/Oa3leGW4JzNt4axNxMtDfzyLbbd
	 0lLq6+6bzPY9LH2OpOpoT+QNnt87ZHxxhFi3fywVZYuBArk95BJQ7d3sBX0FzBfgS5+qv
	 r7dV1ohUS0+Yi/ZxY3WhROaMp8OQH3kw9n0Z0cVLyyCJu1XmA2kRSSR7neIdMv2VoPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS+Fdcw;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1DB4606A32F
	for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 18:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1DB4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS+Fdcw
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f037bc348dso21940405ad.0
        for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 10:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797705123; x=1798309923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdcOdWpmBsWUb6EMW6NCH7cSbr8R4nubujLjZ4f/Dws=;
        b=wvS+Fdcw8/M8ONHBSV2gxALM4+cgnlV7YYi72jsfeM/kkQhy0Ilv5kOLOfMvPf+jF2
         EX1ElROq8NiTGEtFup9x9Bv6hgOyEi0I4JVT9SV3dX3yjXjPpEYp0oS1J/ogiDD0MO2l
         tA/ZVBuwUakzxO5EpdtDZW29oKgJONjiZbPWDwNJAcYzFzZDdlE1w63Wkp3lEeZj9Mkh
         qvz8A6CbtRZAh/2v1BOCl7+CT4xSt8bx6rxOFIXjDcXN5zXxnyX4to5V15FUaF2bOrg/
         /DrBwr4S89/WXG+cXOfhsLmP1FjErA58uLSUW7z7LF76c07btmiczCEeHA9FLfmyqU78
         PBxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705123; x=1798309923;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kdcOdWpmBsWUb6EMW6NCH7cSbr8R4nubujLjZ4f/Dws=;
        b=L1S6xv5Hw2NTQUn/hFR8uNeJ6ggqS72Trf73c5Kne8KeXW+A7wdxVUK8Sp/tcqwC0y
         20Dn6hzhIEv2ojOyGM2ZaJimj/dxdM7AtKThPYBB6xS0GZhT35ZFjFgz3RWZe0WzxX7b
         SPz1Bl7v/LEz/zvYLnZVJPCd9G8XxCGuoK0E+7DmW8ON6pwjq+UJhnrRjv4bpRXCb8YR
         ICw5t158X0OIEMpMbMIT9BIWXVcNpDdsQJU599LFJ6AD09h5GYdMc4hxoKrId/SDY38M
         zR5u+KC4ga1pn+wi5yLvwfgzF/xz/yqN7Xlv4EBgZ7imRDydo9ZUgCSfHUFgiPUfJvt+
         Qilg==
X-Forwarded-Encrypted: i=1; AL+hErHgewWOqQd6lbA09X8W8xWjbwRkLnNnd5JS/v28wgte0IRJ/ONG+KUgUxDuPMhhe68QX/Zf7GKzjp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmBouEqVpraPzHCQiYOWEuoVaeqpS4uVe8bNgcSldmK+UrrUbE
	6sBdl2clhocxv01shRau1sv1lCZu8Gwcq1/zkVwfLyd8yWUQO6frUlYz
X-Gm-Gg: AZFdTZfvuizZLWXzkRl4DVPfKb75sWaoFbm6RUTX5ohJluFwUO+5nmyyLbQRNeW9Mnr
	K4Q+gXazE4XuNa2YDmT6MU/ZB3EPwT8peK8nqL/1Br6V61IaKa0jQtHbv+QgwXciKpCOkgn9N3Z
	q7lbHVc/pRI5cOkaT5furzJZBH5F74PczlNsbsenEwmt0c1I15iUtFn/zgz+gqhV5Kpc7YjB9RS
	IGS3yoPPJodj3VIbS1HCsSsvVTQvwtG6SH+XBUrsc3oN+nQLben3kTPrU1uvRj8GpM2SRlYb5C9
	JBqF9muqIn+OVHMa2xf3AP2cMynZyq8lt9pdDHYhjoY3qurSmmYaxjFnpD0Hc8/GilrCB1OJ7I6
	zw9QzOCAYIBB8KfdkeuEwJO9kbUZNKpTSV1FeizXumIqsa6vuPnGsbwz28vzTJvS0yDUF4ZF5cm
	9usDzqzjLXYDDeyUligRSXrv5uFQEhNcN6dNDN1izdy3Np214Dqx9cD5gNTtO5fXtX6qZmZVwYl
	soPvgYpcxwBDHQT9F/LkmyfQiTL/i08K3WM3VUsV030LrkeMWjOhj3UsnA8wRtxysNNWgS5EoeR
	SMj00qQJNMiacCeyNo2hZBoxG2BMYYN4eRpvOBgVEdnB0VsyiSq+HrYyq+M1Ra/JRox113c8sA=
	=
X-Received: by 2002:a17:90b:2d84:b0:3b9:5a39:fd2b with SMTP id 98e67ed59e1d1-3b9b34b854amr1807450a91.9.1797705122802;
        Sat, 19 Dec 2026 10:32:02 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9bd24664csm1524579a91.2.2026.12.19.10.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:32:02 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org
Cc: lizhi.hou@amd.com,
	dri-devel@lists.freedesktop.org,
	linux-api@vger.kernel.org,
	Daksh Sahni <swizzguy76@gmail.com>
Subject: [PATCH v2 3/3] accel/ivpu: Reject imported BOs as preemption buffers
Date: Sun, 20 Dec 2026 00:00:15 +0530
Message-ID: <20261219183015.155097-4-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219183015.155097-1-swizzguy76@gmail.com>
References: <20261219183015.155097-1-swizzguy76@gmail.com>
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

DRM_IOCTL_IVPU_CMDQ_SUBMIT requires a user-supplied preemption buffer
to be non-mappable and enforces it by checking DRM_IVPU_BO_MAPPABLE.
Imported BOs never carry the flag, yet they stay CPU accessible: a
dma-buf from another driver is mapped through its exporter, and a BO
from DRM_IOCTL_IVPU_BO_CREATE_FROM_USERPTR is backed by the caller's
own memory. Both pass the check.

Reject imported BOs, which include userptr BOs, as preemption buffers
so that the documented requirement holds for every BO type.

Fixes: 0bf37f45d5c4 ("accel/ivpu: Add support for user-managed preemption buffer")
Signed-off-by: Daksh Sahni <swizzguy76@gmail.com>
---
 drivers/accel/ivpu/ivpu_job.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/accel/ivpu/ivpu_job.c b/drivers/accel/ivpu/ivpu_job.c
index 3d1ba1aa7eea..8a866a5b9860 100644
--- a/drivers/accel/ivpu/ivpu_job.c
+++ b/drivers/accel/ivpu/ivpu_job.c
@@ -874,6 +874,11 @@ ivpu_job_prepare_bos_for_submit(struct drm_file *file, struct ivpu_job *job, u32
 			ivpu_dbg(vdev, IOCTL, "Preemption buffer cannot be mappable\n");
 			return -EINVAL;
 		}
+		/* Imported and userptr BOs stay CPU accessible regardless of BO flags */
+		if (drm_gem_is_imported(&preempt_bo->base.base)) {
+			ivpu_dbg(vdev, IOCTL, "Preemption buffer cannot be imported\n");
+			return -EINVAL;
+		}
 		job->primary_preempt_buf = preempt_bo;
 	}
 
-- 
2.53.0

