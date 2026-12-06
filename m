Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573192;
	b=KbN1pnks3pv98833BP6h4/jkEvCAnpt58hTgdtJ5+etSiPw6DtU7vvjymBT/96IhcW5G
	 Q9U19kL9OAmGv6A0Ugl4B8XJnKoj9Faips5UK8Nnd7JuRHIzOR2FwTeCTe09AUPBGcqhL
	 xhzaNZ51S7gVoaI1LsvSwqzCFvnCxCMhozqKuYNXt0pBQgDgc1m6kASvkxcxGrmm54Qad
	 EWNVQ1tLKhV7gnLLlxP5hM5oqOcDUrbkCUeL+ncn471Khxy/AKlTHIjRudigDQ73ymsqK
	 qHXT+xReTdIOzeXoScr35EH5y3RJI85LwIns5i73SU+9RR+8Vf0ej9/Pqm3pqsMWYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2lXt9agc4x9yMbCXgjcy05t62LwtEfKaoEYR+rRG0Ww=;
	b=FjDTIw15CtzUWHfks+5MS9QSa3ksre6N6VzIRsheOO78OGxxNTePRjjeA4dWGvKXTy7n
	 ujg/B/1D0cjt5dJorK16KiiIDMo4NObi34sm3/292qG8i2Y/1CtaMooQpVSygiXDEtRp+
	 /mxCqSwh8FvBE8k1LvSEe3CaQ9Z4vfxlTmMSaLGDMxiIUlam6wV4TMsRqIzQ0Df/Aqlx6
	 9jYw4Zl1E9gmQVorhZFuq0XLYNw892mZyBVRv0MNOyiZI8U4wv2YWM4Z4XUrCBUkXRtZr
	 2B6lNlG+8QASiXt3RFPgEOLfak52tI8V5+T5QQ2qyZpR+PFn8AsVFj6xy3gmsuC1V9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IeMhLJm8;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4EEC606A31F
	for <linux-api@vger.kernel.org>; Sun,  6 Dec 2026 16:06:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4EEC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IeMhLJm8
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a42b34e930so2188224f8f.2
        for <linux-api@vger.kernel.org>; Sun, 06 Dec 2026 08:06:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573190; x=1797177990; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2lXt9agc4x9yMbCXgjcy05t62LwtEfKaoEYR+rRG0Ww=;
        b=IeMhLJm8L5W1F43hs6KgwURi84onWsHtDp4jggLtPWKKFNaKeMPkyYhSA9PoZ6ny0f
         70hwCg2XKYiD7Ao80zgruaAvIWQHqXuhxti/9+OJLYbEWi2W956rdeQ/ZUm3Tl/bhMiN
         c6Bn7Ue3fgYcSOTUXZ2F4f8TgYbe5g9Y8ymBEMHF9DzcWizAyJFdpRbBJG3GMhwOGQUb
         rt8KNDW1Ilo8vQZXeLVjReu317nq5J7iwCq86h4nnX7k52X2357dTxUpLLM2zgqmIQy1
         4VV362U7xt5QXvMLtsuzTQd3c4lpwU21GjjK/Wjt5VhYJGWo0D0ynfCmIGZVB2WMti9Z
         0Dog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573190; x=1797177990;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2lXt9agc4x9yMbCXgjcy05t62LwtEfKaoEYR+rRG0Ww=;
        b=DpD+0rPx8btr/6AkV+/njVfRmMcNU+fGI0GwcrcwO4PzYOCdqmHsD4RWevNZ1+La8V
         3AmIsXRsB1qteIaOvUuKtk9pPDK6K4DzR9VYm4xlx+mN2TmCyOdQb0cuPEMum3d/BX8x
         M3y5N6sMZ80OXfL581217ERdcXkRpHPpMeLohQWEKNjjSNM7EXzfnxKTwZvegkI85EcD
         VRoZILsDa0qCuBkOTvrcrsrlzUJMCm+jvt2u8BmgEU0lH40sKTmMkpyU5aptr2o+9j9N
         meg8rzSlYR7rBqtU233B1+iWumJQ5hSolWG0uIsaMdgpJZe7ZHDPmOBvOio2FJRPKkPU
         NtuQ==
X-Forwarded-Encrypted: i=1; AL+hErH5htE2ty6NXSxPm/6B6TiBNQZlLucx1xuhDdDFdzq6gzyIvvhHgkFguTfRXU70/qM/l7tzVO4MbQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z86dxadETGzWNOOG6+lIoV/QiKzI8AYZ4qORHqSQfT9ZX0MZWlY
	MeLKoCmPyCcvXaxuNEWvVao9zyCcVOHJhDb2NfQqfaaXwSmNptCI+Uja
