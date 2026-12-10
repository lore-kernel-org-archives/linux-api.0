Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930935;
	b=1/8jlLeB/yvxg+EBHeIjz8DOkLwk+YrJ+xw6wVJcl1Y2vBWBkpG1izactW4DM3qW+oVE
	 kJrarRF+XkoWI7MhhQXSQ4ACKtOm+AFrjkf9MrBjcy/+u8tkyxBJukgboN+dRFYkB181+
	 sIvJD64ojK3daJA5F5TfpzDcj+E93KTvyiyWFQaU5Y5SeicXYq4k4vyum6Hz40/w7et1X
	 RJjySEiqKqwEufjP8QhuqezSrDktxw2bOuOHk0YrbHws93I6IStjnLjTdecVPzqDr+8bK
	 ENguHVPi2AvLHq5dSJ1Af98HclCKcxVbi2ybaWRvWlwgeijs8e1Ku8PR+s19+ld15WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
	b=SNVxBacLFBDJZrs7hopPAt3AOZfYJOJ622viPPChDLHUZKUt0T12N4oLc3tcdHn0Oba/
	 ZPl7gvYWaY1yz9bDOJJlW4e+gTiJIYok4WicDtkIVK6CWQQwh3vzUdbbpCebmwpJQtTw4
	 7DW4F5omSKxNwKX/jDHz4czjtydFbctfPjKvhX6VtN3ryPnQtLhsHRXrWvOA4Vm/tx8b1
	 D1ySPTa1LCtnWIMHnFuEgqM7TTxuVcIz0RcB8YDBtzVOCYYyPB38rlkagtd1+i6VTYrga
	 3gEHr+lSLp/7meHvZ3VQn5hnEMSjQbiLDl1qcbf4tYrJ0GCY+2RbUgrHDV5c80th5hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEhzCAFS;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9B060A3821
	for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 19:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F9B060A3821
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEhzCAFS
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-4d113bb814eso33087fac.0
        for <linux-api@vger.kernel.org>; Thu, 10 Dec 2026 11:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930934; x=1797535734; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
        b=nEhzCAFSg4tv11OSMU1sK7hDj5qAryjlJIf338bonVA6O1PUMX17hVEBErpxoFtSDQ
         u99tsucHOFaV8ciedUSlYAjwji/Ln6Ke5k0xkfhdIQVzAWrfxAocpbjVqTR43VHfEZQf
         zw1dbc0xnNi2Bcsh1NoqQK8OueEoIpZQOjakjQJJV99rPVI6k9YFrdN+PTbZQ0LuGzSJ
         Vd3IwcNByhLSRvyXhm6a1P6qxxyHOq8z557RvBrfbKRcjsQxucp2dpgXXHBnjvwKnezx
         YoWRHoslmr2FZidnV3YH44BR8WDjsoMVKaEPbohhc6a9Lda/vFTY0eXvavYQEEwo4NdM
         J73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930934; x=1797535734;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
        b=l2WCWiaDZjKzE89b4Ali2d+SD7Q1fOk8tkMXBCfCtFO1tr5EFXnXWPzR3jY1H4lmVO
         AKAvYzVHsBUbWXtkCw7aolgtsFC6WjxFzzRVFjx5RThVfue28ILn0fhbOXxPei06S8WF
         s+PoC24c7edEvoJyU7w3McAZAM8qR39tnWdiUJ+qCdnp7AjQ9itlWpYHt29Gwc+FbTmL
         aVy0zV9SHjebKfBm1bqCoH+3yNZNbmYJX8LuiT4Rysdk/47PeZpfk9wtEJUzhJQfVQDB
         dCnareet6C3TUL/LHacul9jgE3t7obI+Dzm0rB5UdqxlXN7H83UvQz52CiZxO18MlDYR
         mW2w==
X-Forwarded-Encrypted: i=1; AL+hErEAPjAoCJ+VB/oH/TJMyUtt4dwFYf3DDwjxBtVA2V0PP56sjfrBFPaMrbYQec0oEniSPfzCDv5BmVg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEW6zAlW8Zqdho9DXx1u/ukZPt7Ji0KO+gyyLmDYC97TDVGCUNG
	j2MAKWtDGwCs7pysgDEm6rIeXzE42eLR48uBpxc/wha0UNQDT7dj8nLG
