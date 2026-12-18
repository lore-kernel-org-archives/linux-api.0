Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592824;
	b=bu26iaxnVu2OlTZ1HajOSi0ri+ermL9Swzoi/+08Pwtcx9st1fbq2qF3CGbVq+DPt47J
	 T2RndNTdx5bLe+jnP8kq4RG43bahuxqhjiCqW7obSyfzt+YPX+Jg5yhnrnuW17cYezWvf
	 d0L6jH+iaSanswWnZWmtY6vNKk6XTpNESHpsn/E3jpxZPXfgLwhWUScBnnerMae58FahW
	 UT/lycnTxT444PvG+76SYbRWqUeitg327vhKqqxdwwQ3iWxm5fshaFKNnbqqyJQ4QCKr7
	 dvEdZQNp7FvUhUArxO2hAHr589YIJoTmQDXi2IQENftkPL1tseVOiFbVeUvC+6/vu+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lcSTg9pamwIawvAGLXg50PCQhAZB85VsF3xms/HMHfA=;
	b=dobU8NnhXM1c3E6K+n9bMABo9nzdAmkBf/QYn+SQ5M9h1hfQZ19BDVU825IWJi4tdZ5K
	 ptGTq5B1QgfXwRnTSeOs4PMWLFVi/OGuE4cuUyILRhYQdz3eMqE/cIXqhGNztwT2jhZa3
	 KUhpPVD3t5AqZTO/nPYxmyTHaMXXJMUbjXypSB/q2/w3VG+MHGW2vsYa0uql9TFhxfNCN
	 zrwxjBEGZxGx+bHOIPcy3ESqHKDFhiMCo8WHpEJbWX3ODMMwNouT6bfYUiOOP5IdJh2H+
	 L3NGuXoFWofrHpui2Q+nAYtoi4u5ViSkMLzCe4c72DFLIx0TvOCeDXpn72dprwfQ/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7405kzK;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68580606A32F
	for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 11:20:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68580606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g7405kzK
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1b5b37994deso14456c88.1
        for <linux-api@vger.kernel.org>; Fri, 18 Dec 2026 03:20:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592823; x=1798197623; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lcSTg9pamwIawvAGLXg50PCQhAZB85VsF3xms/HMHfA=;
        b=g7405kzKsYietK3fV4HllMDAOzxZxGmzp2jd0ZjdsbGlepQcSnXlHu5UeJ5y+UdYvN
         oKPNBt3E/ezWT2uipRY+5BOiNeEJGXJwl/2dxHjcMSoXtEl5bwDpWZVy4wNjD2NlRMpa
         L7hW+PLaynX6J79k7zC1RCqLDYQ/HjVVmBfqzEE80p56bzph76Ou91Jp+VvYQ2UvyJS5
         3pzCMscAbsEPTnTsghhQn/jQ6w9G2Vmm80xUblcXP7TK7FWcjfzT06zLSfhdcO4xhoom
         EOq1PO+ukI+d8IvGpyjg89wNZd2UZVTIGSikNQfT1fye8pDmAJSnA34xrxVCEDbcw1UI
         mD7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592823; x=1798197623;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lcSTg9pamwIawvAGLXg50PCQhAZB85VsF3xms/HMHfA=;
        b=zp8S0BaKYHbuzTz16T0Rs5eJzd6YccQqff984urMrlw/+nFalxT031I/ml/nwQ1+Vi
         qVuJLSMJwLMrcmaVDkFK+yn3+dLr+GnQR4VYXIEoYOIM550VWRkvneP9gnmo2cWoF5to
         j1nDkRoNN8YfeJ6oySTxzf9exZJIv46VqFDVJOpu4V3p4q2DGimBJeHr538ifvxSOp6u
         iqVrOFl5hXeZeHqpCySVfj7l92eKUafaMlFIOZ4vOhwud3kOPzRVYCbTXdkHM4TwYcZ4
         aMmMH4I4a3c0hDEZ0J6D0fwCSkVc7Y6aJxQ+f/91V+hX2u8RGfrnLAjgVPeASNctlqof
         cPeg==
X-Forwarded-Encrypted: i=1; AL+hErEIuh+pp455lSDATMPSw1Sf9xCZvtJkRo1pyBCD9/CYI5L9lIverpFod4NCDWqK8l6ZOWrYbrtBTmU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHovscrUmXHsLOLFO+GsL/YNiJHSwXDaGJalj8DFZPdgNMu7ako
	8hzf7QXc0fIKr5rFg0/P7LoXhXKdnKiNcfnIAUeN1bqcE8T1l+3shrH5
