Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796344389;
	b=JJh3HybJOdf9YxQuXVv+F7FfSslnfjMUJ7MDxfJv12K9GqiB3D49QTAQA2tvOhiUamaq
	 z4q0sxLyyj9YDtBtu9sAxm35xLno+E+K+HF7CLVm+T1hLWMEsPbMwfhQOGS+xXor5Op3Q
	 Gp/Arm2+3GyI5vgmeKa9mj/sE7lipnLqtjIVLENFJLxWHHMizqmM2AVvGm+68ZFrYQFWH
	 rIBg5JmxH0CeNB94Ag7nkdIt6Bi3bBdfVvWuFG6Rcty8HsYor0QRx5pQcyiCyop8RQO9K
	 IxQEJwoNN8mR90sE2LczWF6ZaUbzf79p+5mwV039yNhus0c2vsl12a4tUKugxqi2xuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796344389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Developer-Key:X-Developer-Signature:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=NpUFnNOZOX90r+KvwBLjQRgyClEbayV/RBqJtVL8kmQ=;
	b=LF9DZdwp7RRafmIT9wsmZ2lNkbHcS+/NP/VWhL3EdHqGgF7VeoaYypK9SIA7EvB/Hjvb
	 N1Ku4B4Dl1UDjZeng9nW3c4XFLxipZGWijYmu6EYt6gBZcGyvDjUtwxcW9PhvaVgwmJ2P
	 huetBnHOhEuIR4TmCkryK+hWL3AXPHX85viAKQXDxbJofcA8OhtrWR4emDXewleS+5Q9t
	 saYMFSLdrVkZHw/srklbuZN4HjxwwlvurwQGGXiOhmLIg3Y8pyxcguak+XxO8CT/0RVDe
	 vqKiCCGGpLFfIaTmm2uoayjTi4Kxq/qSoHeLNr9U0iE9FxHgz03PLUX+ohYJOQ81rrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--grahalt.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ud2k9NnR;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB2E0606A69A
	for <linux-api@vger.kernel.org>; Fri,  4 Dec 2026 00:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB2E0606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--grahalt.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ud2k9NnR
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b0a13ae043so209646a91.0
        for <linux-api@vger.kernel.org>; Thu, 03 Dec 2026 16:33:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796344388; x=1796949188; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NpUFnNOZOX90r+KvwBLjQRgyClEbayV/RBqJtVL8kmQ=;
        b=Ud2k9NnRLMwt+nNmBV1Tkv/Lw+ZL1dnDIQph2H3hylXXoQMCRyNDZ1ybVl2Omc+NT6
         7wL3TjxdUV/BZCHErpncOvSXen125wtW4rYC72P/uptutsVt2oFg73HZS+R8q+GUrH9h
         HmCWRu1aSkxPTH/MXN4l3SS3+lsyCmXpSpmbklhe7Q6aLtYDnsBsrHOk5VdQZQEvxJl+
         q7mDvRc/FYh55iV9D+Ai5I9CVMiB2pjJ0Uc88j908PAHj3Be1Kint5i6P+4wsJrNWljf
         ddhSy/uv50XgLNqNFbkTOCljvkIML/Ddzccg15IIYUNlgcZXn8MBAZetY5uKkUWjo+K9
         ws5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796344388; x=1796949188;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NpUFnNOZOX90r+KvwBLjQRgyClEbayV/RBqJtVL8kmQ=;
        b=oPO0LLHtQnxJZ6yxHqyO+H//e2yDFYG7Yj2f+vAD1lAnP43Yvxba9btrKJAXbVx7/b
         hLElI/775Rx4OWdtXH6Eg83eaFMspewQbcpv+oBcUnuV4VY6TjZC2NYM+xH/AnBHHXe4
         PVaFZxInxzQt3auTjVhRda+/MzcOZqFpfs4UCjONRFPgUxSDzaodUoW6D99zS230zrbd
         tvELRx/b4zbvNPXfjXqzy9an/305hwgIhNiD6KbAfY0xAFQBxt5o11AKoTJji4lpn9ay
         vkI51Ieo2Cf0AxZA1SECFQEokoh34LHS8LtRgH9d99uO/661Zu9YqjsRn4yeJnefbdNZ
         TB8A==