X-Gm-Gg: AZFdTZd/5U1qVVijpuGm8Oy1QkYdZJgnZ/Hbn7o5we48P1hilMs1PXX9/OMmmem1Zz0
	GivthUphuPZeiO2/Th3bogJBYlAfUnBQf7ODTtDr/ugjkl4hO1c/v0DcuFFI3pySY2sMwvefe66
	L+zY0J1DANePK0GrpJGFGOw5WCy6f1D7cyatWCIMGJ9msEn+vG2NfcXXbWeWvri6Xm1eKG3mKG6
	5jOnXjF9hW79vlKjNclw2AkhvMMzRvl8TpQR1eJBsfVC0t2Alt5YF2K4oDAlse9EP601KdRC5Fk
	vxX2IcvVWK5iujgZWhvJuuS1YZ5PT8pxb3QFsh9YGjpk2UB8aV7kzQNqiRw7PydXLqSOheIt7zK
	4sqFmmj2zleOebpDrCrW4kvbOJD0FV0k3giPnKOgbviiLUymYe+OaTg9bJMu+DsbGavB+WTuAN/
	gX0xkoLacpncQQL4YyggNeJIGJ8PRiyzhHnsvcrYiFVVc7J/1AV8AfdUqZX+sd5oOZhT/2gysXp
	TDXt0Mu0KuaqgtRNV5rhULfz20TRrg1pBxdskbU2GC4rKXJ4Sc2QSU9xbzPKV1QV33iOFg5Ufv6
	EOD7OJgxGmvYlh2k7C1LJiDZcZcZiIrIkZ4L9OHs0fN3nXvm6DQNRoBx//CYaqhD5b35tiq7f0u
	CV85WY5JYXzsyNjIMLKZiN4TSepNwAJl1e8IPTHuDDjWmPiyZJQgw3lGuj9n87CStk1kJI20GrB
	h6sanvHlT6Ptmc1uO4/1km+NfWGtz29amqMv/Amsgt6x2/lBimIsqMXzNdulkwZyY36GHrTbJ8Y
	Xxl
X-Received: by 2002:a05:6870:6b06:b0:48f:e0f6:bd51 with SMTP id 586e51a60fabf-4f7af5dc1d3mr2655503fac.38.1796930934222;
        Thu, 10 Dec 2026 11:28:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:37 -0700
Subject: [PATCH v2 7/8] io_uring: allow device commands to use unbound
 workers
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
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-7-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A command that waits for a physical device can occupy a bounded worker
while unrelated file I/O waits for a worker. Let file operations opt
their blocking uring commands into the unbound pool. Keep the existing
classification for regular files, block devices and other commands.

For a linked command, the preceding request can install the fd or
populate a registered file slot. Look up the file when the command
becomes runnable and use the same file for worker selection and issue.
If the lookup fails, complete the command with -EBADF. Cancellation can
walk a link without looking up files it will never use.

Run an unhashed successor directly on the current worker only if it
belongs to the same pool. Otherwise enqueue it on its own pool.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/linux/fs.h  |  2 ++
 io_uring/io-wq.c    | 15 +++++++++++---
 io_uring/io_uring.c | 58 +++++++++++++++++++++++++++++++++++++----------------
 io_uring/io_uring.h |  3 ++-
 4 files changed, 57 insertions(+), 21 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100aba77..9cba4d013d30 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1985,6 +1985,8 @@ struct file_operations {
 #define FOP_DONTCACHE		((__force fop_flags_t)(1 << 7))
 /* Never changes and is never removed, readdir of a directory takes no lock */
 #define FOP_IMMUTABLE		((__force fop_flags_t)(1 << 8))
+/* Blocking ->uring_cmd() may wait on an external device. */
+#define FOP_URING_CMD_UNBOUND	((__force fop_flags_t)(1 << 9))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9609ae50dbd7..717a224ec056 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -193,6 +193,15 @@ static inline struct io_wq_acct *io_wq_get_acct(struct io_worker *worker)
 	return worker->acct;
 }
 
+static bool io_worker_can_run_link(struct io_worker *worker,
+				   struct io_wq_work *work)
+{
+	unsigned int flags = atomic_read(&work->flags);
+
+	return !__io_wq_is_hashed(flags) &&
+	       io_work_get_acct(worker->wq, flags) == worker->acct;
+}
+
 static void io_worker_ref_put(struct io_wq *wq)
 {
 	if (atomic_dec_and_test(&wq->worker_refs))
@@ -679,9 +688,9 @@ static void io_worker_handle_work(struct io_wq_acct *acct,
 			kcov_remote_stop();
 			io_assign_current_work(worker, NULL);
 
-			last = io_wq_put_work(work, &linked);
+			last = io_wq_put_work(work, &linked, false);
 			work = next_hashed;
-			if (!work && linked && !io_wq_is_hashed(linked)) {
+			if (!work && linked && io_worker_can_run_link(worker, linked)) {
 				work = linked;
 				linked = NULL;
 			}
@@ -1113,7 +1122,7 @@ static void io_run_cancel(struct io_wq_work *work, struct io_wq *wq)
 
 		atomic_or(IO_WQ_WORK_CANCEL, &work->flags);
 		io_wq_submit_work(work);
-		if (io_wq_put_work(work, &linked))
+		if (io_wq_put_work(work, &linked, true))
 			io_wq_free_work(work);
 		work = linked;
 	} while (work);
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d8491f86e480..9320d3d1d6b1 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -358,20 +358,10 @@ static struct io_kiocb *__io_prep_linked_timeout(struct io_kiocb *req)
 	return req->link;
 }
 
-static void io_prep_async_work(struct io_kiocb *req)
+static void io_prep_async_work_file(struct io_kiocb *req)
 {
 	const struct io_issue_def *def = &io_issue_defs[req->opcode];
 
-	if (!(req->flags & REQ_F_CREDS)) {
-		req->flags |= REQ_F_CREDS;
-		req->creds = get_current_cred();
-	}
-
-	req->work.list.next = NULL;
-	atomic_set(&req->work.flags, 0);
-	if (req->flags & REQ_F_FORCE_ASYNC)
-		atomic_or(IO_WQ_WORK_CONCURRENT, &req->work.flags);
-
 	if (req->file && !(req->flags & REQ_F_FIXED_FILE))
 		req->flags |= io_file_get_flags(req->file);
 
@@ -385,11 +375,27 @@ static void io_prep_async_work(struct io_kiocb *req)
 		if (should_hash || (req->flags & REQ_F_IOPOLL))
 			io_wq_hash_work(&req->work, file_inode(req->file));
 	} else if (!req->file || !S_ISBLK(file_inode(req->file)->i_mode)) {
-		if (def->unbound_nonreg_file)
+		if (def->unbound_nonreg_file ||
+		    (req->file && io_is_uring_cmd(req) &&
+		     (READ_ONCE(req->file->f_op)->fop_flags & FOP_URING_CMD_UNBOUND)))
 			atomic_or(IO_WQ_WORK_UNBOUND, &req->work.flags);
 	}
 }
 