X-Gm-Gg: AZFdTZewYPaxik6SjgqRHqa/fk33ECFpS/szP6vMppJrFNc0KLCZIr3TFGXcM5LXcoz
	OzLG6kckriM7ispdD0tg197Q8XaqD/KyQjx4y4DW9aPwagXiZyo4tU9UDlPKWeQE/uAsz2Tmfpv
	BYs3Tj/SJnJrDcd8TEw/YRo6reZocDofin6Ve8PGnr2CG28brIbggWNCBN8H6CAvAhONsAzoX4R
	QzIQvhiSkvwEaYHFN28AR4XBqYggW5/hrWtbaTSTS1XtDJF7vcwWLSXfLq/MW5rAwA7MjMtbJOK
	vSwSyTqNXb6srOKTHeDpqjvsp6vbdhA98DWw86/rH3LdB+w4PKoegmla7XsRN3fUzRPWhvThtkL
	N7E7x06Xm0WBVCmv2veoB0HxVe8xbgkt3Gp6v1OjgOJREi1BcuaUFWZbFg2PRFibBEMPAX7PotF
	UBD3ogfx78oUwDlIhCWGOXcKHDeIqt+YHUx/tIKwDkD4NA/F4Qn8XiIt0xVhxqObzFO40Mankee
	8ABHcW0H0+IuMOEnF3F8H4fWGx7gbhfxnos3YEHViEitqaqPaqgPT8u613aMk+Y12I7xEKQTE1n
	/8Xfpbx2shjSl2mqQMWzXAj9R+iE8zvju0cnyJUdoycIPBLs0ZLe3htLj71aVzSQtq1sHPEv7S8
	=
X-Received: by 2002:a05:600c:848d:b0:4bb:694e:496c with SMTP id 5b1f17b1804b1-4bbeb8ae760mr146565475e9.22.1796573190143;
        Sun, 06 Dec 2026 08:06:30 -0800 (PST)
Received: from ?IPV6:2a0d:e487:419d:c934:db1f:58a0:980:8f76? ([2a0d:e487:419d:c934:db1f:58a0:980:8f76])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm408022845e9.1.2026.12.06.08.06.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 08:06:29 -0800 (PST)
Message-ID: <48cb7d1c-bf33-4c7c-ad9c-4c5ad54a70bf@gmail.com>
Date: Sun, 6 Dec 2026 17:06:27 +0100
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [libc-coord] [PATCH v9 14/14] selftests/futex: Expand for
 get_robust_list2()
To: libc-coord@lists.openwall.com, =?UTF-8?Q?Andr=C3=A9_Almeida?=
 <andrealmeid@igalia.com>, Ingo Molnar <mingo@redhat.com>,
 Peter Zijlstra <peterz@infradead.org>, Darren Hart <dvhart@infradead.org>,
 Davidlohr Bueso <dave@stgolabs.net>, Arnd Bergmann <arnd@arndb.de>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Waiman Long <longman@redhat.com>, Ryan Houdek <Sonicadvance1@gmail.com>,
 Florian Weimer <fweimer@redhat.com>, Thomas Gleixner <tglx@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-api@vger.kernel.org, kernel-dev@igalia.com
References: <20261204-tonyk-robust_futex-v9-0-743d68d488b5@igalia.com>
 <20261204-tonyk-robust_futex-v9-14-743d68d488b5@igalia.com>
