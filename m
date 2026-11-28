Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795896104;
	b=uX61G0pnGuAzUGGEyIMp+ffpLRsnoh/YNG8ljg7uwAKEwFzmOMNZNGfBAeCBuqhMlaj9
	 JCocqiyKFbN6DnWRv8c//HcF+kkVIHmGDYVhDzTNrhHu9F09OnUFSSyryOLQs6pyVTKmS
	 JCL4jgBP5BXWVy9sj4hLg8GVY1pfmBhF/9Bn90C1bwu6px9qRtETg40IYdzwxeTiFI8bj
	 8aXnScWAjIP8Bhbtpiwp/onA9sQKV0FNVaBcijmb3TnotoDxTP6ZLMWL5Z6rqQlPk1uNt
	 IhSmtgi1nOiGHhCMGG236LFmmws3sbKKVcu2JdvYhG02iaFViR+zvrk4IMtZMk+980g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795896104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uf4mmNKgKW9taVn1FfHFbhlFQd+U+4+Cu1Pl6vSy6hE=;
	b=BnByMCxB2GfdpwMSpyuX0yB/TgvmAjibH1BNrTMTfzjaDAhMBya5dso9Ho5HxUrDthMR
	 VqCQujdX5KDGZtSxIiphMXlGumKDBvyQy+/FeyE442cPjQxKgIb4A8BsIcU2vBlKt+ack
	 qGQFUnpo0E2etKxWG/WqUlJiJVp2ItPq708X7Oavo6Vy3vyNXX8AW8gCnD45qvOs55xeE
	 98gerHpWskf7DTRT21B/bVnrFwNjOzHVuIEuKwqC/Ny+W0QVZojjhd2ySPDPeSUDGulRT
	 vNCd2XuvVjBwi/wi75m7qJwQ713zTTAonTNSBSoVuiHR7W8InKTXT/HCp5rlMIvfy9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JoXInyum;
	arc=fail smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01A4606A326
	for <linux-api@vger.kernel.org>; Sat, 28 Nov 2026 20:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01A4606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JoXInyum
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so432385e9.1
        for <linux-api@vger.kernel.org>; Sat, 28 Nov 2026 12:01:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795896102; cv=none;
        d=google.com; s=arc-20260327;
        b=pDYZdbC9QfxLbgfZetyzapqmr1/TcojALZ0nCAA6ULJ7oJDZ8lSRPIayA6JHXLGO+R
         /afZBcAwSYNX0mogdITZEP987KiCYD+mRM4GO2uC21V0kQ1XAEItqDk9I2SQrV7ZLKmk
         eYfMyjL04APo/11hOlmP5dGANWG4cCwSOIn2jBKwtbReY28vMi7UIgdHsvb7aXGSE9lr
         krXCLx8N8Z0d2wJNvbS1SLvQw0ptbZoobOOvjaBEOuQIYCuVz3C1xr48a28fm8/75Jus
         aQg8hO3r8C1AM94VTCkYl/iV0v4//RWVJ45vU7p8jBCJrSXF4JBIMQw36izxvHfPMp1Q
         s8pw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uf4mmNKgKW9taVn1FfHFbhlFQd+U+4+Cu1Pl6vSy6hE=;
        fh=A/Kk9dw6ewRNdpeCP8ob9woyMZNBakiiX+90HjjvBgo=;
        b=r9N0Ok3Xz1fRvL07FAfFL473JkTVtJ/KxIU8Ql7B9JojfTVKnhBJYgkZhO9ALtAS6r
         fqYytHsjmXXd4RqajN2o1YzNI9YPh6M0BiAIDh1Ld/qAqnq+fcVctD4Y6ypJF2tFdzfx
         ovFFSKMg4VsQc/VlA/Mu5PikGzHPGg1gKp9BzUljoUaYpc4QCZh9FroHja5piPeOcKvC
         xrAzWS7jeq2u5VFkN7DJXctwPgmCphbtp76peU2u20XJATnihrDbE7Zw+Qo06j/PEqrj
         dmwT+49PHlLwuLj8kWKNxQCZPn/UtwZzxTV7c3p0PFQI6OitwdQEqAEUKn+TvrAtdjwM
         8Zrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1795896102; x=1796500902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uf4mmNKgKW9taVn1FfHFbhlFQd+U+4+Cu1Pl6vSy6hE=;
        b=JoXInyumb+tLsINckN3RI9lHjrsmG8tbzPo1bv/Crs0I805HwgCPqUOv6hoiWfc0WT
         +eDxHszOqOeuFVL4zsfw6aedFcR2nF6pDTW2fZohqL3kdccMoq8MjpAKlpglcnQkDUqO
         BE/yiIJGO9uNDHkwNkd6c4/M/BvJZCfp7jdrIu+T5HK6caQeLod8ghANKUTX6LU0gNhD
         qmqiI5fm9SaTtMf2L88Je7gtxv4grf3TIZe0L91kghUoVSx3aH1EWPI69p+rl2FJCemB
         D2Iw1xGV4q2/pwYq5bLS3mXYC6JISYpdhlM9OjteX2pMlW1w4rw64ifxiQumKW5GwJnZ
         ocBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795896102; x=1796500902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uf4mmNKgKW9taVn1FfHFbhlFQd+U+4+Cu1Pl6vSy6hE=;
        b=KUqlwYnGdLHSgImp47CygmXE1kcNEUoKjU+cAMgGv8HYrn+yOzi7AGchehWowS4AqV
         i/hNAuHxsiWTIhZpf0cyZMvkWmb/Wdyt2RIudgdUz8hayaEu+d/val+bZMoxRZla0lgZ
         nPOLPB6IN22+ubS8EbFNjOImfYn6XwEYsAvhPwqDcuhJBmOAywFZ8z73Mj1LnkyNZJsz
         M4p+Oa0CaK1Wv4GDayFTtfD97W6ii6BCqfUSB29/CEQJ+cULCZI2OyMn3mXnZswkENDH
         i2nUbolfTztbkgY9RfHZcP9684h2zPe/oPGUXFOZOahuX8r49MOZQxWfkkCE7BJklfYx
         19fA==
