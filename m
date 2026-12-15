Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332703;
	b=hHpYcElKYW5N7IRNLBG0SBEYHWW5PcZprzCp7yyh0SPlpDG76DbOJde5y8eYDstNHKyE
	 hmMKJs253RkW/yaMWgbFi++V5jvKh0dLByPDdexBjpyvWt6kILV1S0yyHDaLSxunQ+rqc
	 yWxh6Ya6Imu0afdpaxtLHRV0CgizfS7KYlW6Kh+/3Abv9DibN7Ipqt4HTKrEYqHTqCudv
	 ylYz7/ec9JT+jsYXzkU7CMzFtDXmzgJv/CcOF+ApGoDtTvgq7N/T92Zl62q9QiXDguEiG
	 erdJPmDlj8kJ/BtEjUvcZGwu8ZCBQ4Xdfydz73LqtBOTmxWM1ZI7Lzkj4EiajGNZLJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332703;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
	b=vUqvH8NfzG20NwElyT/CipEYgQC5WcYVAlt6w3dIoggPI9jiWsjp1AUxvG43EZHxJ9P6
	 HVovT94Hgx2dnCWnzMlFihD4pbRFt6QbCDXnC+2pvaE4ZuFbvJSyWmgP4dhu/pV2zChmA
	 NQSZkueMJWBP5GkXeOHNXAohdq+7T/8wUtZSSnaYB1wVkDC+SFM7W1Y4as7GYcpF3LKVO
	 g/nnz7T7fg2Dex+AJcFP4soHsDkciXYBVImUJPoC0vFAJkLoLcJv//n2zR6Yr4J02uSxx
	 8Nt+anAR0PVejxo1Ws6ni3iuITeAYZGso7SvL0tQYqVMzF87Va01JhMM1aY12UJpqMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YevAFfqY;
	arc=none smtp.remote-ip=74.125.229.139
