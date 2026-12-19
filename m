Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715649;
	b=Llwp8uSPGxyxOy803v8iN7w42hMMxDbtGNGuCYjM8DXJDDWqHlBH1oMLksP+ovjg8fmq
	 DMCbRA3jd1hcIp9KvFN9quL0MJHQ3CHTqhX9ucmPvweh8fQJbpvIXaTAXj6uL+gPpxpse
	 aFUE1bi2S6H4RnR1mHIhySfqJgfD7Nqq4odXaPflq0WJZ7xlBwAlgKxtgWnyzD1dzjLdL
	 qutaaP0Bm1NDUs5lIHrSti3y+31wXjdINwGFyW2FlvgGBuDcEDPAU2NSImZaRtmmPdKxg
	 Gw3CJf/ubEM5X0ir/UmOJRjZ1V+fwfVvr2+IA21hz8sSZq0PvY2d2TVJgUHkxvJ3Vig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715649;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=RzixDBy9SylG5RSU5HZg0TTfOyTdBy2/7oAOBbVYiXE=;
	b=JBbCwVnrKYLHwP5yn1+tu8b8jvl3cw+AwJE8L3q9F5GArTxRyo2h4ddO+9f3+kGD1Dv6
	 A0BZkEVfo/t8CP4s/EngJGZMVvqS2fuGaJTSjmdd6qCosvPekViZwxWN4iVpF7m29IxDW
	 z7T2bGIRp2r3DzLPjR73CMSRwcnyFPnRs36IQWpg48g5AhCfJYS/p1lUw4tLNmSbsFAG/
	 BPCgHnxlEeQn43dNcSKnF76wTg4A89mG+zAf60BSd5lkXgnJILjO+ev4iDJ/Sqrbj5REt
	 I/Iq7sSRiIQwdh2nzksdDL/Z1dbo+s46+KXHPcgys/qrfJiNwKKYsLPhi7sLPG/OSTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=schaufler-ca.com;
	spf=pass smtp.mailfrom=schaufler-ca.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="BdpPb/kJ";
	arc=none smtp.remote-ip=66.163.184.50