X-Forwarded-Encrypted: i=1; AL+hErGQHFljhy1VkGmeh5GxC9H0E/oxjTzlmNaZhp/ub1M2XUbYuWXrpVldQM82uFmdk8iDc9W3cKh3zgU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jDq8pl7ntCd2lNuyXxrdnCwx451eYPe4tlkarGCYEuwC1sUdh
	rx8rpmt+et0yrhbKnNHL1unmb//7+BoBUDYxSpd76AAzRk238E/gEJCDaAuO98ORBViV/QBR8hB
	c7mqaFAFMCxJs+SEBr73niPnFrmmIE44v0AcALM44
X-Gm-Gg: AZFdTZfgRpju96L8ZJHOH8FV/eTgoFCga+EwakxKNMfc11u6SOG/JMRWl4y+nnZgTkL
	WzHZMvhhl+UxdRAr+HP2vuyZjHEdReC0qdnxERclYYXX8AFYbEv3oe8ztaJQ5walu2uKqGSieby
	319cnvqST5E3sVOeSJLIKcmFV8tqaaO7s517RA+5Pe4Tl8Maf8niS0Gk/p6Bs3BM8JOKSQoKtRm
	utzRAHoN0ppDwqN8zBGvXID+sEgsxsTlvSm+iDxKfXqGC/YX8O9t1zShcN4dH+1iUeXjjQGQomU
	Cv5irYS9M/SrHwkLjspfjKmrCgTKdvy/mAaQzYUox3dag0N7VZmDoyV3slQAy/mN7HJZnU0tnjJ
	hNWXFcUfo3CI08KG89qsIjtJMv/pPl2Mjs0zCg56+hcC9icckhP14Otnj7Z1FqfXmmE7azxAKUs
	uKJ7DEjAEfP+28mVhj
X-Received: by 2002:a05:600c:4e43:b0:4bb:6040:3726 with SMTP id
 5b1f17b1804b1-4bb90bd9faemr8057495e9.5.1795896101816; Sat, 28 Nov 2026
 12:01:41 -0800 (PST)
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261115160105.2507650-1-jiaqiyan@google.com> <20261115160105.2507650-2-jiaqiyan@google.com>
 <avvdFHtnw2BlE5Vq@chrisdown.name>
In-Reply-To: <avvdFHtnw2BlE5Vq@chrisdown.name>
From: Jiaqi Yan <jiaqiyan@google.com>
Date: Sat, 28 Nov 2026 12:01:28 -0800
X-Gm-Features: Aa3M54oLN1h6y64f-qo2CyZ0twaAUkYhIZG0NEXwKlPxgPS9dXuuqPOaq1hmY7g
Message-ID: <CACw3F53Q-h0jHH_JChMqojp6R_Zwx4DuD_Mte3Ve5CWc=01Z8A@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] mm: memfd/hugetlb: memfd-based userspace HugeTLB
 MFR policy