X-Forwarded-Encrypted: i=1; AL+hErFhP1aL733qnzm36nzc9MBrZRCU+JW4WDHbsW53QRAyG85d3VAyuw6xEU9qCFBgn4tpHthzBYQu9/Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Tmr2sI7TdjZfRwm0wumbTI28hq/4+tJo7FW37dBYY6L8C8n/v
	DwfebCzxAFBWYdlyZlik0cCjPI9O+jOxFUuMwPPrRBHAyxEGGATeJl5uYHPwwiAGC+gWEehtb0N
	70I8ZEdJRNA==
X-Received: from pjbnw16.prod.google.com ([2002:a17:90b:2550:b0:3b1:9f5f:c943])
 (user=grahalt job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:4d10:b0:3b3:b417:607d
 with SMTP id 98e67ed59e1d1-3b5e0649161mr218014a91.18.1796344387844; Thu, 03
 Dec 2026 16:33:07 -0800 (PST)
Date: Fri, 04 Dec 2026 00:32:48 +0000
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
X-Developer-Key: i=grahalt@google.com; a=ed25519; pk=Fdl8UB2iAFT3+RcdOulskhAYycOow7vcBsXiopOEuZQ=
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796344384; l=15381;
 i=grahalt@google.com; s=20261202; h=from:subject:message-id;
 bh=mnfXuYwLF+9CBi9FUaBC83ygI9G29xyvslPyWBrYM70=; b=hnw82uOSmojBhVjbH/81P7jC+7mkNx7at8sE1Pjr9PY5mOsGwWno6iJhp+L5Z4yswHfnnb9OW
 TpvCTqKMk5VA9oNt2UWw/+ZBpGWklQvq5+rzCUaytw1ksd65CdoFGpu
X-Mailer: b4 0.14.3
Message-ID: <20261204-rust-binder-thread-spindown-v1-3-8702c42d4437@google.com>
Subject: [PATCH 3/4] selftests/binderfs: extract shared namespace and mount helpers
From: Nicholas Giunta <grahalt@google.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Carlos Llamas <cmllamas@google.com>, 
	Alice Ryhl <aliceryhl@google.com>, 
	"=?utf-8?q?Arve_Hj=C3=B8nnev=C3=A5g?=" <arve@android.com>, Todd Kjos <tkjos@android.com>, 
	Christian Brauner <brauner@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Lyude Paul <lyude@redhat.com>, Daniel Almeida <daniel.almeida@collabora.com>, 
	"=?utf-8?q?Onur_=C3=96zkan?=" <work@onurozkan.dev>, 
	"=?utf-8?q?Bj=C3=B6rn_Roy_Baron?=" <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, 
	Andreas Hindborg <a.hindborg@kernel.org>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-api@vger.kernel.org, Nicholas Giunta <grahalt@google.com>
Content-Type: text/plain; charset="utf-8"

Extract the duplicated user-namespace entry, binderfs mount/unmount, and
binder-control device allocation logic into reusable helpers
(enter_userns(), binderfs_mount(), binderfs_umount(), and
binderfs_add_device()) and convert __do_binderfs_test(),
binderfs_stress, binderfs_test_privileged, and
binderfs_test_unprivileged to use them.

Since kselftest_harness already runs each TEST() in an isolated child
process, enter_userns() sets up single-ID uid/gid mappings in-process
without an extra fork()/socketpair() handshake. binderfs_mount() and
binderfs_umount() also ensure temporary mount directories are always
removed on both normal exit and ENODEV skip paths.

Also convert __do_binderfs_test() to return void and call SKIP() only on
-ENODEV, fixing a pre-existing issue where binderfs_test_privileged and
binderfs_test_unprivileged turned any non-ENODEV failure inside
__do_binderfs_test() into a SKIP.

This prepares binderfs_test.c for adding idle timeout selftests without
duplicating namespace and binderfs setup boilerplate.

Assisted-by: Gemini
Signed-off-by: Nicholas Giunta <grahalt@google.com>
---
 .../selftests/filesystems/binderfs/binderfs_test.c | 395 ++++++++-------------
 1 file changed, 144 insertions(+), 251 deletions(-)

diff --git a/tools/testing/selftests/filesystems/binderfs/binderfs_test.c b/tools/testing/selftests/filesystems/binderfs/binderfs_test.c
index cd82c89f558f..7059bc9d25bd 100644
--- a/tools/testing/selftests/filesystems/binderfs/binderfs_test.c
+++ b/tools/testing/selftests/filesystems/binderfs/binderfs_test.c
@@ -12,11 +12,9 @@
 #include <sys/fsuid.h>
 #include <sys/ioctl.h>
 #include <sys/mount.h>
-#include <sys/socket.h>
 #include <sys/stat.h>
 #include <sys/sysinfo.h>
 #include <sys/types.h>
-#include <sys/wait.h>
 #include <unistd.h>
 #include <linux/android/binder.h>
 #include <linux/android/binderfs.h>
@@ -53,13 +51,70 @@ static void change_mountns(struct __test_metadata *_metadata)
 	}
 }
 
