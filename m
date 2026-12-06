Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580222;
	b=Q8z5OTBI8NQcXfhEsztDPujt+UkscTag+thUZcDjmx0yx4KCLAhSecyswhUn0/3SNoTi
	 /UsbVmwxLILQLmVHG8rkaOjPU2XSd+lCr2adSuVVqEAnyL7Wt1di05hasIshsUvrWjCRz
	 yXdVLFmHkG4ndVdTF35/Q/rIqBQWxZR/xFkTXTh8/x/hkTDF8nvXs8tKUrk6n/A80JzId
	 yQHCRkc15VuXto63mTmvoG2yTHZP3wU9ZGs3sTrcUkMpT/tpLD7C2zKOKe/DroGmsl3HP
	 IPfo55m48ry9WAIdfUbzCncwhnmmxDHhGgzSE1eyMsrYn2FWlFuJE8qx881d5lgOkow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580222;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=Xp+XQC2TpiS1jVj1ygJM79Vwxpf/7rsGdSk0Rena3zE=;
	b=Utl02fU+1237YRbEPwubjOjOc1/IBqkxEb4dskteUR9ojP0g2pinMBxJWoyTuBKVhEpt
	 GxASZO2bIbJBEsNgW0USNUwiViRF3wnogvZbOZGKxKa2fYtnCzZHSQg+5ANXKtpMEw6fY
	 3j3SvbbhoGcL++oRfK/iggVCzYyXDES7Nhqdy33OWt7xJS99pSSbmg0v3+Y/urMIvi9rG
	 C2vurBP4qROkiuV84QRjzRdEVxXl6GenwL1q1YV6qRV2oJ4Fe0YM+xSFqwp00jELDT+5O
	 fdJKMvW/41Pw4UfB9Kf0dtL+ZmFt/VL+J26thwqlP99Ixcd2g+A3YiB1QVX2kgvrvqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqCawPj4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F6E606A31F;
	Sun,  6 Dec 2026 18:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CqCawPj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 270431F0093B;
	Sun,  6 Dec 2026 18:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580222;
	bh=Xp+XQC2TpiS1jVj1ygJM79Vwxpf/7rsGdSk0Rena3zE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=CqCawPj46B49zEOw/KUVgXse6lpT8jSkOJ8yHlAs+7ydhBeqBNEuXdzMdhORPqJPU
	 Nyr7Hpt5y2CWM7jKvTm9NP8f+OCZpnv+coC9q5uIiadDiVIXUIWXsP3K0iFKaOlia/
	 MuudnigRJ0N31rHHH25kw+XvSokYHp6PSzepTsTkzuKadsVH6vw0eQhX0iI4gRwO8K
	 z8vpAWgXb+h3xcY9RVYdGPcgVavADwEbmU1Perxx8VWKAXJm2nLKz3ECZDHnHRy9bA
	 m3o1pYflERr3kpZUffYdM2MK+BrCLlcTd+IvHMqwshPq9uWqW+pcvibkniREkrSg/q
	 wju/hoaegMAGg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Jiri Pirko <jiri@resnulli.us>, linux-coco@lists.linux.dev,
	linux-kernel@vger.kernel.org, linux-api@vger.kernel.org,
	x86@kernel.org, kvm@vger.kernel.org, linux-doc@vger.kernel.org,
	david.quigley@intel.com, lukas@wunner.de, ksinyuk@kernel.org,
	rodrigo.vivi@intel.com, cedric.xing@intel.com, sameo@meta.com,
	drdeeglaze@gmail.com, James.Bottomley@hansenpartnership.com,
	aik@amd.com, jpiotrowski@nvidia.com, qinkun@google.com,
	pgonda@google.com, jic23@kernel.org, alistair.francis@wdc.com,
	ankita@nvidia.com, suzuki.poulose@arm.com, kas@kernel.org,
	rick.p.edgecombe@intel.com, elena.reshetova@intel.com,
	dave.hansen@linux.intel.com,
	sathyanarayanan.kuppuswamy@linux.intel.com, peter.fang@intel.com,
	jarkko@kernel.org, zohar@linux.ibm.com, yeoreum.yun@arm.com,
	dave.jiang@intel.com, nik.borisov@suse.com,
	sergii.dmytruk@3mdeb.com
