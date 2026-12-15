Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362323;
	b=4zvXMB9iruxaAtVWwn4aQDbgKdJNuSXFZ8sLWcO4tQbsGsGWrd5+jDu55DfVpVfKQONO
	 qRa6++TtOO8vkcQAlnzhyPmwCYSBXgLXmy4HlDOBJ6yKBijVZB1ANfqrmFsLYlndohGqx
	 L8s6iIRoaj5a2ftNcPxaRUb/H1wHRiMkbs6S2fxfH/C2I0w0l1Y8Zs4/svqgLzVFmMG1u
	 vHSvtT24Oy1BFdv+CUZdLo+akNsWCqxaRQWMMQwG1BWqayK1C/bEfWrR+9qaoUMy99g2U
	 N/Gnby5vfdUQ0zMLGFEF5I7WWr13IzeHbSwgpg755sDXfJH6tEFbBFrwIr7O4vSG5kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=NAtAgeroM0AZtQ8GI5d/GziIdvDQ+NCKQuN2u54MQz8=;
	b=SQP/FRHP4ZRfwDPnV6ASz27kvUQJS7kGk0vUP8k/Qyv8dluaK042fjyUHX1ScmV3sKz+
	 8UV1lssQM/aUS7FQgYWVpQ1ylp9Cx1bRukH0hhr6vx8FXcJtjt5tRv3GvCKtmQWba2FM/
	 HhWkm0xCz5sE+EpE92zxShIFrnp7csGspPtRrlUzRJJv5wjJadPw02GfA29kK2Z8ZzJwB
	 siZ+u9GuZDAhvR6XyB8dnTjhFDreybBA1ltu/T+ADOm7iC/uQP2vqZUVDD5CcPH6B9D4f
	 CmXJd97r6CG23e4SnkQZgf3Lf9kGN71yEgGjL/5QljrQlo1UO46kXE3qFm4DC8ch/uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqwnft8t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09F0606A31D;
	Tue, 15 Dec 2026 19:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oqwnft8t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E59931F00936;
	Tue, 15 Dec 2026 19:18:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797362323;
	bh=NAtAgeroM0AZtQ8GI5d/GziIdvDQ+NCKQuN2u54MQz8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oqwnft8tEOy1RFp5tts4ojwr8HbRvtfdBNOulN+EOsYV+Uc1pRq/QXCKnmBPtapOc
	 dABtwPBDeCW21NFWzMOohyVM35/paCnIihM6Xwu0vWyMJgGWZZcFHAACc+uBCWvL/d
	 YAsf69GYSWj2Idu21jJnbz4jJzaORAfRJPy6kOKPHs9pjuhDlax1HfeMygSkcnJVgs
	 fxrr1s1LUFpFAVkNrtFZFZMsQCKP7swMBlgAZU1PUizi3y5Lz/IiU/IKfegjOUPDAi
	 i3UqicmUOoVC21T6NqT/rIKG2JeqBOUgvDSwbdKCOVM+IvzeoTsxv23PTtV5VqRPJn
	 kM/s+pB+KEA8A==
From: Christian Brauner <brauner@kernel.org>
To: Bradley Morgan <bradley.morgan@linux.dev>,
	Jens Axboe <axboe@kernel.dk>
Cc: Christian Brauner <brauner@kernel.org>,
	linux-api@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	oleg@redhat.com
Subject: Re: [RFC PATCH 0/8] exit: Add NANA - Notification Aggregator for Nested Activity
Date: Tue, 15 Dec 2026 20:18:34 +0100
Message-ID: <20261215-eiern-banken-stark-433308821f35@brauner>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
References: <20261211192621.1056520-1-bradley.morgan@linux.dev> <81349221-730a-4528-a2cb-5fe0b3851539@kernel.dk> <EE77A77B-139F-48D4-93C2-A40959445937@linux.dev>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1265; i=brauner@kernel.org; h=from:subject:message-id; bh=NAtAgeroM0AZtQ8GI5d/GziIdvDQ+NCKQuN2u54MQz8=; b=owEBbQKS/ZANAwAKAY6wVtU+7LEtAcsmYgBrIZKML+fyxnl+6ZEPipWUNv2wkfFv5C6ex+Bdt uIvLgfc3f2JAjMEAAEKAB0WIQTtu2ty45EtvVdSETCOsFbVPuyxLQUCayGSjAAKCRCOsFbVPuyx LXjOD/4wqT7cx3KBuDqdmEPRT8exFRen4y6tLQ+0AQF4qcUXTrPwymYtgziD6gkjcKIpvBqKJdz ZayXVv8QT9LppvF1EPJVqHcWhrBOLkfgqWBH1cEosiYp6K9Kra+QNp6BCzWQzvZF0qzje/9Hfa6 m8TcdqJHjchz8AghM2d4JZ6UR+Nq4LnmOWj+r1yVoqxwK5k3N0geQ/QK70Il/5D8QDYy++XQUiT 1r96FADJyBP4f0EYK5ItYsCoFg4PalYlOIo6KFa3ZeOUXjaO0kD7zs5J9NRtHojMnMsM4fKSIUH RvWqtHznYmdpeOSwJQfT8o/awrqffX5npag1tgEGOkOauzOo2OyYBGZCFF0BibJlgThgjEtBdil aQV05/ESGoc3low5PPzZjCEU2gTN2bqRDw2cA275TXNxFkW/WFfN2W3VPRx5MUJdO1LtqgBoFFn LamuLg91c3YvhKGnDr5stDxc2rtJH+PfVc2Mgg447ErKIGS/MiP/2N5LJ5RXlDIKF/qMzAV2Ijz GS72W5dwTQR1XOcXVlWYHfoRx6m3FbXXpw0DnxL2aRVaHiaWydefbJAAGsF338JiaFqTPs0opB7 EeshPWMUom/deYxDeAsG2cpbnc0ovH01vzEmmGeOJ+6suPiEzQJ0svA1RcJOZKmZJL4KYXx2/MS eA+d1e0EPt
 x2bXQ==
X-Developer-Key: i=brauner@kernel.org; a=openpgp; fpr=4880B8C9BD0E5106FC070F4F7B3C391EFEA93624
Content-Transfer-Encoding: 8bit

On Tue, Dec 15, 2026 at 10:19:52AM +0000, Bradley Morgan wrote:
> On 15 December 2026 01:49:47 GMT, Jens Axboe <axboe@kernel.dk> wrote:
> >So yes, I do think io_uring is the right interface for this, and your
> >refactoring is certainly useful for the last few io_uring optimizations.
> >Not strictly needed, but they do get us further.

I don't think it has to be one or the other. Multishot waitid makes a
lot of sense for anything that already runs a ring.

So I'm fine with having both. Both can easily sit on top of the same
code and report the same thing. IOW, the claim/finish split goes in once
and the system call and multishot waitid are just two ways to get at it.
That's how sys_waitid() and IORING_OP_WAITID work today.

> Thank you, so so so sooo much for trying my series and deciding io_uring
> should be the home, I have one short question tho, what about rusage? Have
> you tested/accounted for that? Since it seems you've got a better rig(s)
> then me :)

waitid_batch() always collects rusage for every child and there's no way
to turn it off. Rusage needs to be opt-in in both.

For the system call it can just follow the model where the array size is
determined by userspace and we have a reasonable cap in the kernel.
