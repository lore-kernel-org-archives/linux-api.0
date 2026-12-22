Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797975030;
	b=AtIhbPsZyJNdDETYN+yzQlAjx1FvKXT6U7MlbxdmGW7UzZMGVsEMdsqStFBVU0AEf+NB
	 Jo4+hIlJwMlZsZ+XcoprDwiL1kmpEtkPAfiCOCD3oWGS/hg/sJsJNrPwnmVHRQBVgyJN5
	 soD1vtSg3vfq6aqScMEtlJf75wf/uEwQgVV9vU0P+8gmXgCXg7z8LiFEBZdjaFDsljYDe
	 MstllupJGh+C2nj5DV2z20Gzhy/lJwwvt7dRP8/JBpks8chRrtnd/unnwIKAO86eOBDLm
	 djrzTtjb8NCD+E8SYp1fwd1cahRAnuwiC7PdKfz7WaPqBWJ6IHTL/wKMiR4j5JLC/nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797975030;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:X-Mailer:References:
	 In-Reply-To;
	bh=IiBw146NYF5A/sYndjtuh7OLHGL4N5zbyosLo3PhPvQ=;
	b=HaTQsfVzoQyGz09tJg5tl/4uWrczgnfKathrBfzzQ2zB8T1SrV6AME1V1szPtzsYkGmZ
	 pxgDooLAeiUf/6R/wmAVJyGkQjN99X4n7nHKegpdyXFP7bjuuYhdsRstpcVbGIoaAY27q
	 eFVWBPwofYXdekbbvXoO1PChHQogg5CHKM+o1bKvMI66Xsb4aKPBAshAOs3gpiSV76nNS
	 v4S008hTd0ft3pWMuz94ZohYx/TtwN81H8xDqgOm//UEoF8d8pEHNnNNmNO/NlbGLjlAY
	 I90xldQYTBIvYpa61aMBTuSfMLlUWPASeC+49n82u5svE2J+sG6ypc3nYSc/ofjyeUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmNaAYjG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E1C3606A337;
	Tue, 22 Dec 2026 21:30:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmNaAYjG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ED581F000DE;
	Tue, 22 Dec 2026 21:30:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797975030;
	bh=IiBw146NYF5A/sYndjtuh7OLHGL4N5zbyosLo3PhPvQ=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=RmNaAYjG0DdV98DKCnoezp8lpC00n0D+BEl7OK5JMV8nAZfzS/ZT39jMD1ziTISqL
	 S1CEhm8kfjLu/BIkZg2S/wmGS/dFhoDpngxw7iHufWNCzSrlRZfgeJjoZ7j/ozswjU
	 OIpBNkXZdUnJKCv2okLXQpfKCZ+eby7pfjoNuRehnD7kdLvYpfFO4Yu94ILtclFp9t
	 tNMlVjZ7+lxvE/yqcHU2O81Z7TbgDs5PDrQ+KWhssjs2fXmKUlwoiITuIl4kMAiUge
	 LDahS0WAJAYzfKxcFBHVWsDdrYrLjApV+H65rrfqDHQHQ28ewCu+W9h37ux8Pv7aNh
	 oz7cS0qXWQ0xw==
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:30:28 -0500
Message-Id: <DNRKYDBPCVG6.1W9VF79I81BZ4@kernel.org>
Subject: Re: [PATCH v6 4/7] liveupdate: luo_flb: serialize outgoing FLBs
 incrementally
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Mike Rapoport" <rppt@kernel.org>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>
Cc: <linux-kselftest@vger.kernel.org>, <shuah@kernel.org>,
 <skhan@linuxfoundation.org>, <linux-doc@vger.kernel.org>,
 <vipinsh@google.com>, <linux-kernel@vger.kernel.org>, <corbet@lwn.net>,
 <linux-api@vger.kernel.org>, <dmatlack@google.com>,
 <kexec@lists.infradead.org>, <pratyush@kernel.org>,
 <rdunlap@infradead.org>, <graf@amazon.com>
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261118212845.2855249-1-pasha.tatashin@soleen.com>
 <20261118212845.2855249-5-pasha.tatashin@soleen.com>
 <179508622989.425130.18199233960609980187.b4-review@b4>
In-Reply-To: <179508622989.425130.18199233960609980187.b4-review@b4>

