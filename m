Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768830;
	b=ANfyc+EnmDqUX8W7FTDV/fvUjRroE7pHGH1/VcExvoEZQizpMiiVB8S5AZkEqlB5OKfd
	 9EOwiK54nPkV0vZ+3ZBu8Z9PP7cSoYCJvNYdrOpm8VnR3D78oHt0hGLNzVyeUr7qjKSkJ
	 jtLDvAOf+JIaUocm6SBSvocNm6u2a5qhV2JqMuD0LtvBQ3qWRMRou/fqJcfsxcs2HjJzT
	 7h7sz/uuXoPBYtA4FPzzxLEN/+k2+HIpDAox0goMOHEeIb3yht9UAjMdfUM/Hpy+AhFW7
	 3ywdurwgSLu3dRD5OEGveHoICRdvpOLRCXQ+vI+nr/87Kh6JKMCGcvQndZOefLpUpXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768830;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id;
	bh=/riDjKlX+lNNOyrmi66P3GH3ZsjylT05BievvUjo1l0=;
	b=e9+jeI4vne345WkKUQWIdF/PVRzgFhjG8wriaRJDJz9P/k2knvnX5XB2G+jbeWBS8mzE
	 U/zvzrKl5DYmIGvvwcEGyxTBuDO/lbY3XMt0jk2ayE4EWqlsDf847iXnuEWYBeEWjkFMe
	 VvPPLfrawSjyWKhZLpo2oVds/hVtrR92nLbvaKdRm2JLqQ74If0jaxaaUOVBBU+Shiyzz
	 Sp8TgxQrPRXZhIBBOa3IXdxlqOamhda6LqPPE3WvmfqYjxNKmqCWot2HB8gskhrpw2bVV
	 Vq3uyQBoYC7R9P52112AxQu40NShBAKKeoDHgi59N9eX5EQa32qWm+a3P2m0yCuA/8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4RLH8Zs;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F81606A325
	for <linux-api@vger.kernel.org>; Sun, 20 Dec 2026 12:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F81606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o4RLH8Zs
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f45440bab6so10398125ad.0
        for <linux-api@vger.kernel.org>; Sun, 20 Dec 2026 04:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768830; x=1798373630; darn=vger.kernel.org;
        h=message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/riDjKlX+lNNOyrmi66P3GH3ZsjylT05BievvUjo1l0=;
        b=o4RLH8Zs9SyOFSYAJF2F4IMh4+vuglYszmeqVnBtriDVEvEpUgemwJvcAaxs3vIRVB
         n3FYRYEEdlFtfUCt0Ow7iim2aTnU7z+JP7Y2se/uvbxV1+BG4qOUZYba6NZzrMmbZSpJ
         UYTMLrBms6yIWjrPZ0QCZ1ZK2jTAgH5q/geRUBVUuOtlQ9N8IDeXTNeIRzV2ALAFQJQM
         /OkXKU49d3ef0tuuGd39H9v2UGJ6lo6HRq9GJzg1RuIYnoVV/7JNlsayMfP5eet472gz
         QSDJ8wFSOVyHztbxIGVvzaOnxSdPh74kTTNAIAFw4nggf1MK4N9zY4cbIhjGCn9Js2V8
         /q8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768830; x=1798373630;
        h=message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/riDjKlX+lNNOyrmi66P3GH3ZsjylT05BievvUjo1l0=;
        b=JTWRsvQo/Rcma9XuFSyuLAZ17EG6F6MBZYE24H//yXzYUTgepu8oL82KgTcuylzaSp
         8vrpsmLfaalfb3fdWNAdLEcvsgb9I046a6FaOJ0BDOvedbulq+KN4adMpAaPBgKmR/pf
         uUNQbrTe5mbUse8iIvq/xO9tbb/mwkyvXyo7UyJGB9KxI4o1MBnsiC7/c88t4Z4BhdCV
         A9veSY1jkrbjXbUjsuuYmlpM2T2Fvh5sUJPV9tigc5t4xRXda67ZABoBTLxxwEjyCcFE
         QcunZiqL72l82WPVMOK6xcjzSHcj7L01ugofqhaWvvmri9YTUfm2iSlFmYDz8AaBTbLJ
         uSfw==
X-Forwarded-Encrypted: i=1; AL+hErGotWd2fQlogm3ljZ1Gax/l/0384KbCIs3AmNlwpqmqRCgJ0u2Q7HxIp7QgRgWFn4DBbKJ7v3jqelk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFa0j/tkplJeDOwMS3uOEooFGUL4TFUEjg+x52c8QqA2/MNY/Ks
	sCklQJV88EvhYyjKRS3Yen0Jov1SCLYZJPUdnQ248bIY39OsBbiTfeAFh+Y0y9ZlnPNpiYGj