To: Chris Down <chris@chrisdown.name>
Cc: linmiaohe@huawei.com, muchun.song@linux.dev, nao.horiguchi@gmail.com, 
	william.roche@oracle.com, ljs@kernel.org, vbabka@kernel.org, 
	tony.luck@intel.com, wangkefeng.wang@huawei.com, willy@infradead.org, 
	akpm@linux-foundation.org, osalvador@suse.de, rientjes@google.com, 
	duenwen@google.com, jthoughton@google.com, jgg@nvidia.com, ankita@nvidia.com, 
	peterx@redhat.com, sidhartha.kumar@oracle.com, ziy@nvidia.com, 
	skhan@linuxfoundation.org, corbet@lwn.net, david@kernel.org, 
	dave.hansen@linux.intel.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 16, 2026 at 8:50=E2=80=AFPM Chris Down <chris@chrisdown.name> w=
rote:
>
> Hi Jiaqi,
>
> This generally looks reasonable in principle, but some comments.

Thanks a lot for these super helpful review, Chris! Below are
what I have changed and tested locally over the past couple of weeks.

>
> Jiaqi Yan writes:
> >+                      if (!mapping_mf_keep_ue_mapped(mapping)) {
> >+                              ret =3D VM_FAULT_HWPOISON_LARGE |
> >+                                    VM_FAULT_SET_HINDEX(hstate_index(h)=
);
> >+                              goto backout_unlocked;
> >+                      }
>
> This doesn't look right to me. For example, hugetlb_mfill_atomic_pte() al=
so
> checks folio_test_hwpoison(), so UFFDIO_CONTINUE on such a folio still fa=
ils
> with -EIO. Also, do_migrate_range() calls unmap_poisoned_folio() on any
> mapped folio with HWPoison set, so offlining the memory block unmaps the
> hugepage after all.

Agreed, I am adding the support for both cases:

- hugetlb_mfill_atomic_pte() won't fail with -EIO if the HWPoison
  folio is in the page cache of an MFD_MF_KEEP_UE_MAPPED memfd,
  which covers UFFDIO_CONTINUE. VMM during post-copy would need this.
  A HWPoison anon folio from a private UFFDIO_COPY, however, still
  fails with -EIO.

- do_migrate_range() won't unmap_poisoned_folio() on a folio kept mapped
  by MFD_MF_KEEP_UE_MAPPED. Such a folio is in use and no
  longer migratable, so after do_migrate_range(), offlining the memory bloc=
k now
  fails with -EBUSY (dissolve_free_hugetlb_folios() fails on it) until user=
space
  releases the hugepage, the same as with a long-term pin. I think the
  policy userspace opted into should win over hot-remove here, and I
  will document it.

Also added two new modes in hugetlb-mfr.c to cover both cases: "uffd"
checks that
UFFDIO_CONTINUE maps the HWPoison hugepage from a second mapping, and
"offline" checks that offlining the memory block fails with EBUSY while
the memory stays accessible.

>
> >+      folio_put(folio);
> >+
> >+      /* Refcount now should be zero and ready to dissolve folio. */
> >+      ret =3D dissolve_free_hugetlb_folio(folio);
> >+      if (ret)
> >+              pr_err("failed to dissolve hugetlb folio: %d\n", ret);
>
> This isn't a good idea when somebody else still holds a reference, such a=
s
> a long term pin from io_uring or iommufd (Jason was asking about the latt=
er
> in [1]). dissolve_free_hugetlb_folio() returns -EBUSY, and when that last
> reference goes away later, free_huge_folio() puts the folio on the free l=
ist
> with HWPoison still set. Now, while this sketchy page may well never be
> handed out again, it is nevertheless counted in free_huge_pages, so a lat=
er
> mmap() can end up getting its reservation against it, and as a result, a
> SIGBUS when it faults. That seems like a real problem for a VMM with
> passthrough devices.
>
> I didn't check in detail, but since the folio has to be dissolved when it=
s
> last reference goes, wherever that happens, perhaps one way to fix this
> would be to do it from free_huge_folio() instead, and treat a HWPoison fo=
lio
> there much like a surplus one? That would cover the pinned case, and I th=
ink
> it would also let you drop filemap_offline_hwpoison_folio() and the
> folio_batch changes in remove_inode_hugepages() entirely.