On Thu Nov 19, 2026 at 6:03 AM EST, Mike Rapoport wrote:
> Hi,
>
>> Currently, outgoing FLB metadata is written in a single pass by
>> luo_flb_serialize() during liveupdate_reboot(). When sessions are
>> serialized ahead of reboot, any FLBs their files depend on must also
>> be serialized at that time so the outgoing KHO state stays consistent.
>>=20
>> Serialize each file's FLB dependencies from luo_session_serialize_one(),
>> appending new FLB entries or incrementing the serialized file count in
>> place. Since every serialized session now updates its FLBs as it is
>> serialized, drop the separate luo_flb_serialize() pass from
>> liveupdate_reboot().
>>=20
>> Because serialized sessions never unpreserve their files, FLB
>> serialization is one-way: once an FLB is serialized, its .unpreserve()
>> callback will not run and its root handle from .preserve() remains
>> fixed for the rest of the boot.
>>=20
>> Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
>> ---
>>  kernel/liveupdate/luo_core.c     |  10 +--
>>  kernel/liveupdate/luo_file.c     |  15 +++++
>>  kernel/liveupdate/luo_flb.c      | 102 ++++++++++++++++++++-----------
>>  kernel/liveupdate/luo_internal.h |   3 +-
>>  kernel/liveupdate/luo_session.c  |   2 +
>>  5 files changed, 85 insertions(+), 47 deletions(-)
>>
>> diff --git a/kernel/liveupdate/luo_core.c b/kernel/liveupdate/luo_core.c
>> index 1b2bda22902d2..9fef5161a1f3d 100644
>> --- a/kernel/liveupdate/luo_core.c
>> +++ b/kernel/liveupdate/luo_core.c
>> @@ -219,18 +219,10 @@ late_initcall(luo_late_startup);
>>   */
>>  int liveupdate_reboot(void)
>>  {
>> -	int err;
>> -
>>  	if (!liveupdate_enabled())
>>  		return 0;
>> =20
>> -	err =3D luo_session_serialize();
>> -	if (err)
>> -		return err;
>> -
>> -	luo_flb_serialize();
>> -
>> -	return 0;
>> +	return luo_session_serialize();
>>  }
>> =20
>>  /**
>> diff --git a/kernel/liveupdate/luo_file.c b/kernel/liveupdate/luo_file.c
>> index 988eb313a135f..cdd3c466e5ac3 100644
>> --- a/kernel/liveupdate/luo_file.c
>> +++ b/kernel/liveupdate/luo_file.c
>> @@ -380,6 +380,21 @@ void luo_file_unpreserve_files(struct luo_file_set =
*file_set)
>>  	kho_block_set_destroy(&file_set->block_set);
>>  }
>> =20
>> +/**
>> + * luo_file_serialize_flbs - Serialize FLBs for all preserved files in =
a file_set.
>> + * @file_set: The file_set being serialized.
>> + *
>> + * Iterates through all preserved files in @file_set and serializes the=
ir
>> + * associated FLB metadata into the outgoing KHO FLB array.
>> + */
>> +void luo_file_serialize_flbs(struct luo_file_set *file_set)
>> +{
>> +	struct luo_file *luo_file;
>> +
>> +	list_for_each_entry(luo_file, &file_set->files_list, list)
>> +		luo_flb_file_serialize(luo_file->fh);
>> +}
>> +
>>  static int luo_file_freeze_one(struct luo_file_set *file_set,
>>  			       struct luo_file *luo_file)
>>  {
>> diff --git a/kernel/liveupdate/luo_flb.c b/kernel/liveupdate/luo_flb.c
>> index cd715a7c1d992..4ac534171d423 100644
>> --- a/kernel/liveupdate/luo_flb.c
>> +++ b/kernel/liveupdate/luo_flb.c
>> @@ -34,6 +34,12 @@
>>   * This reference-counted approach ensures that shared state is saved e=
xactly
>>   * once and restored exactly once, regardless of how many files depend =
on it,
>>   * and that its lifecycle is correctly managed across the kexec transit=
ion.
>> + *
>> + * Serialization: Outgoing FLB metadata is serialized into the KHO FLB =
array
>> + * incrementally as sessions are serialized. Once serialized, the FLB's
>> + * .unpreserve() callback is never invoked and its root KHO handle from
>> + * .preserve() remains fixed, while later sessions may still update per=
-FD
>> + * state in the shared live object under the FLB handler's own locking.
>>   */
>> =20
>>  #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
>> @@ -72,6 +78,13 @@ static struct luo_flb_global luo_flb_global =3D {
>>  	.list =3D LIST_HEAD_INIT(luo_flb_global.list),
>>  };
>> =20
>> +/*
>> + * Serializes updates to luo_flb_global.outgoing.header_ser and .ser[].
>> + * Lock hierarchy:
>> + *   luo_register_rwlock -> private->outgoing.lock -> luo_flb_ser_lock
>> + */
>> +static DEFINE_MUTEX(luo_flb_ser_lock);
>
> Why is this needed? luo_flb_file_serialize() is called only from
> luo_session_serialize_one() and that runs with sh->rwsem held for write, =
so
> all the writers to the outgoing FLB block set are already serialized.

You are right, luo_flb_ser_lock is redundant. Both the explicit COMMIT=20
and reboot paths hold sh->rwsem for write when serializing FLBs

>
> I'd drop the mutex and add lockdep_assert_held_write() for the outer lock=
,
> or at least mention sh->rwsem in the lock hierarchy comment above.
> Currently it lists only the inner part of the hierarchy, which is confusi=
ng.

I will do both in v7: drop the mutex, add a lockdep assertion for the=20
outgoing session rwsem, and document the full lock hierarchy.

--=20
Pasha