Received: from mail-dl2-f11.google.com (mail-dl2-f11.google.com [74.125.229.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CE7606A32E
	for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 11:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CE7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YevAFfqY
Received: by mail-dl2-f11.google.com with SMTP id a92af1059eb24-1b5e3f5d364so66008c88.0
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 03:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332701; x=1797937501; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
        b=YevAFfqYNLEBjOcK4YvydpvkuoYh50DaroVZIT4VcMsdHVVilI/PhpZA2d+QozSb1l
         nvRwvuInrDBIiFn73DC2tWUU9Y63Ty0cCpDkKWjVxT6ElIAKaR+VQQs9J32bAOgUV3a4
         ZOEJLX1BTQjbMtvvNkJ6urPuOaAdEK4z3Ch2k6DA8DVn1TQt4DHNIj38VpY3ggPB7xVd
         rONTWJalWohz+3t/zLH7zHynNt9TuyN2JKGhEwZyan+zpt3YBxHrFqxn6euVOJYkG0Qx
         GThHorOK1IEWW+cz+GZEx6vrf+BFPFeyAeBEBjTpK1nAuVVvS0qv66jmFIgHOIjuw7dS
         pvqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332701; x=1797937501;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M3X3h4Dm0cTDJuQYn4cMA3Mz2AReBPcl58y97hma72w=;
        b=0QopTsXa1r9N4l+tvR985/TtUgD9HkBvz3lx7KOC4YuLk/YNMixK5PQHjE0cJpOORs
         gDBX5O712O5SOk/nqPhTIMSkFPRf2UXD0G/c/znEUsvj+60vbE2aJJYQ/Gn726yG/CTz
         MDIkdcu2bddC8yxG55AX7Odb5cZzBCUZkZ6aR2vj4+v/AKpDLjnUTuBD/9LfDOobro/G
         JW07suKTL6idgXRPf9+yM0lqhpGGS1dfSXBCneGi5YZtEfuhvPPOC/oct10PVljIaGrl
         vaizgUIB+RxYpOn6sGuKfQsXc37rffpE97R5G8UPy4NpXOyn7vRelPm7h12hvOhEydoq
         tbTA==
X-Forwarded-Encrypted: i=1; AL+hErH06+UV5KvR5KBdYa3yo+THgGm8a6B6VPVY+T3hv2h1+CasWCGE00d42Ny2n8l1cQ8baDbWLUVrwkY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPYh8zDJgmon/OLhLX34x93ELeminM7GzpDnAyLAQ9F+Rm4ED9
	08cz2dXTmexOXPtk3ojgejqjIxMmM8rfgbEWj5DkTfn1yZPU19T+qXShQ092JCxw4DoNmHIQw+I
	=
X-Gm-Gg: AZFdTZd2kSRJcXQmOZvxqO/yaOsT6dg23hCR9Qn8r2yRcicG4BEyk+Nv2tl9zaXn2Ta
	gbaQGr2xVQthwtMewG1N0g3GeWbMCuRu7G43r57Gk/rUYxUj0o6v+qUuR12SKEzXCFTik6g1KxS
	IiVWux5Hs4dpb15fMxr6RxaIYHuJaAtjmOW4b3HTOMB9CZN8rQqaw+vq8zw7NMMod93gufKZM39
	QsMk3aBuqPQy13oH544dNSfpUFOJ75N5hPsN6fLd6907VKRZOor0e49oRT0qkFNVzKYqSpTvXFp
	wlbydF62lKKR7PLlIaziu306AgOTqZjHosxFiPeg0UsaA02uBobdNGLZtp5rQOo2MLkBFYN+3FB
	n/fYn8Jt2O8jIVbPxd+T0Of1K35jEpV32euwQm/kCyfpIyhCvg/qiBzvrCnWpXetBXRiaeKzGyd
	FLD5oOJffJZzrt9Z3P08t72WFzVWKozEE4+DePC7pu1tgHdyXPVsZ+WvIZqYzpQJzCWDOVy0CRA
	3LrBnYODd2RNCKEMbFDNouw2mlRCLDWtIOoh6qKnlBGSJk7FUK7Dm77WKuyOysk9Ll2/zoVY/qC
	kJgbB+rEzWY7rOr4zKm+tz4HKIVCNihbqgnoS9eZiFWdDQdUmPshK9x9UiDNFh1jj4R/FLcLIWp
	S9PnEoGPCrA==
X-Received: by 2002:a05:7023:a4c:b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1b62693a184mr6752523c88.29.1797332701361;
        Tue, 15 Dec 2026 03:05:01 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.04.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:00 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Subject: [RFC PATCH 0/3] io_uring/net: expose sockaddr filter context for
 SENDMSG and BIND
Date: Tue, 15 Dec 2026 03:03:55 -0800
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6Xs2YUkRAVvUhCPUryJB5Ns4gqmk
 m1FKP13Uz3Oe8xMIFSYBHbNBIXeLNznCnrVgL/fciLkUBmMMhtttEVnkXscC+eEQjk8JaHjHFC
 Z6KNdq61zBFV/FYr8+aUv0B3aZTvtz+0Rrv9XRvcgPyx1mOcv65SAW4oAAAA=
X-Change-ID: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

Hi,

This is an RFC. The cBPF admission filters currently expose a sockaddr
context for CONNECT and open_how for OPENAT/OPENAT2, plus socket
creation fields for SOCKET. Two opcodes that carry a sockaddr are still
invisible to filters: SENDMSG/SENDMSG_ZC can pass a destination via
msg_name, and BIND passes the local address.

That means a policy that constrains CONNECT destinations can be bypassed
by using SENDMSG on an unconnected socket, and BIND cannot be filtered
by local address at all. The RFC patches extend the existing filter
context to those opcodes.

Design points I'd like feedback on:

1. Reuse the CONNECT sockaddr layout via a shared
   struct io_uring_bpf_sockaddr and add sendmsg/bind union members. The
   layout and size of struct io_uring_bpf_ctx are unchanged. Is this
   UAPI shape acceptable?
2. SENDMSG with no msg_name leaves the context zeroed, since the
   destination is the socket's already connected peer and is not part of
   the request. Is that the behavior you'd expect from a filter?
3. Should BIND be part of this series, or kept separate?
4. Longer term, is extending per-opcode context the right direction, or
   would you prefer a different model for opcodes whose arguments cannot
   be safely or sufficiently exposed (e.g., paths, uring_cmd)?

Known limitation: like CONNECT today, non-INET families are family-only;
AF_UNIX paths and similar data are not exposed.

The patches are RFC/POC and not intended for merge as-is. I have
liburing tests prototyped (SENDMSG destination allowed/denied, no
msg_name, SENDMSG_ZC denial, BIND explicit port vs port 0) that ran
against a patched 7.4-rc5 kernel in QEMU. I will post them with the
formal series once the direction is agreed.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
Zixin Wang (3):
      io_uring/net: add shared sockaddr filter context
      io_uring/net: allow filtering on SENDMSG destination
      io_uring/net: allow filtering on BIND address

 include/uapi/linux/io_uring/bpf_filter.h | 41 +++++++++++++--------
 io_uring/net.c                           | 61 +++++++++++++++++++++++---------
 io_uring/net.h                           | 12 +++++++
 io_uring/opdef.c                         |  6 ++++
 4 files changed, 90 insertions(+), 30 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe

Best regards,
--  
Zixin Wang <w1355457260@gmail.com>

