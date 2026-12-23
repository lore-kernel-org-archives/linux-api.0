Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046063;
	b=fNfOP6/QDAzXWlKhqfNrbu+ZPne3rac8SWnatwAgIKCZVh59/oS0KXUXfrwn6pMf0sRI
	 DEw+m4JkL5uZGfXGAJzhltEqxmDUJsxYqvPboBCRxL4E96JdkqojN8MV4Ewcu8tA9HoOW
	 u0uNaZWI7mbApw/9bGRHRXx8KuL+/SZRBMKfufWTmbvZO+BypyLXpQhtM/S4Xrq2Ztxs3
	 1OkDC81CH6bUlgHTDlt6wBtCC1ZJE01TOMqGvqTdLzXbdaCuHdG2F5rSj3BjYrZ2v19P6
	 yISSbJw9iQLAz7uVr2bVFD5QlwpAaCgHL0keMso5ElYK8Wav3rBiXO/1x2mlCYetn/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VcZWMAyPfYmmuxDBGXfb9xMYRQmzK8Ke42SfcyHw/Ek=;
	b=4qQFI/jEiybXOaWmOv3mad6ymCOa6d7b7opzbyPgUy4rehG7PJ+5nRXnJqykgqtOKQcJ
	 7V0xJivPVdC80neju/F6fp3/SqQLlYbhslKepK3R+ZpgeT+lqG+eYERfQfpeREM0rs2jH
	 /zccQR4wm8dek067yZ2MiLdoqcZognJUMmIq6xC+prvXyDicWFiW4+WPja7m1bgT5QTbp
	 zhk73y02AH2o2Gvw0rZQIisq6KN9WroJygbqW70O3ym2iktXTXgdfI8lA/3HTxH1nzcME
	 9W3WJcFqj2Avu+E14fFS+Bq6DM70qM7u8pDS2tJwQX3Q9Nji1qMkOXtgH73Egl7+DMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTYDbM4B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3D7606A33A;
	Wed, 23 Dec 2026 17:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XTYDbM4B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59EF41F000DB;
	Wed, 23 Dec 2026 17:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046063;
	bh=VcZWMAyPfYmmuxDBGXfb9xMYRQmzK8Ke42SfcyHw/Ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XTYDbM4B7+rFodF27L4zdAMHQySnBpZIyqT3zjwaJ2pYfBuHof4rpkpPBURtZZHan
	 Seal4PWE6ivDlErNl19GgJHBFEsPf5imotemTsVlzbQD09JZuxVCrMtmQp6pQ9/FZx
	 hac+odGXvVfOYLtzeQDOK87jbyhEhiJWQCtegSyGLgzBXWG0S1RxZOZnLrVkOKk/ac
	 2yRyog/as66lQlC2F+hyf1I//KZFXL0tBAOnIPF21/vqTXd7tKGESrMqc5nO9IIk6/
	 fnSe0lKs9+mNdKuFZhYb5Dzj/soCJsi4RUPqsars+AhQwxK40PdK2gDiQ2Xsi+AKD3
	 k/G8p8NIjZbZQ==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	corbet@lwn.net,
	linux-api@vger.kernel.org,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org
Cc: graf@amazon.com,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org
Subject: [PATCH v7 5/6] selftests: liveupdate: Add unit tests for LIVEUPDATE_SESSION_FREEZE
Date: Wed, 23 Dec 2026 12:13:59 -0500
Message-ID: <20261223171414.2923988-6-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223171414.2923988-1-tatashin@kernel.org>
References: <20261223171414.2923988-1-tatashin@kernel.org>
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

Add a luo_session_freeze() helper and test that unsupported flags,
repeated uncommitted freezes and attempts to preserve another file
after freezing are rejected. Verify that closing the session lets
userspace reuse both the session name and the memfd.

Keep COMMIT out of the host tests because committed sessions survive
close() and would remain in the outgoing LUO state until reboot.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 .../liveupdate/lib/include/libliveupdate.h    |  1 +
 .../selftests/liveupdate/lib/lu_utils.c       | 13 +++++
 .../testing/selftests/liveupdate/liveupdate.c | 48 +++++++++++++++++++
 3 files changed, 62 insertions(+)