Received: from sonic317-39.consmr.mail.ne1.yahoo.com (sonic317-39.consmr.mail.ne1.yahoo.com [66.163.184.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC02606A333
	for <linux-api@vger.kernel.org>; Sat, 19 Dec 2026 21:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC02606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=schaufler-ca.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=BdpPb/kJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797715647; bh=RzixDBy9SylG5RSU5HZg0TTfOyTdBy2/7oAOBbVYiXE=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:Content-Type:From:Subject:Reply-To:Content-Type;
 b=BdpPb/kJioMAxkF++iQiiOR6HBG3smWMOwAmgl24cRSdTgn1pGReqf+D11fnFyq50Z6nx2mHkt5
 +hSwzUtJEwknU4YVDgnW9JXJO2MK1x+NoPeAI8dc4kkl0UG8gp7fS1mrcR6lhrFsMJf3gFWWiCYeP
 WiqcI4lXQedBiFTVdcf1lUh1caDt9OmyezNTZlMrPOVzSyUkR0rpu9sQj8Ku4HssTu1d3IuXsvA7A
 IauGSHXoWLJIdt5QN9k9A22Kx0Do4+ZHQW3hZ5Jl8ple5aM2nbASJswg0oGDnJYWRv+6tIDIR+0b5
 6RWpt6rnn1TCT/Ijc4V6FcSzggqJeZVAVvAA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797715647; bh=AZsAhaOPg0aoMJ7rzU7rVVjgLxRGv3n1s//XvS76saX=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=O3uoJxaoE5k0+gRo1ynl+PWrW7d
 oACYY/NVBKwLuQqvBRBmIWhsc2X/FDsEvSQcAEy6RkrE3XH8jNeoMbF9WEo1msa3UfJxiaw7v5FOS
 oB23UjuKnM3xbGcUb5DVea6RHbJeiY7sxEnce9jAgYd5FLj/7ceCknQKwLQH2ipsDD6jlmQk5nLKe
 x/j4DJ/p87AyXU2Oc5vmLEyurFuSNjpfme9HFkC0+f7Y78dMoNm9uzZjeEvXgUzXiGEgx+ERpEAG3
 foFc8VdGBiVxnnCAO8ne+3yKuU4uj3PTiUo3moHqGimRBXUdOUdefxbRyH4Lu/DOfh6aMXi9uJGTw
 +3Us6CA==
X-YMail-OSG: QVjNN0AVM1niDt92.V_klTWebaILEOHeIQsM76GC5a_z.xikM1GRHVP0eE04bnH
 1RvFGDJCdz4BHO_4t8wR1JLme9jYY3U_g76Uw9bbpBdYoycpHH1dqpJJTJ77ZmdxlzaurPFyRt.C
 7MbIzHsMpxBWTSTmpZ6M6TP7j0StEig9vseP6QzY442Jmx1ROkK_Xw1FgK8dMgHN16kkOGNwEeVQ
 NEMJayz6gDZAn6T1jC8jmxSKxe4VdCvP.oVy36p4KswqRbtjcGWVwYYDauYniw1gMFRIPfB1nd3e
 5CD9cww1mR03El14uO.w.oU7NyJU_jKocHw3c_10gvgK472NTF4yYIZ2sSBG7Ne2SVO4HHY5wMPd
 kip9jFDtWPXq_3eQZvqHH33csEbACWM.N5bKyTGWx7sa6pGaoJKVcuxWbMafgXVDH.cRW3TINgUc
 aGs9Uwev.tTb385Dto3V6U6uQ4CO4sAo9NZcLptxlEHZURdBoK0oYi7mTmwgH6dEUJXQYWhpUOhS
 3QQNjJPHvTuxB2VfxRzHpXr1Wmbidp.KG.pHTcVwnWyPUrX_OM3SzkSXkMArEND1aoZ_H6fn8fke
 9MaSkYXXtKvp5Ow3SRxyOAC5vcU2gT23lVMBqBdSEmgHxjvwwcpOkaGFGUg3wEVWwQ3tvqrSPdnR
 bXWs6rT.maNOV4k3dgrSbCwRteneghoz9XJ4N8efugFlF9kITLyRBimsGI8BDJxFzfQ_jbnsrIK4
 PzybaLrB_oMS2yK_ldMw0waEuBjKnhfi2mNa86srfqXe2e2Jyq8g9BiLIEKhpwUipf8AxL_JMmOC
 bK6fEnVRXzkr8jyk.REfX.RgBFJ58fA9Ut0YnTbH1AgZk1QhcKHUBBIyB2l4GlF4v4Rv_vUqepOJ
 BnePQ9AkSDy56LKZ4T48Rw1NfYJzoFRf4qNG2rneuodWvy6blm28X0TrmkG.SqcDwi_6uNU._n7U
 vNgWI6EOh2vUH0zp4K2gDixtR.lfcJnYfyNrv65WTbBnaoRmzNUpH5uSNpKk6io3dxHjTr46RgTG
 nFH3mTI_imwdj41wa6_G5nBOKsn4EkCZGabYxEmZYSNDRg0VtEkQXXrOKRkGy5LsdcO15QzfO6FI
 wqzFCZ6s3_2MPfIWZSe_mxuBWZ6nu1T59RWj6KnLdkwBPI4l_8Py3QWKcc95HWL5KMsXddTtDEkd
 MezHFAJxKz0NxTCh3HLT1FqM2v0iBsCU3MwT7yCs6UCBWHxj56l02odPJWWb.GEfcO22tpe9oXTu
 0c9GTiabMrSkUKGyiNq9CCmOUEJP2pWekToxgxW7.3.IvHWwIXLICVTz2YNvpUF_yzSwwWXs2O2e
 DEwcD_rzIguIFykKJ_5A_tOBnWOSgjBOsJYLsd6wVsua3s3R11Xeilz3wannMowX7_5CnRmv5gRW
 rlUWoarrzm6PcGbB4vKW1Dz7wFYOB3C6dR9GKTq.aTo1w_.K55jvw6QjKhVTJNHXB8_qjkfO25tw
 2t0OXTNYTcI.7f1nAFr5umnnP9M4RHFg9FuzbqWSOVACqd93.vyU09EYTcEmboIcQDsO1KDYmpuL
 r_7e48dr4PFHpxytH4lSRWkouxs3._xAyjHtKCjzTEi596UFIbHMWE2ObMDxPvaWTyu0dEn0z0IO
 MFJ5j_wvS8EQQVFW06Qc1RPWb4T7KGhAT2XaqH5uk3k4cosFKFjgCTnQ1IzkUK.Owsxdocsn_d_N
 eW6KKptsoWaZnvhkUXRMK1bYFpIHZbWKLYzgBE0jbVtU4.8CH1xkTrVE_ofazHOYAExDNMVT71AJ
 g_AVFcbcoESopbfTscPUlzinBvS8OBXmUDBdLsLYLTYkQJrdhFggWrpT_l7qTdhXGjWbJDOAbboW
 rnqGArCwV1byAWXFjW7Ra9IR3pn7YmZUGRvTeitIAJ3uhXpXzUttXu264V43dQpjWp8CX1LDgtDG
 WhvYiI1Xdo3b3bwmQEGeMiJb1bKYjOKQ4OFvVEsUjIBpgPOM4ozSJwLwVZmCxXfnALLTm4RsEawT
 U.2gHTgCbJ_3Rr8qLnFd.pHCXrU4vcgXGrcPUQCW1P_eddEf0h63N6PGHMFL_RNKiOIPXX8.RQGF
 rrcp43BlmV89EOh_VwNFCL58Z2FRMKoGc4_2qSf2y6fnDPzCmdvFGsh2cUV9m_NUWepnhGkUM_oc
 wyWOJni8z07xD1ZSWI0EKnLBDuOEj7uSYbc1Xi3o0h1R8WVi7di8YjKxdehVZgezmbBEOAV7ZZ3w
 elfXzYcTjGSNPuWrswn_un6Ow8NqALFvhSRRaPrl.PUfMl1ls7CK9x2C_pnDvR7pC_Ct0aWR69gw
 QSUcB
X-Sonic-MF: <casey@schaufler-ca.com>
X-Sonic-ID: 414d051b-1716-48ed-876e-fa7b2c0dc918
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Sat, 19 Dec 2026 21:27:27 +0000
Received: by hermes--production-gq1-7c58b65db6-pzsvd (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 6d921a3a65475ed030a158ac6fe7630d;
          Sat, 19 Dec 2026 21:27:26 +0000 (UTC)
Message-ID: <a197c998-9486-409d-a98e-9ad443fa47e0@schaufler-ca.com>
Date: Sat, 19 Dec 2026 13:27:23 -0800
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
Subject: Re: CLONE_CLEAR_NNP (Re: [PATCH v2 1/4] userns: introduce capability
 bounding set for user namespaces)
To: Andy Lutomirski <luto@amacapital.net>, Kees Cook <kees@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>, Andy Lutomirski
 <luto@kernel.org>, selinux@vger.kernel.org, apparmor@lists.ubuntu.com,
 "Hallgrimur H. Gunnarsson" <halg@google.com>,
 Serge Hallyn <sergeh@kernel.org>, Paul Moore <paul@paul-moore.com>,
 James Morris <jmorris@namei.org>, David Howells <dhowells@redhat.com>,
 Jarkko Sakkinen <jarkko@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, =?UTF-8?Q?Micka=C3=ABl_Sala=C3=BCn?=
 <mic@digikod.net>, Jonathan Calmels <jcalmels@3xx0.net>,
 Jann Horn <jannh@google.com>, =?UTF-8?Q?G=C3=BCnther_Noack?=
 <gnoack@google.com>, Singh KP <kpsingh@kernel.org>,
 Linux FS Devel <linux-fsdevel@vger.kernel.org>,
 LSM List <linux-security-module@vger.kernel.org>,
 Linux API <linux-api@vger.kernel.org>, containers@lists.linux.dev,
 keyrings@vger.kernel.org, "open list:DOCUMENTATION"
 <linux-doc@vger.kernel.org>, linux-kselftest@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>, Casey Schaufler <casey@schaufler-ca.com>
References: <20261210-winkt-yuppie-angezapft-4e63c719dbba@brauner>
 <8FC90E7A-1B1E-41AA-BE43-F4FCA330A65C@amacapital.net>
 <20261218-kernig-ringt-alzheimer-d481a59dfc60@brauner>
 <D9B2E81F-03FD-4661-88B0-DBDF7971C52D@kernel.org>
 <CALCETrVfvf6-jBAvGT=you0ccD+0kbpdWS1N4XT+Nm5tneinfw@mail.gmail.com>
 <1797613639.94342a57146408d7@kernel.org>
 <CALCETrUbmDupjCDdCOAXYoOShnkygZu0zpWM0zfQa5+F8OVi9g@mail.gmail.com>
 <1797617882.e1a12170592c97ac@kernel.org>
 <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
Content-Language: en-US
From: Casey Schaufler <casey@schaufler-ca.com>
In-Reply-To: <CALCETrUK3=i1cpdDyUFYNoP4te=uqGnWbjEVrGT3hn6P09tpOQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On 12/19/2026 10:46 AM, Andy Lutomirski wrote:
> On Fri, Dec 18, 2026 at 10:58 AM Kees Cook <kees@kernel.org> wrote:
>> I think you're right about the hooks. NNP needs them because an LSM policy
>> may rely on it, but nobody can rely on a new flag that's documented to
>> go away with the next user namespace.
>>
>> I'd want two things from it:
>>
>> - A name and a prctl() of its own, so that nobody takes it for NNP by
>>   mistake. PR_GET_NO_NEW_PRIVS and "NoNewPrivs:" in /proc/$pid/status
>>   would keep reporting only NNP.
>> - It doesn't count where we ask for NNP today, as in seccomp, Landlock,
>>   and io_uring.
> I think this latter one may almost completely defeat the purpose.
>
> I thought about all this yesterday and overnight, and here's a sort of
> philosophical answer in the form of a counterfactual scenario:
>
> Suppose we we back in time (or had enormous staffing or, um, enormous
> LLM resources) and we designed a spiritually Linux-like system from
> scratch.  And we wanted to get the security model right, remembering
> all the lessons from the last few decades.  I bet we would settle on
> something where exec (or spawn) just starts a process and does nothing
> that that a process couldn't do itself.  The evolution of a task's
> permissions would be strictly downwards except to the extent that
> another service actually hands it a capability.

The strictly downward privilege model, while obvious, fails in many ways.
In practice you end up with a system where dropping privilege does not
happen, because there might be an unexpected case where privilege is required.
It's not that we haven't tried that model, it's that someone always comes
up with a situation where they need an exception. Passing file descriptors,
setuid, setgid and file capabilities are all mechanisms that are there because
someone needed it badly enough that violating "policy" was more comfortable
than the alternative.

> IOW the result would look like L4 or Fuscia or even Windows :)
>
> And any task would be able to ptrace its children or seccomp them or
> run them with full syscall interception freely with no interaction
> with the system's security policy at all.  (Okay, if we went back in
> time, the debugging API would not even slightly resemble ptrace.)

Not trumpeting the virtues of ptrace, but any debug API that can't deal
with the debugger having different privilege than the debuggee is
pretty pointless. Pandering to the developer is one of the biggest
reasons we have so many questionable interfaces with security implications.

>
> And the system would have /dev/kvm or something like it, and it could
> run a whole little bubble that runs actual Linux, because we brought
> all of Linux and Github etc through our time machine, and doing this
> is useful.  And, inside the bubble, no_new_privs starts out as zero
> (because that's how Linux works), and ptrace has all of its warts,
> etc.

Not to introduce reality very heavily in the discussion, but the machines
you will have to implement your system on have to run in 640K of ram.
The modern features you're depending on are not going to fit.

> And it would be really useful to run non-VM containers, even
> containers that work *exactly* like today's Linux, because, again,
> there are terabytes of useful software that want this.  And the outer
> system is enlightened and even formally proven correctly implemented,
> so completely unprivileged outer tasks can run a little bubble inside.
> (Unless their parent turned this off via seccomp or whatever.)

Containers would have to be a kernel construct. I'm not saying that
would be bad, but the argument is above my pay grade.

> And here we have a choice to make.  In the outer system, we would have
> a fully strict rule that there is no such thing as privilege elevation
> on exec.  (It wouldn't be controllable -- this hypothetical outer
> system would simply not *have* file caps or setuid bits or even LSM
> labels that are consulted on exec for any purpose than asking for
> permission to read/exec the file in the first place.)  But: to the
> extent that the outer kernel views the inner tasks as tasks at all,
> and to the extent that the outer kernel implements exec for the inner
> tasks, what does the kernel do when an inner task calls exec on a
> setuid root program?
>
> I think the correct answer is that the outer kernel should honor that
> setuid root within the scope of the little bubble it's in.  And that's
> what my patches try to do.  Modulo the obnoxious LSM interaction,
> since we don't actually live in greenfield paradise.

I'm not going to disparage your patches. I do believe that your
view of historical Linux (via UNIX) security is missing quite a bit,
and that you may not see quite how intricately interwoven the various
pieces are. While some of the LSM interactions are obviously obnoxious,
many of the filesystem, memory management and networking are much more
subtle and equally so.

>
> --Andy