Subject: Re: [PATCH RFC v2 3/9] attestation: Prepare provider and instance core
In-Reply-To: <yq5aqzfuzjn6.fsf@kernel.org>
References: <20261113160838.2512652-1-jiri@resnulli.us>
 <20261113160838.2512652-4-jiri@resnulli.us> <yq5awlpp1nre.fsf@kernel.org>
 <20261204172102.GJ1074888@ziepe.ca> <yq5aqzfuzjn6.fsf@kernel.org>
Date: Sun, 06 Dec 2026 23:33:27 +0530
Message-ID: <yq5aik169ths.fsf@kernel.org>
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

Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:

> Jason Gunthorpe <jgg@ziepe.ca> writes:
>
>> On Fri, Dec 04, 2026 at 01:27:41PM +0530, Aneesh Kumar K.V wrote:
>>> Could we also avoid taking ctlv->registration_lock in ctlv_device_add()
>>> and ctlv_publish()? TSM drivers may call attestation_register() while
>>> holding their own locks. For CCA, registration holds pci_tsm_rwsem, so
>>> taking registration_lock here introduces this dependency:
>>> 
>>>     pci_tsm_rwsem -> ctlv->registration_lock
>>> 
>>> CTLV operations hold registration_lock while invoking callbacks, and
>>> those callbacks may need to acquire pci_tsm_rwsem, creating the reverse
>>> dependency.
>>> 
>>> I think we should preserve this lock ordering:
>>> 
>>>     ctlv->registration_lock -> pci_tsm_rwsem
>>> 
>>> and avoid taking registration_lock during ctlv_publish() and
>>> ctlv_device_add().
>>
>> That doesn't seem like tsm is using its locks right. Lets not create
>> another rtnl_lock :\
>>
>
>
> I have been reworking the TSM locking. The simplified scheme removes
> pci_tsm_rwsem and separates association lookup from operation state:
>
>   - pci_dev::tsm_lock protects lookup/replacement of pci_dev::tsm and
>     taking an association reference.
>
>   - pci_tsm::lock is a per-association mutex protecting connection and
>     session state, including disconnecting and the usage counts.
>
>   - arm_rmm_pdev::lock protects the firmware PDEV state and shared
>     communication buffers.
>
> Connect still holds pci_tsm::lock while running the backend connect
> callback and registering attestation. This serializes connect against
> disconnect and operations on the newly installed association.
> Attestation registration calls attestation_register(), which in turn
> calls ctlv_device_add() and ctlv_publish().
>
> Later, SPDM start, evidence acceptance, and end run with
> ctlv::registration_lock held for read. For the CCA host, these take:
>
>     ctlv::registration_lock (read)
>       -> attestation_dev::lock
>         -> pci_tsm::lock
>           -> arm_rmm_pdev::lock
>
> pci_tsm::lock is needed here to serialize session transitions against
> disconnect. In particular, start must check the connection state and
> take a connection_users reference under that mutex.
>
> Taking registration_lock during registration would still reverse the
> lock order above:
>
>     pci_tsm::lock -> ctlv::registration_lock
>

Looking at pci_tsm_connect() again, perhaps we can avoid holding
pci_tsm::lock across attestation registration by reusing
connection_users. I added connection_users to prevent disconnect while
an attestation fd is open or a device session is active (between
spdm-start and spdm-end). I am not sure how clean this approach is, but
it would keep the locking change within PCI/TSM.

After the backend connect callback succeeds, we can take a temporary
connection_users reference under pci_tsm::lock, drop the mutex, and
invoke the register_attestation callback.

Something like:

static int pci_tsm_register_attestation(struct pci_tsm *tsm)
{
	struct pci_tsm_connection *connection = pci_tsm_connection(tsm);
	const struct pci_tsm_ops *ops = to_pci_tsm_ops(tsm);
	int ret;

	lockdep_assert_held(&tsm->lock);
	if (!ops->register_attestation)
		return 0;

	/* Prevent disconnect while registration takes CTLV locks. */
	ret = pci_tsm_connection_get(tsm);
	if (ret)
		return ret;

	mutex_unlock(&tsm->lock);
	ret = ops->register_attestation(tsm);
	mutex_lock(&tsm->lock);
	if (!ret)
		connection->attestation_registered = true;

	pci_tsm_connection_put(tsm);
	return ret;
}


This removes the pci_tsm::lock -> ctlv::registration_lock dependency
from attestation registration, allowing us to retain the existing CTLV
registration locking.

-aneesh