Content-Language: en-US
From: Gabriel Ravier <gabravier@gmail.com>
In-Reply-To: <20261204-tonyk-robust_futex-v9-14-743d68d488b5@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/4/26 5:15 PM, André Almeida wrote:
> Reuse the same selftest for the original set_robust_list() syscall for
> the new set_robust_list2() syscall. Use kselftest variants feature to
> run the relevant tests for both interfaces. Create a new test case to
> get different lists from the same task.
> 
> Signed-off-by: André Almeida <andrealmeid@igalia.com>
> ---
>   .../selftests/futex/functional/robust_list.c       | 157 ++++++++++++++++++---
>   1 file changed, 136 insertions(+), 21 deletions(-)
> 
> diff --git a/tools/testing/selftests/futex/functional/robust_list.c b/tools/testing/selftests/futex/functional/robust_list.c
> index 8723f8a3606c..143e36473539 100644
> --- a/tools/testing/selftests/futex/functional/robust_list.c
> +++ b/tools/testing/selftests/futex/functional/robust_list.c
> @@ -51,6 +51,7 @@
>   
>   #ifndef SYS_set_robust_list2
>   # define SYS_set_robust_list2 473
> +# define SYS_get_robust_list2 474
>   
>   #define FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY	0x1
>   #define FUTEX_ROBUST_LIST2_FLAG_32BIT_ENTRY	0x2
> @@ -109,6 +110,12 @@ static int robust_list2_get_list_limit(void)
>   	return limit;
>   }
>   
> +static int get_robust_list2(int pid, struct robust_list_head **head,
> +			    unsigned int index, unsigned int flags)
> +{
> +	return syscall(SYS_get_robust_list2, pid, head, index, flags);
> +}
> +
>   static bool robust_list2_support(void)
>   {
>   	if (robust_list2_get_list_limit() == -1)
> @@ -230,6 +237,23 @@ static int modify_list(struct robust_list_head *head, int index)
>   	return set_robust_list2(head, index, 0);
>   }
>   
> +static int get_list(pid_t pid, struct robust_list_head **head, bool robust2, int index)
> +{
> +	int ret;
> +
> +	if (!robust2) {
> +		size_t len_ptr;
> +
> +		ret = get_robust_list(pid, head, &len_ptr);
> +		if (sizeof(**head) != len_ptr)
> +			return -EINVAL;
> +
> +		return ret;
> +	}
> +
> +	return get_robust_list2(pid, head, index, 0);
> +}
> +
>   /*
>    * A basic (and incomplete) mutex lock function with robustness
>    */
> @@ -431,40 +455,45 @@ TEST(test_set_robust_list2_inval)
>   /*
>    * Test get_robust_list with pid = 0, getting the list of the running thread
>    */
> -TEST(test_get_robust_list_self)
> +TEST_F(robust_api, test_get_robust_list_self)
>   {
>   	struct robust_list_head head, head2, *get_head;
> -	size_t head_size = sizeof(head), len_ptr;
> -	int ret;
> +	bool robust2 = variant->robust2;
> +	int ret, index = 0;
>   
> -	ret = set_robust_list(&head, head_size);
> -	ASSERT_EQ(ret, 0);
> +	ret = set_list(&head, robust2, 0);
> +	ASSERT_GE(ret, 0);
>   
> -	ret = get_robust_list(0, &get_head, &len_ptr);
> +	ret = get_list(0, &get_head, robust2, 0);
>   	ASSERT_EQ(ret, 0);
>   	ASSERT_EQ(get_head, &head);
> -	ASSERT_EQ(head_size, len_ptr);
>   
> -	ret = set_robust_list(&head2, head_size);
> -	ASSERT_EQ(ret, 0);
> +	ret = set_list(&head2, robust2, &index);
> +	ASSERT_GE(ret, 0);
>   
> -	ret = get_robust_list(0, &get_head, &len_ptr);
> +	ret = get_list(0, &get_head, robust2, index);
>   	ASSERT_EQ(ret, 0);
>   	ASSERT_EQ(get_head, &head2);
> -	ASSERT_EQ(head_size, len_ptr);
>   }
>   
> +struct child_arg_struct {
> +	struct robust_list_head *head;
> +	bool robust2;
> +};
> +
>   static int child_list(void *arg)
>   {
>   	struct child_args *cargs = arg;
>   	struct __test_metadata *_metadata = cargs->_metadata;
> -	struct robust_list_head *head = cargs->arg;
> +	struct child_arg_struct *child_arg = (struct child_arg_struct *) cargs->arg;
> +	struct robust_list_head *head = child_arg->head;
> +	bool robust2 = child_arg->robust2;
>   	int ret;
>   
>   	free(cargs);
>   
> -	ret = set_robust_list(head, sizeof(*head));
> -	ASSERT_EQ(ret, 0)
> +	ret = set_list(head, robust2, 0);
> +	ASSERT_GE(ret, 0)
>   		TH_LOG("set_robust_list error");
>   
>   	/*
> @@ -484,23 +513,25 @@ static int child_list(void *arg)
>    * parent
>    *   2) the child thread still alive when we try to get the list from it
>    */
> -TEST(test_get_robust_list_child)
> +TEST_F(robust_api, test_get_robust_list_child)
>   {
>   	struct robust_list_head head, *get_head;
> +	bool robust2 = variant->robust2;
> +	struct child_arg_struct child = {.robust2 = robust2, .head = &head};
>   	int ret, wstatus;
> -	size_t len_ptr;
>   	pid_t tid;
>   
> +
>   	ret = pthread_barrier_init(&barrier, NULL, 2);
>   	ret = pthread_barrier_init(&barrier2, NULL, 2);
>   	ASSERT_EQ(ret, 0);
>   
> -	tid = create_child(_metadata, &child_list, &head);
> +	tid = create_child(_metadata, &child_list, &child);
>   	ASSERT_NE(tid, -1);
>   
>   	pthread_barrier_wait(&barrier);
>   
> -	ret = get_robust_list(tid, &get_head, &len_ptr);
> +	ret = get_list(tid, &get_head, robust2, 0);
>   	ASSERT_EQ(ret, 0);
>   	ASSERT_EQ(&head, get_head);
>   
> @@ -1050,9 +1081,9 @@ static int child_lock_holder32(void *arg)
>   	struct child_args *cargs = arg;
>   	struct lock_struct32 *locks = cargs->arg;
>   	struct __test_metadata *_metadata = cargs->_metadata;
> -	struct robust_list_head32 *head;
> +	struct robust_list_head32 *head, *head_ptr;
>   	pid_t tid = gettid();
> -	int i, ret;
> +	int i, ret, index;
>   
>   	head = mmap((void *)0x10000, sizeof(*head), PROT_READ | PROT_WRITE,
>   		    MAP_FIXED_NOREPLACE | MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
> @@ -1065,10 +1096,15 @@ static int child_lock_holder32(void *arg)
>   	head->list.next = (uint32_t)(uintptr_t) &head->list;
>   	head->list_op_pending = (uint32_t)(uintptr_t) NULL;
>   
> -	ret = set_robust_list2((struct robust_list_head *) head, 0,
> +	index = set_robust_list2((struct robust_list_head *) head, 0,
>   				FUTEX_ROBUST_LIST2_FLAG_NEW_ENTRY |
>   				FUTEX_ROBUST_LIST2_FLAG_32BIT_ENTRY);
> +	ASSERT_GE(index, 0);
> +
> +	/* Test get list */
> +	ret = get_robust_list2(0, (struct robust_list_head **)&head_ptr, index, 0);
>   	ASSERT_GE(ret, 0);
> +	ASSERT_EQ(head, head_ptr);
>   
>   	/*
>   	 * Take all the locks and insert them in the list
> @@ -1181,4 +1217,83 @@ TEST(test_32bit_lists)
>   	munmap(locks, sizeof(*locks) * CHILD_NR);
>   }
>   
> +/*
> + * Test setting and getting multiple head lists
> + */
> +TEST(set_and_get_robust2)
> +{
> +	struct robust_list_head *head = NULL, *heads;
> +	int list_limit, ret, *index, i, j;
> +
> +	if (!robust_list2_support()) {
> +		SKIP(return, "robust_list2 not supported\n");
> +		return;
> +	}
> +
> +	list_limit = robust_list2_get_list_limit();
> +	ASSERT_GT(list_limit, 1);
> +
> +	heads = malloc(list_limit * sizeof(*heads));
> +	ASSERT_NE(heads, NULL);
> +
> +	index = malloc(list_limit * sizeof(*index));
> +	ASSERT_NE(index, NULL);
> +
> +	/*
> +	 * Insert various elements into the lists
> +	 */
> +	for (i = 0; i < list_limit; i++) {
> +		ret = set_list(&heads[i], true, &index[i]);
> +		ASSERT_GE(ret, 0);
> +		ASSERT_EQ(i, index[i]);
> +	}
> +
> +	for (i = 0; i < list_limit; i++) {
> +		ret = get_list(0, &head, true, index[i]);
> +		ASSERT_EQ(ret, 0);
> +		ASSERT_EQ(head, &heads[i]);
> +	}
> +
> +	/*
> +	 * Modify the list, adding the elements in the other ordering
> +	 */
> +	for (i = 0, j = list_limit; i < list_limit; i++, j--) {
> +		ret = modify_list(&heads[j], index[i]);

Accesses heads[list_limit] (off-by-one heap hosing) and never heads[0]

> +		ASSERT_EQ(ret, index[i]);
> +	}
> +
> +	for (i = 0, j = list_limit; i < list_limit; i++, j--) {
> +		ret = get_list(0, &head, true, index[i]);
> +		ASSERT_EQ(ret, 0);
> +		ASSERT_EQ(head, &heads[j]);
> +	}
> +
> +	/*
> +	 * Delete all elements
> +	 */
> +	for (i = 0; i < list_limit; i++) {
> +		ret = modify_list(NULL, index[i]);
> +		ASSERT_EQ(ret, index[i]);
> +	}
> +
> +	for (i = 0; i < list_limit; i++) {
> +		ret = get_list(0, &head, true, index[i]);
> +		ASSERT_EQ(ret, 0);
> +		ASSERT_EQ(head, NULL);
> +	}
> +
> +	/*
> +	 * Recreate the list. It should support the same number of elements as
> +	 * before, given that we just cleared the list.
> +	 */
> +	for (i = 0; i < list_limit; i++) {
> +		ret = set_list(&heads[i], true, &index[i]);
> +		ASSERT_EQ(ret, index[i]);
> +		ASSERT_EQ(i, index[i]);
> +	}
> +
> +	free(heads);
> +	free(index);
> +}
> +
>   TEST_HARNESS_MAIN
> 