-static int __do_binderfs_test(struct __test_metadata *_metadata)
+static int binderfs_mount(char *mntpt, size_t len)
 {
-	int fd, ret, saved_errno, result = 1;
-	size_t len;
+	int err;
+
+	if (len < sizeof(P_tmpdir "/binderfs_XXXXXX"))
+		return -EINVAL;
+	memcpy(mntpt, P_tmpdir "/binderfs_XXXXXX",
+	       sizeof(P_tmpdir "/binderfs_XXXXXX"));
+	if (!mkdtemp(mntpt)) {
+		mntpt[0] = '\0';
+		return -errno;
+	}
+
+	if (mount(NULL, mntpt, "binder", 0, 0) < 0) {
+		err = errno;
+		rmdir(mntpt);
+		mntpt[0] = '\0';
+		return -err;
+	}
+
+	return 0;
+}
+
+static int binderfs_umount(char *mntpt)
+{
+	int ret = 0;
+
+	if (!mntpt[0])
+		return 0;
+	if (umount2(mntpt, MNT_DETACH) < 0)
+		ret = -errno;
+	if (rmdir(mntpt) < 0 && !ret)
+		ret = -errno;
+	mntpt[0] = '\0';
+	return ret;
+}
+
+static int binderfs_add_device(const char *mntpt, const char *name,
+			       struct binderfs_device *dev_out)
+{
+	char ctl_path[sizeof(P_tmpdir "/binderfs_XXXXXX/") + BINDERFS_MAX_NAME];
+	struct binderfs_device dev = { 0 };
+	int fd, ret, err;
+
+	snprintf(ctl_path, sizeof(ctl_path), "%s/binder-control", mntpt);
+	fd = open(ctl_path, O_RDONLY | O_CLOEXEC);
+	if (fd < 0)
+		return -errno;
+
+	snprintf(dev.name, sizeof(dev.name), "%s", name);
+	ret = ioctl(fd, BINDER_CTL_ADD, &dev);
+	err = ret < 0 ? -errno : 0;
+	close(fd);
+	if (!err && dev_out)
+		*dev_out = dev;
+	return err;
+}
+
+static void __do_binderfs_test(struct __test_metadata *_metadata)
+{
+	int fd, ret, saved_errno;
 	struct binderfs_device device = { 0 };
 	struct binder_version version = { 0 };
-	char binderfs_mntpt[] = P_tmpdir "/binderfs_XXXXXX",
+	char binderfs_mntpt[sizeof(P_tmpdir "/binderfs_XXXXXX")],
 		device_path[sizeof(P_tmpdir "/binderfs_XXXXXX/") + BINDERFS_MAX_NAME];
 	static const char * const binder_features[] = {
 		"oneway_spam_detection",
@@ -70,39 +125,19 @@ static int __do_binderfs_test(struct __test_metadata *_metadata)
 
 	change_mountns(_metadata);
 
-	EXPECT_NE(mkdtemp(binderfs_mntpt), NULL) {
-		TH_LOG("%s - Failed to create binderfs mountpoint",
-			strerror(errno));
-		goto out;
-	}
-
-	ret = mount(NULL, binderfs_mntpt, "binder", 0, 0);
-	EXPECT_EQ(ret, 0) {
-		if (errno == ENODEV)
-			SKIP(goto out, "binderfs missing");
-		TH_LOG("%s - Failed to mount binderfs", strerror(errno));
-		goto rmdir;
+	ret = binderfs_mount(binderfs_mntpt, sizeof(binderfs_mntpt));
+	if (ret == -ENODEV)
+		SKIP(return, "The Android binderfs filesystem is not available");
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("%s - Failed to mount binderfs", strerror(-ret));
 	}
 
 	/* success: binderfs mounted */
 
-	memcpy(device.name, "my-binder", strlen("my-binder"));
-
-	snprintf(device_path, sizeof(device_path), "%s/binder-control", binderfs_mntpt);
-	fd = open(device_path, O_RDONLY | O_CLOEXEC);
-	EXPECT_GE(fd, 0) {
-		TH_LOG("%s - Failed to open binder-control device",
-			strerror(errno));
-		goto umount;
-	}
-
-	ret = ioctl(fd, BINDER_CTL_ADD, &device);
-	saved_errno = errno;
-	close(fd);
-	errno = saved_errno;
-	EXPECT_GE(ret, 0) {
+	ret = binderfs_add_device(binderfs_mntpt, "my-binder", &device);
+	EXPECT_EQ(ret, 0) {
 		TH_LOG("%s - Failed to allocate new binder device",
-			strerror(errno));
+			strerror(-ret));
 		goto umount;
 	}
 
@@ -169,39 +204,12 @@ static int __do_binderfs_test(struct __test_metadata *_metadata)
 	}
 
 	/* success: binder feature files found */
-	result = 0;
 
 umount:
-	ret = umount2(binderfs_mntpt, MNT_DETACH);
-	EXPECT_EQ(ret, 0) {
-		TH_LOG("%s - Failed to unmount binderfs", strerror(errno));
-	}
-rmdir:
-	ret = rmdir(binderfs_mntpt);
+	ret = binderfs_umount(binderfs_mntpt);
 	EXPECT_EQ(ret, 0) {
-		TH_LOG("%s - Failed to rmdir binderfs mount", strerror(errno));
-	}
-out:
-	return result;
-}
-
-static int wait_for_pid(pid_t pid)
-{
-	int status, ret;
-
-again:
-	ret = waitpid(pid, &status, 0);
-	if (ret == -1) {
-		if (errno == EINTR)
-			goto again;
-
-		return -1;
+		TH_LOG("%s - Failed to unmount/rmdir binderfs", strerror(-ret));
 	}
-
-	if (!WIFEXITED(status))
-		return -1;
-
-	return WEXITSTATUS(status);
 }
 
 static int setid_userns_root(void)