Thanks for this great suggestion. Incorporated it into my next revision.
free_huge_folio() now takes a HWPoison folio out of the pool and frees
it with update_and_free_hugetlb_folio(), like it does for a surplus
folio, instead of enqueuing it. With "mm/page_alloc: only free healthy
pages in high-order folio" [2], only the healthy pages go back to the
buddy allocator, and the HWPoison ones are taken off. The folio is
never counted in free_huge_pages, whoever drops the last reference,
including an unpin from iommufd or io_uring long after the memfd is
gone. As you already pointed out, filemap_offline_hwpoison_folio() and the
folio_batch changes in remove_inode_hugepages() are gone.

This is not specific to MFD_MF_KEEP_UE_MAPPED: an anonymous
HugeTLB folio pinned when memory_failure() runs hits the same problem
today. So I am moving this change into the next version of [2], as a new
patch on top of "only free healthy pages", and this series will still be
based on it.

During implementing your idea, I found two adjustments to memory_failure()
have to came with it:

- free_huge_folio() can run in atomic context, so with HVO the folio
  is freed later by free_hpage_work. me_huge_page() used to drop its
  refcount and then dissolve and check PageHWPoisonTakenOff(), which
  could now report MF_FAILED (and make MADV_HWPOISON return -EBUSY)
  for a page that gets isolated right after. My solution is to make
me_huge_page()
  test folio_put_testzero(): if it drops the last reference, it waits for
  free_hpage_work and then checks PageHWPoisonTakenOff(); otherwise
  someone (e.g. a pin) still holds the folio, and the result is
  MF_FAILED as before.

- If in get_huge_page_for_hwpoison(), folio_try_get() fails because the las=
t
  reference is being dropped concurrently, I am going to call it
  MF_HUGETLB_FREEING, instead of MF_HUGETLB_FREED.
  Unlike MF_HUGETLB_FREED, for MF_HUGETLB_FREEING
  memory_failure() no longer locks and dissolves the folio, as it could rac=
e
  with someone else freeing the same folio to buddy. free_huge_folio() pick=
s
  its branch under hugetlb_lock, and hugetlb_update_hwpoison() already
  marks the folio HWPoison under the same lock, so memory_failure() can let
  the other pending free takes care of the foilo, and report MF_DELAYED.

To provide coverage for long-term pins: the memory-failure selftest
now gets anon_hugetlb_pinned (the hugepage is freed at unpin, and all
remaining free hugepages can be reserved and faulted in without
SIGBUS) and anon_hugetlb_surplus, and hugetlb-mfr gets a "pin" mode.
The pin comes from an io_uring fixed buffer, or from gup_test
(PIN_LONGTERM_TEST_START) when io_uring is not available.

>
> >+              if (hugetlb_should_keep_hwpoison_mapped(folio, mapping))
> >+                      /* A new raw HWPoison page in a still mapped huge=
page. */
> >+                      ret =3D MF_HUGETLB_IN_USED;
>
> This also looks a little wrong, because a 2nd error now gets past here an=
d
> reaches the hwpoison_filter() check in try_memory_failure_hugetlb(), whic=
h
> calls folio_clear_hugetlb_hwpoison() when the page is filtered. That clea=
rs
> HWPoison for the whole folio, earlier errors included. I'd suggest instea=
d
> that it only undoes what this call added.

Right, a filtered 2nd error would undo the earlier ones too. Undoing
only what the current call added is doable: it needs to know whether
the call set the folio's HWPoison flag, and to remove only its own
raw_hwp_list entry.

Considering hwpoison_filter() is a debugfs testing aid, I don't think the
extra code is worth it for that; I simply skip hwpoison_filter() if a
folio is of
an MFD_MF_KEEP_UE_MAPPED memfd. If you think the filter should
be supported, I can reconsider adding the precise undo.

I drafted the next version and ran the new memory-failure and hugetlb-mfr
selftests with HVO on and off, 1G (boot-time) and 2M (runtime) hugepages,
errors injected with both corrupt-pfn and MADV_HWPOISON, and the HWPoison
hugepage released by truncate, close of a sealed memfd, unpin (io_uring
and gup_test) and after UFFDIO_CONTINUE; everything passes, including
200 iterations of the anon HugeTLB test with HVO on.

I still need to take a look at the comments from William and Miaohe; hopefu=
lly
I can get something ready to post as v5 by Chrismas Eve.

Thanks!
Jiaqi

>
> Thanks!
>
> Chris
>
> [1] https://lore.kernel.org/r/20250120172626.GO5556@nvidia.com

[2] https://lore.kernel.org/linux-mm/20261110053331.2708996-1-jiaqiyan@goog=
le.com