+static void io_prep_async_work(struct io_kiocb *req)
+{
+	if (!(req->flags & REQ_F_CREDS)) {
+		req->flags |= REQ_F_CREDS;
+		req->creds = get_current_cred();
+	}
+
+	req->work.list.next = NULL;
+	atomic_set(&req->work.flags, 0);
+	if (req->flags & REQ_F_FORCE_ASYNC)
+		atomic_or(IO_WQ_WORK_CONCURRENT, &req->work.flags);
+	io_prep_async_work_file(req);
+}
+
 static void io_prep_async_link(struct io_kiocb *req)
 {
 	struct io_kiocb *cur;
@@ -423,6 +429,17 @@ static __always_inline bool io_assign_file(struct io_kiocb *req,
 	return !!req->file;
 }
 
+/* Device commands need the actual file before io-wq selects a worker. */
+static bool io_prep_iowq_file(struct io_kiocb *req)
+{
+	if (io_assign_file(req, &io_issue_defs[req->opcode], 0) ||
+	    !io_is_uring_cmd(req))
+		return true;
+
+	io_req_task_queue_fail(req, -EBADF);
+	return false;
+}
+
 static void io_req_queue_iowq_tw(struct io_tw_req tw_req, io_tw_token_t tw)
 {
 	struct io_kiocb *req = tw_req.req;
@@ -456,14 +473,13 @@ void io_queue_iowq(struct io_kiocb *req)
 	/*
 	 * The file is looked up as late as possible, as it may be the result
 	 * of an earlier request of the link. This one is up now, and what kind
-	 * of work it is depends on the file. If that fails, leave the error
-	 * handling to the worker.
+	 * of work it is depends on the file.
 	 *
 	 * Not for a splice: whatever it writes to, it may wait for its input
 	 * for ever. It has to remain unbound work that isn't hashed.
 	 */
-	if (req->opcode != IORING_OP_SPLICE)
-		io_assign_file(req, &io_issue_defs[req->opcode], 0);
+	if (req->opcode != IORING_OP_SPLICE && !io_prep_iowq_file(req))
+		return;
 
 	/* init ->work of the whole link before punting */
 	io_prep_async_link(req);
@@ -1585,7 +1601,8 @@ int io_poll_issue(struct io_kiocb *req, io_tw_token_t tw)
  * hands out the next request of the link then. The caller has to make sure
  * that cancellations can find the latter before it calls io_wq_free_work().
  */
-bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked)
+bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked,
+		    bool cancel)
 {
 	struct io_kiocb *req = container_of(work, struct io_kiocb, work);
 	struct io_kiocb *nxt = NULL;
@@ -1604,6 +1621,13 @@ bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked)
 
 		mutex_lock(&ctx->uring_lock);
 		nxt = io_req_find_next(req);
+		/* A predecessor can install the command's fd or fixed file. */
+		if (nxt && !cancel && !nxt->file && io_is_uring_cmd(nxt)) {
+			if (io_prep_iowq_file(nxt))
+				io_prep_async_work_file(nxt);
+			else
+				nxt = NULL;
+		}
 		mutex_unlock(&ctx->uring_lock);
 	}
 	if (nxt)
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index c8592f4ef510..1019e30717ea 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -206,7 +206,8 @@ int io_do_iopoll(struct io_ring_ctx *ctx, bool force_nonspin);
 __cold void io_iopoll_try_reap_events(struct io_ring_ctx *ctx);
 void __io_submit_flush_completions(struct io_ring_ctx *ctx);
 
-bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked);
+bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked,
+		    bool cancel);
 void io_wq_free_work(struct io_wq_work *work);
 void io_wq_submit_work(struct io_wq_work *work);
 

-- 
2.53.0

