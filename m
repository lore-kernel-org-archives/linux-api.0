Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456110;
	b=uQfOfPLxZMRr44F84xmG9itx6rHtBUSqSn7TlFdjAmlaSQeMwYmNGQuup7AAGUO5WVO6
	 KC0xVv7LHwW9iYHavRXTIMG7Wlg+FoD6BUOpUp4c7kPTLroZaMJESIzj2V7Au+DAgTj9h
	 oQ7MhfcmMB0kYN2Su/KhSagJGQAvNBSYY1tO+DEZ501ky8eVmcyGIRra5cR86Du/n3Q4R
	 i0yHrBopWEqTi8iQYTpoTLNV4mojvOrdp1aG6I7vK8A6aKxrc1k4MqNFhkU922SbvN9Ui
	 qEYkCCOWpZAgJS2zh/qh6i7sY55Ov9vkaSZC2UQE3vfXAUNeyCxlcbiz+1wBszESjqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456110;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=y2S0YXbGl02MEjTGh1pVwqgwmnfjJbZtuySq99mIcbI=;
	b=IlHNMWFLXdciDJQ1vaaaNnqxJIOHJFNfIu4ZowiUBCcwt3MyQ+5dIZT7XJEGUxw7J+Dk
	 7bq21u+XUjWEFlkcY5jy7MKXaSXL5d6/JDzXe8B2z4k1/BhswhmBZq6c9tF0wiVNvGIPv
	 IM6vxeDHMpy+8BE8ttFKI91AbL01X43o5gx7glx70blHvUK/VOsN4g1MrE9mUwQf+wozc
	 StqgfgHFDw5T0BNOs3s1NAj38yi6I91l4gcLLLBnYvATIKlC4vizG/TtXSZwEJmZVVzID
	 qpvx2LQlbm76rZ2XwjEYMp3JYXfZFJpaPBy9efGQlYUJ4/elDNRuzBmkVUji2sbvHjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=OdOfhUnZ;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F260606A31D;
	Wed, 16 Dec 2026 21:21:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F260606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=OdOfhUnZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Cc:To:Message-Id:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Subject:Date:From:From:Reply-To;
	bh=y2S0YXbGl02MEjTGh1pVwqgwmnfjJbZtuySq99mIcbI=; t=1797456109; x=2112816109; 
	b=OdOfhUnZKxNLAcnE+xk/+WOBn5vyldnnkHB6z7fcE+usNN+3qMfccBQOcr+vFKXy5TcShqfdD8i
	/zlTxvjA0+DUa0skWUuGLx9NBBTBbKUfwWRMt/nu0ibWXCGFK3GXGIDKm4d5AKH+olxbkNmnAvjRk
	5Uizpsy9umJf1SHUiIYC8Rd+P74wv4le+Rs+EBt5nzhUiQJcBGwE7TWbNdtMy2zIllQLALU/0TlwA
	MZJUY1WCWvWTchQCcTNIa9oSzMvLq2++0wEfJlD0dwJsDVA+8H+W3tJASUBDhYhud1GMkT/z/NpuJ
	PtjX2fSOndfQphnUav/j3Jn6WyW+4KpXTFjw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xdwRX-000000071VG-23Ws;
	Wed, 16 Dec 2026 22:21:47 +0100
From: =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
Date: Wed, 16 Dec 2026 18:21:15 -0300
Subject: [PATCH v10 6/9] prctl: Add support for long user thread names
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-tonyk-long_name-v10-6-84c6c6e7172c@igalia.com>
References: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
In-Reply-To: <20261216-tonyk-long_name-v10-0-84c6c6e7172c@igalia.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Christian Brauner <brauner@kernel.org>, Kees Cook <kees@kernel.org>, 
 Shuah Khan <shuah@kernel.org>, willy@infradead.org, 
 mathieu.desnoyers@efficios.com, David Laight <david.laight.linux@gmail.com>, 
 Linus Torvalds <torvalds@linux-foundation.org>, akpm@linux-foundation.org, 
 Yafang Shao <laoar.shao@gmail.com>, andrii.nakryiko@gmail.com, 
 arnaldo.melo@gmail.com, Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org, kernel-dev@igalia.com, linux-mm@kvack.org, 
 linux-api@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
