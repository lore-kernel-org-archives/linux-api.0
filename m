Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208342;
	b=QVb+/2gdr3g9M+2zXEiu/1SAIvoOcAAio/0xIOjQSNUF23TV+gYZSrop0k/yPXpXacAc
	 4hbcQ9Buc+f6SRU8omWvFBDotVxlFWwZWd1hQZg2w8cmOEjeehlF3yQOOzapxFRoXqir4
	 u43JNXAQDcFALP5sj7bzklMBf/PKR4v7KWPbhdjJVtFlrRxS8j5gjoyeRp9JMA7EkntK/
	 y2hQVq+T/OMB36vI19w50TUUdvWTqb3cWHFsO0IkfY5MEuC69iW3PmSWxGSFWUP1YF6iH
	 JgxfWzTlMWXfHAURB93ubPA0dIK+8G1nDY1egy1twd4tbI3oRtQ9XTI+J4e8qlTgJXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208342;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=PAIup+rBV+79NrBsoQrtrAUxhHcJJPlCVIjFyWfOKjc=;
	b=CwhZQN6skUF9ihr5YeIbDBgbJYPXy9HBymCsWw0NmWdbjqV5Dup/ByZbvDg/zwYOsewj
	 lXOgQXiqdZnDT/tlVRAE7BVRzkkb4htVm6ld9WsmzicBjlGLt7a1OSy+Jv6AMLE8VeYWJ
	 pzLu0gPNHj7bK2lb3FcY2z1QJ2XhDixfdO+aJ/UsACdaRJrtjKtmTECOmpKb+TX1z/4IF
	 L7Xg6rhazTVoy/tmZbWpeYmPbLwjPE9H1OODoCXzDteOOPZdjw6SOTtPAxRSymThjT14m
	 /RubsiK99xs9E2VuMIBXIjf4nJxfK4/qU43R4a/pK3WAYgkg99mcWkYU7MKBNy5pCyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdIWFTbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC9AB606A330;
	Wed,  2 Dec 2026 10:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bdIWFTbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 650A21F00923;
	Wed,  2 Dec 2026 10:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796208342;
	bh=PAIup+rBV+79NrBsoQrtrAUxhHcJJPlCVIjFyWfOKjc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=bdIWFTbPMfTfy04vzXFN/O7ARqjzdc7NRhd88dShWJeFKbal7xodcbVAVqkFdL/Wx
	 5vDAKTKFtCZs7QAMoH2U+1M7YxGctD/TNW6QemYpl2rUpHjwKVbL8bKclMqF7tsFLD
	 86GQxq2EsrS5TXiLS6eVmGhhZ8o9WKvs8FmuZ8Inq8zZn1IvEKFtjlUll1RNnU885B
	 jLy/t98sfgb+oACxoSMmU9l0ocziIHpgEpWCzb28+7ZqOG3eLhWM3PVqKIQ1F6GYFe
	 iiOpjFZYStvEKU54IuCZAqdFi3R0/r8SfwApr5gF0u5PhcYAfT6plUb3Pr3bptBe/A
	 yQHAbM8r4AeQA==
From: Pratyush Yadav <pratyush@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>,  Mike Rapoport
 <rppt@kernel.org>,  Pratyush Yadav <pratyush@kernel.org>,  Shuah Khan
 <shuah@kernel.org>,  Shuah Khan <skhan@linuxfoundation.org>,
  linux-kselftest@vger.kernel.org,  kexec@lists.infradead.org,
  linux-kernel@vger.kernel.org,  linux-api@vger.kernel.org
Subject: Re: [PATCH 2/2] selftests/liveupdate: Test ENOTTY for unknown ioctl
 numbers
In-Reply-To: <77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
	(Chris Down's message of "Tue, 01 Dec 2026 22:53:46 -0800")
References: <cover.1796194107.git.chris@chrisdown.name>
	<77e3a5054b47829fd1ad103cef19fb57d93fd570.1796194107.git.chris@chrisdown.name>
Date: Wed, 02 Dec 2026 10:45:38 +0000
Message-ID: <2vxzqzg0ufjh.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Tue, Dec 01 2026, Chris Down wrote:

> Check that command numbers outside the ioctl tables of /dev/liveupdate
> and of a session fd fail with ENOTTY, not EINVAL.
>
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  .../testing/selftests/liveupdate/liveupdate.c | 35 +++++++++++++++++++
>  1 file changed, 35 insertions(+)
>
> diff --git a/tools/testing/selftests/liveupdate/liveupdate.c b/tools/testing/selftests/liveupdate/liveupdate.c
> index 2dedd5fc2534..8df62fda4710 100644
> --- a/tools/testing/selftests/liveupdate/liveupdate.c
> +++ b/tools/testing/selftests/liveupdate/liveupdate.c
> @@ -530,4 +530,39 @@ TEST_F(liveupdate_device, preserve_many_files)
>  	ASSERT_EQ(close(session_fd), 0);
>  }
>  
> +/*
> + * Test Case: Unknown IOCTL Numbers
> + *
> + * Verifies that command numbers outside the ioctl tables of /dev/liveupdate
> + * and of a session fd fail with ENOTTY, not EINVAL, which is reserved for a
> + * known command with a bad argument.
> + */
> +TEST_F(liveupdate_device, unknown_ioctl_number)
> +{
> +	char buf[64] = {};
> +	int session_fd;
> +
> +	self->fd1 = open(LIVEUPDATE_DEV, O_RDWR);
> +	if (self->fd1 < 0 && errno == ENOENT)
> +		SKIP(return, "%s does not exist", LIVEUPDATE_DEV);
> +	ASSERT_GE(self->fd1, 0);
> +
> +	session_fd = luo_create_session(self->fd1, "unknown-ioctl-test");
> +	ASSERT_GE(session_fd, 0);
> +
> +	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(self->fd1, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);

Why 0x3f and 0xff? I assume you use this because
LIVEUPDATE_CMD_SESSION_BASE is 0x40, so you want to test for a command
before and after the base. This makes sense for a session FD, but for
/dev/liveupdate, LIVEUPDATE_CMD_BASE is 0x00, so both 0x3f and 0xff
would test for the same condition, right?

Also, please give these numbers a name. Otherwise we will forget why
these were used in the first place.

> +
> +	EXPECT_LT(ioctl(session_fd, TCGETS, buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0x3f), buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +	EXPECT_LT(ioctl(session_fd, _IO(LIVEUPDATE_IOCTL_TYPE, 0xff), buf), 0);
> +	EXPECT_EQ(errno, ENOTTY);
> +
> +	ASSERT_EQ(close(session_fd), 0);
> +}
> +
>  TEST_HARNESS_MAIN

-- 
Regards,
Pratyush Yadav