@@ -222,17 +230,6 @@ enum idmap_type {
 	GID_MAP,
 };
 
-static ssize_t read_nointr(int fd, void *buf, size_t count)
-{
-	ssize_t ret;
-again:
-	ret = read(fd, buf, count);
-	if (ret < 0 && errno == EINTR)
-		goto again;
-
-	return ret;
-}
-
 static ssize_t write_nointr(int fd, const void *buf, size_t count)
 {
 	ssize_t ret;
@@ -292,67 +289,27 @@ static int write_id_mapping(enum idmap_type type, pid_t pid, const char *buf,
 	return 0;
 }
 
-static void change_userns(struct __test_metadata *_metadata, int syncfds[2])
-{
-	int ret;
-	char buf;
-
-	close_prot_errno_disarm(syncfds[1]);
-
-	ret = unshare(CLONE_NEWUSER);
-	ASSERT_EQ(ret, 0) {
-		TH_LOG("%s - Failed to unshare user namespace",
-			strerror(errno));
-	}
-
-	ret = write_nointr(syncfds[0], "1", 1);
-	ASSERT_EQ(ret, 1) {
-		TH_LOG("write_nointr() failed");
-	}
-
-	ret = read_nointr(syncfds[0], &buf, 1);
-	ASSERT_EQ(ret, 1) {
-		TH_LOG("read_nointr() failed");
-	}
-
-	close_prot_errno_disarm(syncfds[0]);
-
-	ASSERT_EQ(setid_userns_root(), 0) {
-		TH_LOG("setid_userns_root() failed");
-	}
-}
-
-static void change_idmaps(struct __test_metadata *_metadata, int syncfds[2], pid_t pid)
+static int enter_userns(void)
 {
-	int ret;
-	char buf;
-	char id_map[4096];
+	uid_t uid = getuid();
+	gid_t gid = getgid();
+	char id_map[64];
 
-	close_prot_errno_disarm(syncfds[0]);
+	if (unshare(CLONE_NEWUSER) < 0)
+		return -errno;
 
-	ret = read_nointr(syncfds[1], &buf, 1);
-	ASSERT_EQ(ret, 1) {
-		TH_LOG("read_nointr() failed");
-	}
+	snprintf(id_map, sizeof(id_map), "0 %u 1\n", uid);
+	if (write_id_mapping(UID_MAP, getpid(), id_map, strlen(id_map)) < 0)
+		return errno ? -errno : -EIO;
 
-	snprintf(id_map, sizeof(id_map), "0 %d 1\n", getuid());
-	ret = write_id_mapping(UID_MAP, pid, id_map, strlen(id_map));
-	ASSERT_EQ(ret, 0) {
-		TH_LOG("write_id_mapping(UID_MAP) failed");
-	}
+	snprintf(id_map, sizeof(id_map), "0 %u 1\n", gid);
+	if (write_id_mapping(GID_MAP, getpid(), id_map, strlen(id_map)) < 0)
+		return errno ? -errno : -EIO;
 
-	snprintf(id_map, sizeof(id_map), "0 %d 1\n", getgid());
-	ret = write_id_mapping(GID_MAP, pid, id_map, strlen(id_map));
-	ASSERT_EQ(ret, 0) {
-		TH_LOG("write_id_mapping(GID_MAP) failed");
-	}
+	if (setid_userns_root() < 0)
+		return errno ? -errno : -EPERM;
 
-	ret = write_nointr(syncfds[1], "1", 1);
-	ASSERT_EQ(ret, 1) {
-		TH_LOG("write_nointr() failed");
-	}
-
-	close_prot_errno_disarm(syncfds[1]);
+	return 0;
 }
 
 struct __test_metadata *_thread_metadata;
@@ -380,116 +337,79 @@ static void *binder_version_thread(void *data)
 TEST(binderfs_stress)
 {
 	int fds[1000];
-	int syncfds[2];
-	pid_t pid;
-	int fd, ret;
-	size_t len;
-	struct binderfs_device device = { 0 };
-	char binderfs_mntpt[] = P_tmpdir "/binderfs_XXXXXX",
+	int i, j, k, nthreads, ret;
+	pthread_attr_t attr;
+	pthread_t threads[DEFAULT_THREADS];
+	char binderfs_mntpt[sizeof(P_tmpdir "/binderfs_XXXXXX")],
 		device_path[sizeof(P_tmpdir "/binderfs_XXXXXX/") + BINDERFS_MAX_NAME];
 
-	ret = socketpair(PF_LOCAL, SOCK_STREAM | SOCK_CLOEXEC, 0, syncfds);
+	ret = enter_userns();
 	ASSERT_EQ(ret, 0) {
-		TH_LOG("%s - Failed to create socket pair", strerror(errno));
+		TH_LOG("%s - Failed to enter user namespace", strerror(-ret));
 	}
+	change_mountns(_metadata);
 
-	pid = fork();
-	ASSERT_GE(pid, 0) {
-		TH_LOG("%s - Failed to fork", strerror(errno));
-		close_prot_errno_disarm(syncfds[0]);
-		close_prot_errno_disarm(syncfds[1]);
+	ret = binderfs_mount(binderfs_mntpt, sizeof(binderfs_mntpt));
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("%s - Failed to mount binderfs (check CONFIG_ANDROID_BINDER_IPC_RUST)",
+		       strerror(-ret));
 	}
 
-	if (pid == 0) {
-		int i, j, k, nthreads;
-		pthread_attr_t attr;
-		pthread_t threads[DEFAULT_THREADS];
-		change_userns(_metadata, syncfds);
-		change_mountns(_metadata);
+	for (i = 0; i < ARRAY_SIZE(fds); i++) {
+		char name[16];
 
-		ASSERT_NE(mkdtemp(binderfs_mntpt), NULL) {
-			TH_LOG("%s - Failed to create binderfs mountpoint",
-				strerror(errno));
-		}
-
-		ret = mount(NULL, binderfs_mntpt, "binder", 0, 0);
+		snprintf(name, sizeof(name), "%d", i);
+		ret = binderfs_add_device(binderfs_mntpt, name, NULL);
 		ASSERT_EQ(ret, 0) {
-			TH_LOG("%s - Failed to mount binderfs, check if CONFIG_ANDROID_BINDER_IPC_RUST is enabled in the running kernel",
-				strerror(errno));
+			TH_LOG("%s - Failed to allocate new binder device",
+			       strerror(-ret));
 		}
 
-		for (int i = 0; i < ARRAY_SIZE(fds); i++) {
-
-			snprintf(device_path, sizeof(device_path),
-				 "%s/binder-control", binderfs_mntpt);
-			fd = open(device_path, O_RDONLY | O_CLOEXEC);
-			ASSERT_GE(fd, 0) {
-				TH_LOG("%s - Failed to open binder-control device",
-					strerror(errno));
-			}
-
-			memset(&device, 0, sizeof(device));
-			snprintf(device.name, sizeof(device.name), "%d", i);
-			ret = ioctl(fd, BINDER_CTL_ADD, &device);
-			close_prot_errno_disarm(fd);
-			ASSERT_EQ(ret, 0) {
-				TH_LOG("%s - Failed to allocate new binder device",
-					strerror(errno));
-			}
-
-			snprintf(device_path, sizeof(device_path), "%s/%d",
-				 binderfs_mntpt, i);
-			fds[i] = open(device_path, O_RDONLY | O_CLOEXEC);
-			ASSERT_GE(fds[i], 0) {
-				TH_LOG("%s - Failed to open binder device", strerror(errno));
-			}
+		snprintf(device_path, sizeof(device_path), "%s/%s",
+			 binderfs_mntpt, name);
+		fds[i] = open(device_path, O_RDONLY | O_CLOEXEC);
+		ASSERT_GE(fds[i], 0) {
+			TH_LOG("%s - Failed to open binder device",
+			       strerror(errno));
 		}
+	}
 
-		ret = umount2(binderfs_mntpt, MNT_DETACH);
-		ASSERT_EQ(ret, 0) {
-			TH_LOG("%s - Failed to unmount binderfs", strerror(errno));
-			rmdir(binderfs_mntpt);
-		}
-
-		nthreads = get_nprocs_conf();
-		if (nthreads > DEFAULT_THREADS)
-			nthreads = DEFAULT_THREADS;
-
-		_thread_metadata = _metadata;
-		pthread_attr_init(&attr);
-		for (k = 0; k < ARRAY_SIZE(fds); k++) {
-			for (i = 0; i < nthreads; i++) {
-				ret = pthread_create(&threads[i], &attr, binder_version_thread, INT_TO_PTR(fds[k]));
-				if (ret) {
-					TH_LOG("%s - Failed to create thread %d",
-						strerror(errno), i);
-					break;
-				}
-			}
-
-			for (j = 0; j < i; j++) {
-				void *fdptr = NULL;
-
-				ret = pthread_join(threads[j], &fdptr);
-				if (ret)
-					TH_LOG("%s - Failed to join thread %d for fd %d",
-						strerror(errno), j, PTR_TO_INT(fdptr));
+	ret = binderfs_umount(binderfs_mntpt);
+	ASSERT_EQ(ret, 0) {
+		TH_LOG("%s - Failed to unmount/rmdir binderfs", strerror(-ret));
+	}
+
+	nthreads = get_nprocs_conf();
+	if (nthreads > DEFAULT_THREADS)
+		nthreads = DEFAULT_THREADS;
+
+	_thread_metadata = _metadata;
+	pthread_attr_init(&attr);
+	for (k = 0; k < ARRAY_SIZE(fds); k++) {
+		for (i = 0; i < nthreads; i++) {
+			ret = pthread_create(&threads[i], &attr,
+					     binder_version_thread,
+					     INT_TO_PTR(fds[k]));
+			if (ret) {
+				TH_LOG("%s - Failed to create thread %d",
+				       strerror(errno), i);
+				break;
 			}
 		}
-		pthread_attr_destroy(&attr);
 
-		for (k = 0; k < ARRAY_SIZE(fds); k++)
-			close(fds[k]);
+		for (j = 0; j < i; j++) {
+			void *fdptr = NULL;
 
-		exit(EXIT_SUCCESS);
+			ret = pthread_join(threads[j], &fdptr);
+			if (ret)
+				TH_LOG("%s - Failed to join thread %d for fd %d",
+				       strerror(errno), j, PTR_TO_INT(fdptr));
+		}
 	}
+	pthread_attr_destroy(&attr);
 
-	change_idmaps(_metadata, syncfds, pid);
-
-	ret = wait_for_pid(pid);
-	ASSERT_EQ(ret, 0) {
-		TH_LOG("wait_for_pid() failed");
-	}
+	for (k = 0; k < ARRAY_SIZE(fds); k++)
+		close(fds[k]);
 }
 
 TEST(binderfs_test_privileged)
@@ -497,45 +417,18 @@ TEST(binderfs_test_privileged)
 	if (geteuid() != 0)
 		SKIP(return, "Tests are not run as root. Skipping privileged tests");
 
-	if (__do_binderfs_test(_metadata))
-		SKIP(return, "The Android binderfs filesystem is not available");
+	__do_binderfs_test(_metadata);
 }
 
 TEST(binderfs_test_unprivileged)
 {
-	int ret;
-	int syncfds[2];
-	pid_t pid;
+	int ret = enter_userns();
 
-	ret = socketpair(PF_LOCAL, SOCK_STREAM | SOCK_CLOEXEC, 0, syncfds);
 	ASSERT_EQ(ret, 0) {
-		TH_LOG("%s - Failed to create socket pair", strerror(errno));
-	}
-
-	pid = fork();
-	ASSERT_GE(pid, 0) {
-		close_prot_errno_disarm(syncfds[0]);
-		close_prot_errno_disarm(syncfds[1]);
-		TH_LOG("%s - Failed to fork", strerror(errno));
-	}
-
-	if (pid == 0) {
-		change_userns(_metadata, syncfds);
-		if (__do_binderfs_test(_metadata))
-			exit(2);
-		exit(EXIT_SUCCESS);
+		TH_LOG("%s - Failed to enter user namespace", strerror(-ret));
 	}
 
-	change_idmaps(_metadata, syncfds, pid);
-
-	ret = wait_for_pid(pid);
-	if (ret) {
-		if (ret == 2)
-			SKIP(return, "The Android binderfs filesystem is not available");
-		ASSERT_EQ(ret, 0) {
-			TH_LOG("wait_for_pid() failed");
-		}
-	}
+	__do_binderfs_test(_metadata);
 }
 
 TEST_HARNESS_MAIN

-- 
2.56.1.915.g69d5ec7298-goog