X-Gm-Gg: AZFdTZfAENru3VYKVkoLKGjbH4M3pwGeoHD83FlJVaB1dMGss5RC+NPET4+ZLbQfqgu
	zNWTdGSvY7LJqNR4DZS39KFD+Yk/szvG7VElCGmTfNkfjMn+V7QDCCw7JBaNvUbp76D1htk/R9V
	gto9i2JARTQrNf1F0VW2kBs4IIQxlfEtXoCRnWQcBaQC63rUAZMgDqwhDjbLDjq2vpdF8fD7+AK
	nN9p2BZm11eCMwrgScZGXtgdR1ItozHiRrRGpgPQSZeg6r3kDyHuRJ/QOMkvecFojecwFjVaNxh
	Xpl6FzBqS5ZW7OomAtzvBRXXgddwulxQshqWGeVFKHx7btdheTB6oVgI+aTFfWv4IXtZhotkZEr
	rwZBuZ0EN1z2aqmFDNUJfPyU9hTmWG3SArxHICDY+1NwWpBwCA+8oYw/0vhO38hraBGanYmQJxo
	gc3HJf+AzTMJzqkHlqAs/pnsIjXQVzZywRFyeX4t8CHS5+HksoB7m8ZPUlUDG/lKMTImPasO7wX
	Lt1UW6TvzCCby7Zoj9Hd6AXbJZKcYWsgQrziqySTfEKLc9U5tydl3/xjC0DGENiEqhWiF1KK+Uk
	w7oOq4VbsJ/VOoswB+V7xxY/GQSHUuOSdcRr9MHEquESHEN2XCSOUPWYeJ9HMIem3B0wyFPmXbk
	n+OVSuSUoxA==
X-Received: by 2002:a05:7023:d20f:20b0:1b7:8073:c15e with SMTP id a92af1059eb24-1bc0a8e448dmr4768889c88.17.1797592823291;
        Fri, 18 Dec 2026 03:20:23 -0800 (PST)
Received: from [127.0.1.1] ([108.181.5.105])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm25164677c88.9.2026.12.18.03.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:22 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Subject: [RFC PATCH v2 0/2] io_uring/net: expose sockaddr filter context
 for send and BIND
Date: Fri, 18 Dec 2026 03:11:14 -0800
Message-Id: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOQQuCQBSE/4q8cy/Wba3oVAjRMaJbeHDXp77IN
 XZVCvG/p9a148zwzUwPnhyTh13Qg6OOPdd2FHIRgClTWxByNmqQQq5DGSrUCrnG1rEt0JPNKl+
 gZpuhkLnJVSQ2WhOM+NNRzq+5+gaXYzx558M1PkHyTX2r72SaqX3KSvZN7d7zky6cqd9o9H+0C
 1Ggyc1KS1Lp1sh9UaX8WJq6gmQYhg8n0lpR4AAAAA==
X-Change-ID: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

Hi maintainers,

Thanks to Jens Axboe and Alexei Starovoitov for the review comments and
suggestions.

This is v2 of the RFC. The cBPF admission filters expose a sockaddr
context for CONNECT, open_how for OPENAT/OPENAT2, and socket creation
fields for SOCKET. The send opcodes and BIND can carry a sockaddr that
filters cannot see.

v1 exposed the SENDMSG/SENDMSG_ZC destination and BIND local address by
reusing the CONNECT layout. Jens's review identified issues with that
approach:

- omitted msg_name and an explicit AF_UNSPEC sockaddr both produced an
  all-zero context, allowing an AF_UNSPEC UDP destination to bypass
  policies that allowed connected-socket sends;
- UDP/IPv4 and raw sockets can interpret the sockaddr differently from
  its family field (AF_UNSPEC or an ignored raw-bind family could hide
  the real port/address);
- SEND and SEND_ZC also accept a destination via sqe->addr2/addr_len
  and were not wired up.

v2 replaces the context layout for these opcodes with an extended
struct io_uring_bpf_sockaddr:

- family is the socket's effective address family used to parse the
  address, not merely the sockaddr family supplied by the user;
- flags carries IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT so filters can
  distinguish an explicit address from an omitted one;
- addr_len records the supplied length (clamped to 255);
- port/address fields are populated only when addr_len covers them.

The context covers all four send opcodes (SEND, SEND_ZC, SENDMSG,
SENDMSG_ZC) and BIND. CONNECT and the size/layout of the existing
io_uring_bpf_ctx fields are unchanged.

Known limitation: non-INET families are family-only; AF_UNIX paths and
similar data are not exposed. This is unchanged from CONNECT.

Design points I'd still like feedback on:

1. Is this extended UAPI shape acceptable, including effective family,
   ADDR_PRESENT flag and addr_len?
2. SENDMSG with no msg_name leaves the context zeroed (ADDR_PRESENT
   clear). Is that the behavior you expect from a filter?
3. Should BIND stay in this series?
4. Longer term, is per-opcode context the right direction for opcodes
   whose arguments cannot be safely or sufficiently exposed?

The patches are RFC/POC and not intended for merge as-is. The liburing
tests have been updated and run against this version in QEMU. AI
assistance: an AI coding assistant was used to analyze the v1 RFC and
the review feedback; the changes were modified and validated manually.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
Zixin Wang (2):
      io_uring/net: add send sockaddr filter context
      io_uring/net: allow filtering on BIND address

 include/uapi/linux/io_uring/bpf_filter.h |  39 +++++++++
 io_uring/net.c                           | 131 +++++++++++++++++++++++++++++++
 io_uring/net.h                           |  12 +++
 io_uring/opdef.c                         |  10 +++
 4 files changed, 192 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261214-b4-io-uring-sendmsg-bind-02fcf4507bbe

Best regards,
--  
Zixin Wang <w1355457260@gmail.com>