X-Gm-Gg: AZFdTZftgWn9YTjvRWBe2gov+FBQlH8wY0DxwuS+bLyCc5kd2IvDx2mVKuadce99a7t
	96TJMwOlcQAjaktZyrhe8AHG9Tko7QJs5x+GSbn93OCXvf86AFeyWqGagqga1LvNNw74uNMAZAJ
	8raS7Im4MoraDBNPWH0ctWhMw3AsXUMulveTSYQmj/Wq1RUqwMXh1G2vRJfWn0k2lR7ftC7WqIK
	Rva3Aan+YtTa89wFC9GCLpet641a8CEs8RZjCIPTXzzBbsN6gDMBcnl3ypFME7XnkuJwq/krO8t
	ulYs5elhST62zq2S2JIfPsBjGbDXLpviKO+L/MGqRfPW8VpD9xWP2eCGNKUAJO/5rcF05b2ZmLH
	tFrdeQqd9/wvuhs2x6GKBN1T+rl84A0FQ9KMS/p9Awlrcvm7xfYyOFyatRZA4c1c0n4EpHF///H
	shZQhyGNcjEP9TEOo/RpRlxOimHFCzkVBWN/tgEvjU2v4Yq+iMFj8euqU1MOSAhFE57k5oeAVup
	Bsysl81HSrOFiNgbz/plSqoBkVFLkJ/1JlgLvnPGVU0zaK1TtwsaZwxIpPjS6Q1cnzjI8y5ujZe
	JhbvDSfdElXNFDywR742fUEPGajj7ENtBKZrXHhAsCkAS+zpvtwsTmvi2na2qaSnuFI0oxbKX1q
	uHwqHe3YAt066NwHNoRPaN/7NLD5kZAe2bNw3t834Uz2C+UOd03vRzP2SgEK0oC2CHTpG
X-Received: by 2002:a17:902:d503:b0:2f0:20cc:32fd with SMTP id d9443c01a7336-2f58d0ffa51mr34343545ad.51.1797768829587;
        Sun, 20 Dec 2026 04:13:49 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7afsm24724275ad.35.2026.12.20.04.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:13:49 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>,
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
Subject: [RFC PATCH v3 0/2] io_uring/net: expose sockaddr filter context for
 send and BIND
Date: Sun, 20 Dec 2026 04:13:26 -0800
Message-Id: <179776880693.62062.447167484027149051@gmail.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list

Hi everyone,

Thanks to Jens for the feedback on v2.

This is v3 of the RFC. The cBPF admission filters expose a sockaddr
context for CONNECT, open_how for OPENAT/OPENAT2, and socket creation
fields for SOCKET. The send opcodes and BIND can carry a sockaddr that
filters cannot see.

v1 exposed the SENDMSG/SENDMSG_ZC destination and BIND local address by
reusing the CONNECT layout. Review identified that omitted msg_name and
an explicit AF_UNSPEC sockaddr both produced an all-zero context, that
some protocols interpret the sockaddr family differently, and that SEND
and SEND_ZC also carry a destination via sqe->addr2/addr_len.

v2 added an extended sockaddr context with ADDR_PRESENT, but also looked
up the socket family to derive an effective family. That lookup ran at
submit time while the request file is assigned later at issue time, so
linked SQEs or fd replacement could make the filter and the operation
see different sockets. Protocol-specific family guesses could also fail
open, for example IPv6 UDP vs L2TPv6 AF_UNSPEC or dual-stack SCTP BIND.

v3 drops the socket lookup entirely. The context describes only what
the request supplied:

- family is the sockaddr family supplied by the user (zero-extended),
  not an inferred socket or protocol family;
- flags carries IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT and is set whenever
  addr_len > 0, including addr_len == 1;
- addr_len records the length of the sockaddr copy used by the request,
  at most 128 bytes;
- port and address are populated only for AF_INET (when addr_len covers
  sockaddr_in) and AF_INET6 (when addr_len covers the 24 bytes through
  sin6_addr), and are zero otherwise.

This keeps an explicit AF_UNSPEC destination distinct from an omitted
one. Because AF_UNSPEC can still carry an address that a protocol
interprets (for example IPv4 bind or L2TPv6 send), filters must reject
families and layouts they do not understand instead of treating zero
port/address as a wildcard or connected send. The UAPI comment documents
this; BIND has no valid address-less form, so filters should reject
requests with ADDR_PRESENT clear and still reject AF_UNSPEC/unknown
families when it is set.

The context covers all four send opcodes (SEND, SEND_ZC, SENDMSG,
SENDMSG_ZC) and BIND. CONNECT and the size/layout of the existing
io_uring_bpf_ctx fields are unchanged.

Known limitations: non-INET families are family-only; AF_UNIX paths and
similar data are not exposed (unchanged from CONNECT). Because the
context describes only the request-supplied sockaddr, filters cannot
restrict SEND, SEND_ZC, SENDMSG, SENDMSG_ZC or BIND by the target
socket's actual family, type or protocol; SOCKET opcode filters can
restrict socket creation fields.

The changes were tested in QEMU with updated local liburing tests
covering SEND, SEND_ZC, SENDMSG, SENDMSG_ZC and BIND, including
explicit AF_UNSPEC handling and short/long addr_len boundaries. The
liburing patches are not included in this series.

AI assistance: an AI coding assistant was used to analyze the v1/v2 RFC
and the review feedback; the changes were modified and validated
manually.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
Zixin Wang (2):
      io_uring/net: add send sockaddr filter context
      io_uring/net: allow filtering on BIND address

 include/uapi/linux/io_uring/bpf_filter.h | 56 +++++++++++++++++++++++++++
 io_uring/net.c                           | 66 ++++++++++++++++++++++++++++++++
 io_uring/net.h                           | 12 ++++++
 io_uring/opdef.c                         | 10 +++++
 4 files changed, 144 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