X-Mailer: b4 0.15.2

Add support for getting and setting long user thread names with
PR_{SET,GET}_EXT_NAME.

PR_SET_EXT_NAME can be used to set command name to a string up to 64 bytes.
PR_GET_EXT_NAME returns the name of the command name up to 64 bytes.

All args should be zero, otherwise the kernel will return -EINVAL. They can
be reporpused in the future to expand the interface. Invalid memory
pointers return -EFAULT.

Relax the BUILD_BUG_ON() assert for the new supported length: it should
have at least TASK_COMM_LEN bytes.

Initialize sys_prctl()'s comm as 0, so builds without
CONFIG_INIT_STACK_ALL_ZERO do not leak any stack memory with
PR_GET_EXT_NAME.

Signed-off-by: André Almeida <andrealmeid@igalia.com>
---
 include/linux/sched.h      |  2 +-
 include/uapi/linux/prctl.h |  4 ++++
 kernel/sys.c               | 19 ++++++++++++++++++-
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/include/linux/sched.h b/include/linux/sched.h
index 02cc6f0691e0..25a61f0302a3 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -2041,7 +2041,7 @@ extern void kick_process(struct task_struct *tsk);
 
 extern void __set_task_comm(struct task_struct *tsk, const char *from, bool exec);
 #define set_task_comm(tsk, from) ({			\
-	BUILD_BUG_ON(sizeof(from) != TASK_COMM_LEN);	\
+	BUILD_BUG_ON(sizeof(from) < TASK_COMM_LEN);	\
 	__set_task_comm(tsk, from, false);		\
 })
 
diff --git a/include/uapi/linux/prctl.h b/include/uapi/linux/prctl.h
index b6ec6f693719..7fe4afd30926 100644
--- a/include/uapi/linux/prctl.h
+++ b/include/uapi/linux/prctl.h
@@ -56,6 +56,10 @@
 #define PR_SET_NAME    15		/* Set process name */
 #define PR_GET_NAME    16		/* Get process name */
 
+#define PR_SET_EXT_NAME    17		/* Set extended process name */
+#define PR_GET_EXT_NAME    18		/* Get extended process name */
+# define PR_TASK_COMM_EXT_LEN 64 	/* Must match include/linux/sched.h */
+
 /* Get/set process endian */
 #define PR_GET_ENDIAN	19
 #define PR_SET_ENDIAN	20
diff --git a/kernel/sys.c b/kernel/sys.c
index 6a72c7e644e7..019e64841fc5 100644
--- a/kernel/sys.c
+++ b/kernel/sys.c
@@ -2538,7 +2538,7 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, arg2, unsigned long, arg3,
 		unsigned long, arg4, unsigned long, arg5)
 {
 	struct task_struct *me = current;
-	unsigned char comm[TASK_COMM_LEN];
+	unsigned char comm[TASK_COMM_EXT_LEN] = {0};
 	long error;
 
 	error = security_task_prctl(option, arg2, arg3, arg4, arg5);
@@ -2616,6 +2616,23 @@ SYSCALL_DEFINE5(prctl, int, option, unsigned long, arg2, unsigned long, arg3,
 		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_LEN))
 			return -EFAULT;
 		break;
+	case PR_SET_EXT_NAME:
+		if (arg3 | arg4 | arg5)
+			return -EINVAL;
+		comm[TASK_COMM_EXT_LEN - 1] = 0;
+		if (strncpy_from_user(comm, (char __user *)arg2,
+				      TASK_COMM_EXT_LEN - 1) < 0)
+			return -EFAULT;
+		set_task_comm(me, comm);
+		proc_comm_connector(me);
+		break;
+	case PR_GET_EXT_NAME:
+		if (arg3 | arg4 | arg5)
+			return -EINVAL;
+		strscpy_pad(comm, me->comm, TASK_COMM_EXT_LEN);
+		if (copy_to_user((char __user *)arg2, comm, TASK_COMM_EXT_LEN))
+			return -EFAULT;
+		break;
 	case PR_GET_ENDIAN:
 		error = GET_ENDIAN(me, arg2);
 		break;

-- 
2.56.1

