Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046057;
	b=SwAgThQglEd+QmlqzO2hb1/vN0C3w21maLd6KFrKf/jFNPVqR6EKYgN2xZw5yceiyXzM
	 80BTE+CFT60XCSIOstJsBsXC6AjldNgAyO5yw3gBhGYlpk22wU0sdHDIsfaejvKcJemON
	 WtAoCbRkpauY4gdzPXb2Onue26IsCQ11HLx//CpYMKepXKLzd174Vx5B3dsliAYOiLntn
	 QcQp0FITVX6cE/S6DTD9jQWNBOB7Q+uA1lGSy8+B2vcox/N4UlUFtWGNSXprB4NgzuMdW
	 IAFgbtzn9JgUb3BOnvZsgDHCKBBV0+XPpSdYx4L6XqgoelPvkEuaLTRi08n4LGf8IIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=61JtZi2NoanzeoBPqAMhAAdw59ycLK0Q3+F1oEaEe48=;
	b=Jx/ilh428kDQ2OKKNeXZ7aPgBMZ4nZu3BLdafUgkZ60brKXn//jO9Vjc1HkiLhcisreX
	 UZ10SQGd9+mz4anNGKdKYMFhDd6grKE1QSvOO6xTaGhPX2Y+Qh5QFKk9hvLg5d1mYJ0He
	 vcbG1lyfA/nkt6zOnSKdkNOPpO4M4ZhJmj/AUm1lBfbbAzhq1XV4G4luauhs9smXdRc+E
	 0OIXRMiDdO0yejNmKVl2suzrZXIWn8+2XWC4d4jOJe7F1hu+dwhzYAI13cXQlZwGy2dFh
	 JW6aXRt9rbflwGcFf/fZ4M66e84k3fRxAMWTyizBY5pfjUBLxkEbU37tJ6VjiTj2Exw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rn3FIuLM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7167E606A31A;
	Wed, 23 Dec 2026 17:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rn3FIuLM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53AEE1F000D9;
	Wed, 23 Dec 2026 17:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798046057;
	bh=61JtZi2NoanzeoBPqAMhAAdw59ycLK0Q3+F1oEaEe48=;
	h=From:To:Cc:Subject:Date;
	b=Rn3FIuLMs/bHx82lYHbxAIOxrFmWMKeDlimOQ+J5MR+Fl0yrawBz423aaHPY1XAbA
	 U2CeUbcPQNyFySyYURatvMvIrUgcZqgoha73PICsEAgITuh2rK9rLfHMeuY8oCuTOg
	 5N4XOiKX29TIumPILcVqG/0OymJJ3ms33389b36bLuxysBhnHioefmAWbDJljK7C6T
	 LwDRaQ4ltvfYKD2bXkw/rRYH08DA3/WEgL7qYWkfYQqN9IhQo5Sza43LPzPBJqj/nB
	 qZWTdq9Fg6ygUGdwSo+vzE4X3/xXNCx0X7ZpzTmyekKFH9HYX5RXJQOr1boksZtUpX
	 M6g/w3nGw7X7A==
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
Subject: [PATCH v7 0/6] liveupdate: Add LIVEUPDATE_SESSION_FREEZE ioctl
Date: Wed, 23 Dec 2026 12:13:54 -0500
Message-ID: <20261223171414.2923988-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

LUO freezes sessions serially during kexec. This series adds
LIVEUPDATE_SESSION_FREEZE so workloads can freeze their sessions in
parallel as they pause before reboot, reducing blackout time.

By default, a frozen session remains tied to its FD. Closing the last
FD rolls back the freeze and releases the preserved files. Keeping it
open lets LUO skip the freeze callbacks at kexec.

Userspace can set LIVEUPDATE_SESSION_FREEZE_COMMIT on the initial freeze
or on a later call. LUO then serializes the session and its FLB
dependencies immediately, allowing the owner to close the FD and exit.

Commit is irreversible. If the update is aborted, LUO retains committed
sessions for the next KHO-enabled kexec. To allow rollback, freeze all
sessions before committing any of them.

Changelog:
v7:
- Defer lazy kho_block linking to kho-ro (Mike).
- Reuse the outgoing session rwsem for FLB serialization (Mike).
  Cache each FLB slot and take the registration lock once per session.
- Allow COMMIT after freeze and propagate serialization errors (Mike).
- Drop the unnecessary copyout to avoid -EFAULT after commit.
- At kexec, reserve slots and freeze files before committing any more
  sessions. Restore the iterator and block counts on failure.
- Clarify commit lifetime, rollback and concurrent file access (Mike).
- Test both COMMIT paths only in VMs and report actual return values.
- Verify that COMMIT preserves the memfd position captured by FREEZE.

Link: https://lore.kernel.org/all/20261118212845.2855249-1-pasha.tatashin@soleen.com/ # v6

Pasha Tatashin (6):
  liveupdate: Move file_set_ser handling to luo_session_serialize()
  liveupdate: luo_session: support incremental session serialization
  liveupdate: luo_flb: serialize outgoing FLBs incrementally
  liveupdate: Add LIVEUPDATE_SESSION_FREEZE ioctl to freeze sessions
    early
  selftests: liveupdate: Add unit tests for LIVEUPDATE_SESSION_FREEZE
  selftests: liveupdate: Test LIVEUPDATE_SESSION_FREEZE across kexec

 Documentation/userspace-api/liveupdate.rst    |   9 +
 include/linux/kho/block.h                     |   2 +-
 include/linux/liveupdate.h                    |   6 +-
 include/uapi/linux/liveupdate.h               |  47 +++-
 kernel/liveupdate/kho_block.c                 |  27 +--
 kernel/liveupdate/luo_core.c                  |  21 +-
 kernel/liveupdate/luo_file.c                  | 121 +++++-----
 kernel/liveupdate/luo_flb.c                   |  91 ++++----
 kernel/liveupdate/luo_internal.h              |  21 +-
 kernel/liveupdate/luo_session.c               | 207 ++++++++++++++----
 mm/memfd_luo.c                                |   5 +-
 .../liveupdate/lib/include/libliveupdate.h    |   1 +
 .../selftests/liveupdate/lib/lu_utils.c       |  13 ++
 .../testing/selftests/liveupdate/liveupdate.c |  48 ++++
 .../selftests/liveupdate/luo_multi_session.c  | 150 ++++++++++++-
 15 files changed, 571 insertions(+), 198 deletions(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
-- 
2.98.0.rc2.307.g244b56dba8-goog

