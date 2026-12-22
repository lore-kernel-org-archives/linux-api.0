Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974841;
	b=FFgPZS7wsdEENf8XT1YIaotOpwxFq+CmluG83rehqw87IVBGjh8XHuz8Pq3vmKDB+yDR
	 dokJIrSHCrKhJW7GvQgxZsIjQ2Pit2QadhbHiJ1Z85e6neaVq+SG52IRsdxlP/3NIj+id
	 8LkPgBd9uYeOznaxa3EZJlGt13Plz/fDSsXl9kOrdwOLpmNKo9sdusInjelhRhp3jnEXX
	 ah4yFY/dKuU9kc6UFz1cwN05Mx97uxktlKYsWRQst7XD6UunwMtBKc+RgFxHAFgifiup+
	 tDk6D9euzC+swHTrSp4BDDqXKf4Zf1ZUQi/2RHcX5XnHwHVDwB1LWLJo2VQVwCRnqEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974841;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:References:
	 In-Reply-To;
	bh=kcRu7vOZ8KPopvtC6bz4RY95nZpCm1NDd66tydccqkM=;
	b=zrZZ9j7G/nooCV5WggypN4iHHDTXamRhQaqgXgo/Fl0quAUbUFeV7X1CcwAgfKd5BvYM
	 8FQPJINF6d8VLSgX1kXlhQQt4bNDZycmilpqzP1wwte/RfdVH7a3QUSNJBDTEzwrXYjAE
	 Rn9HKLVrRjA2JwTX3NN/CjdcSF72I5FVMnOqSC9ar994zCYR0QwciHW6UxXELuglAsl5v
	 KsO8h0cB395YkPb2+UEhd+w5Qg/VwSyabtMGveYNmbRxpOBi6JE5z0jCeukw3lBXGiii8
	 bBXEac+O2AFya5bejongmhn4fh0HXxTxbYK/bRhS8CyFxUYXwltpBBc/l+IBtbPekjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ76mbeH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D83AB606A31A;
	Tue, 22 Dec 2026 21:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZ76mbeH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949431F000D9;
	Tue, 22 Dec 2026 21:27:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974841;
	bh=kcRu7vOZ8KPopvtC6bz4RY95nZpCm1NDd66tydccqkM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kZ76mbeHhajJPaoXEdznpgihs7pM2xwHJZxdnSXXycuh/aNonjqOYJSR8/KWok4QI
	 u/QiNaHr0dEe8CsLKBu/TfYqdo6J378gPJZimiLYoc31aMGUy2H8JL9YpA/O6dJXJU
	 d2Dtypr2cz2ccnONHb+8nzmNeYAT440SnZN4Buil3K+31N1uP0ULVYzKg52Fz+QCcb
	 ylqG3ZKoOkd9wtHzsi8qRBMvcwkgEvhoE4RcJ3Sgadklm4+LvgoM0bTdaf+kPxQ/Te
	 hHPy3q6c7Edz8m8wUNOhIAX+n2L2rbrIwgvdh8Jn72b8WcFhAPnXdXje9U1IRkj0UA
	 bDx/l55DnhhEA==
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
Date: Tue, 22 Dec 2026 16:27:19 -0500
Message-Id: <DNRKVYQ8J1RB.2C7R4ZWYGJAHY@kernel.org>
From: "Pasha Tatashin" <tatashin@kernel.org>
To: "Mike Rapoport" <rppt@kernel.org>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>
Cc: <linux-kselftest@vger.kernel.org>, <shuah@kernel.org>,
 <skhan@linuxfoundation.org>, <linux-doc@vger.kernel.org>,
 <vipinsh@google.com>, <linux-kernel@vger.kernel.org>, <corbet@lwn.net>,
 <linux-api@vger.kernel.org>, <dmatlack@google.com>,
 <kexec@lists.infradead.org>, <pratyush@kernel.org>,
 <rdunlap@infradead.org>, <graf@amazon.com>
Subject: Re: [PATCH v6 2/7] kho: link outgoing blocks lazily in kho_block
X-Mailer: aerc 0.22.1-11-g2477b438ad1f-dirty
References: <20261118212845.2855249-1-pasha.tatashin@soleen.com>
 <20261118212845.2855249-3-pasha.tatashin@soleen.com>
 <179508622989.425130.3752251663949335075.b4-review@b4>
In-Reply-To: <179508622989.425130.3752251663949335075.b4-review@b4>

On Thu Nov 19, 2026 at 6:03 AM EST, Mike Rapoport wrote:
> Hi,
>
>> Currently, kho_block_add() links each preallocated block onto the
>> serialized chain immediately, even while it is still empty. This
>> assumes all preallocated blocks are populated together before the
>> chain is referenced by KHO.
>>=20
>> When sessions are serialized incrementally ahead of reboot, extra
>> blocks may be preallocated for sessions that have not been serialized
>> yet. Keeping those blocks linked leaves empty trailing blocks on the
>> KHO chain.
>>=20
>> Keep preallocated outgoing blocks unlinked in kho_block_add() and link
>> each block lazily in kho_block_set_it_reserve_entry() when advancing
>> into it. Also unlink blocks in kho_block_set_clear() and stop at
>> unlinked blocks in kho_block_set_it_read_entry().
>>=20
>> Signed-off-by: Pasha Tatashin <pasha.tatashin@soleen.com>
>> ---
>>  kernel/liveupdate/kho_block.c | 38 +++++++++++++++++++++++------------
>>  1 file changed, 25 insertions(+), 13 deletions(-)
>>
>> diff --git a/kernel/liveupdate/kho_block.c b/kernel/liveupdate/kho_block=
.c
>> index 0d2a342ef4228..21cee45fa1cc0 100644
>> --- a/kernel/liveupdate/kho_block.c
>> +++ b/kernel/liveupdate/kho_block.c
>> @@ -16,6 +16,11 @@
>>   * array of serialized entries. Multiple blocks are linked together via=
 a
>>   * physical pointer in the header, forming a linked list that can be ea=
sily
>>   * traversed in both the current and the next kernel.
>> + *
>> + * Outgoing blocks preallocated via kho_block_set_grow() remain unlinke=
d until
>> + * entries are reserved via kho_block_set_it_reserve_entry(). This allo=
ws
>> + * entries to be serialized incrementally without exposing empty traili=
ng blocks
>> + * on the physical chain.
>
> With the kho-ro preparation dropped, I don't see what the empty linked
> blocks break. Every session is serialized in luo_session_serialize() befo=
re
> kexec, and nblocks always matches ceil(count / entries per block), so by =
the
> time the chain is handed over all the preallocated blocks are populated.
>
> Empty trailing blocks exist only for a short while before reboot and nobo=
dy
> looks at them. If they did reach the next kernel, kho_block_set_restore()
> would refuse them anyway.
>
> It only matters if something reads the chain while sessions are being
> serialized, and that's kho-ro. So either describe here what actually goes
> wrong without this patch, or move it to the kho-ro series where it's need=
ed.

You are right. My intention was to keep the serialized chain valid after=20
each COMMIT, even if more sessions are created but not yet serialized.

But, without kho-ro, nothing consumes the chain before kexec,
and luo_session_serialize() ensures that all preallocated blocks are
populated before handing them over to the next kernel.

I will drop this patch from v7 and move it to the kho-ro series.

--=20
Pasha