diff --git a/tools/testing/selftests/liveupdate/lib/include/libliveupdate.h b/tools/testing/selftests/liveupdate/lib/include/libliveupdate.h
index fa07fed08364..34657d6eb67b 100644
--- a/tools/testing/selftests/liveupdate/lib/include/libliveupdate.h
+++ b/tools/testing/selftests/liveupdate/lib/include/libliveupdate.h
@@ -26,6 +26,7 @@ int luo_create_session(int luo_fd, const char *name);
 int luo_retrieve_session(int luo_fd, const char *name);
 int luo_session_finish(int session_fd);
 int luo_get_session_name(int session_fd, char *name, size_t name_len);
+int luo_session_freeze(int session_fd, __u32 flags);
 
 int luo_ensure_nofile_limit(long min_limit);
 int luo_session_preserve_fd(int session_fd, int fd, __u64 token);
diff --git a/tools/testing/selftests/liveupdate/lib/lu_utils.c b/tools/testing/selftests/liveupdate/lib/lu_utils.c
index 74d41115c281..51384374305d 100644
--- a/tools/testing/selftests/liveupdate/lib/lu_utils.c
+++ b/tools/testing/selftests/liveupdate/lib/lu_utils.c
@@ -198,6 +198,19 @@ int luo_session_finish(int session_fd)
 	return 0;
 }
 
+int luo_session_freeze(int session_fd, __u32 flags)
+{
+	struct liveupdate_session_freeze arg = {
+		.size = sizeof(arg),
+		.flags = flags,
+	};
+
+	if (ioctl(session_fd, LIVEUPDATE_SESSION_FREEZE, &arg) < 0)
+		return -errno;
+
+	return 0;
+}
+
 void create_state_file(int luo_fd, const char *session_name, int token,
 		       int next_stage)
 {
diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
index 3e5a29b070f5..368cb3b35861 100644
--- a/tools/testing/selftests/liveupdate/liveupdate.c
+++ b/tools/testing/selftests/liveupdate/liveupdate.c
@@ -570,4 +570,52 @@ TEST_F(liveupdate_device, unknown_ioctl_number)
 	ASSERT_EQ(close(session_fd), 0);
 }
 
+/*
+ * Test Case: Session Freeze
+ *
+ * Check that an uncommitted freeze blocks further preservation and that
+ * closing the session releases its name and memfd for reuse.
+ */
+TEST_F(liveupdate_device, session_freeze)
+{
+	int session_fd, mem_fd1, mem_fd2;
+
+	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
+	if (self->fd1 < 0 && errno == ENOENT)
+		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
+	ASSERT_GE(self->fd1, 0);
+
+	session_fd = luo_create_session(self->fd1, "session-freeze");
+	ASSERT_GE(session_fd, 0);
+
+	mem_fd1 = memfd_create("freeze-memfd-1", 0);
+	ASSERT_GE(mem_fd1, 0);
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd1, 0x1111), 0);
+
+	/* Unsupported flag bits must fail with -EOPNOTSUPP */
+	EXPECT_EQ(luo_session_freeze(session_fd, 1U << 31), -EOPNOTSUPP);
+
+	/* Freeze the session */
+	ASSERT_EQ(luo_session_freeze(session_fd, 0), 0);
+
+	/* Subsequent uncommitted freeze must fail with -EBUSY */
+	EXPECT_EQ(luo_session_freeze(session_fd, 0), -EBUSY);
+
+	/* Preserving a file after freeze must fail with -EBUSY */
+	mem_fd2 = memfd_create("freeze-memfd-2", 0);
+	ASSERT_GE(mem_fd2, 0);
+	EXPECT_EQ(luo_session_preserve_fd(session_fd, mem_fd2, 0x2222), -EBUSY);
+
+	/* Closing the session FD must unfreeze and unpreserve resources */
+	ASSERT_EQ(close(session_fd), 0);
+
+	session_fd = luo_create_session(self->fd1, "session-freeze");
+	ASSERT_GE(session_fd, 0);
+	ASSERT_EQ(luo_session_preserve_fd(session_fd, mem_fd1, 0x1111), 0);
+
+	ASSERT_EQ(close(session_fd), 0);
+	ASSERT_EQ(close(mem_fd1), 0);
+	ASSERT_EQ(close(mem_fd2), 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.98.0.rc2.307.g244b56dba8-goog

