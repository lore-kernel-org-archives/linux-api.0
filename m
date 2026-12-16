Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401523;
	b=ROCEdap4oFjs7vtHBYIY8vqHFFtx4EBzZ4AFRIZJ7yLsoZlmRzXEAQevvcsZ+LKc749Q
	 y5LwPs89DNOHYDT1dHh+wPkp+u8/57n1jxq2X6dHjAV/F+XcAgcGYBtV33PkT3e0ZD8qc
	 g5lIi53jmXwevyl41Bg298NxcCu/qr2hvdZcwkHurecK4fMsdawY7Zm4N1Jsj3iQpqWjU
	 W+TXxwCB2AdEMcih/FrRurHw623F1aScB4PAM5uvlbpnPL3hj0oBBw2XaOy5UKclAv2Mf
	 uA3NdHEP0Zcty4Xml9+y2YXfVWKFtWCj97vhcVCVLN+xJf+aiAsYOOB36NcpNn0v5Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
	b=qm99y1vUuuqrKEcZ8HStX+P5mqXBFJkzjYu2LBtw0QXQ3/vudIZfQ/W/YkHjsWwYbaID
	 UjNmDfzChGD8ninyo5qcDjeD88FEHyNMjpgzSSii9jusphcQu0ub8pVipo8d5es3eoFjJ
	 pniqifiopYqBEswXjgrzIHIoKSQlozUKcOnlpWQKhQHI91HARgeMYUINn9DkdYgysAUw0
	 I6TTjQfCgTxP9VDr7NlHm7PNkwGnB/aFEWfCyQK+Rnlp3bTXEarY8jIczVoe/+QhzldZZ
	 SlbveGU5XuLyQL4TF+wZhyPw2JIqUrm4MsRmi0PrzvZnhN3fdUmiJSW0BsmNqNNjDFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATsUTErC;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7461C606A321
	for <linux-api@vger.kernel.org>; Wed, 16 Dec 2026 06:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7461C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATsUTErC
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so353386c88.1
        for <linux-api@vger.kernel.org>; Tue, 15 Dec 2026 22:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401522; x=1798006322; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
        b=ATsUTErCM8s84WKaiV7vbnTc/Fb7GtIBwqxTYa9Kd7kCxkQfBvSx/a55thCR6MH7hJ
         u2PjJtjeLOvttOo/ADEybCKAr6r9Zk7zcnY1R8umZeaESHEIA28A3LEVXI16Q7ii3rZj
         L7rtJH4W7MDzglz/Mcb7RQHsDoWmphfDEDnQWwC858k+M+ROCcOL2RpIdCLP2jtaLp8z
         YWP1AEdenJMNf4jn0RyjeGJ8/rqrvTbLxkG9ml2eGObkNacm+9DOe4Oq9diDEmCG04k8
         GN+Xn8aXg6MB7tM1sCwXnoCKPEEN894NYPXtF3FQsL6tZ4Jn41ONbhfHv67cyrgoxHK0
         I8LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401522; x=1798006322;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2zQpzWByWYKDzjE9LNz2Lf7R78hOchicezuKz8e65g=;
        b=PCdSaNrKx+zryJ/ezaNmmDUi5z8Z8v1iztyVr92Z7tR84fEna/CWydx26iueH1V7+Q
         GBfLqiTSMSsGPsk7R/vZuztLLU8mlPWr1ARi8cIChkuWksH1pvdbAb6rMPtLOZtCtwsI
         bHHUo+QUO4LMvaHtuUGLlM3OCO2stIkNNUmoMHL4qGqtW3qH3o8SwgG1A7sWwY2sXRt/
         iq1CyruGjz6ujsxfd9N8lUUQrfKUzvn/7vVABVfRseNCWLG7WOQVNSfFjyRPB5/qQY/C
         NM5eNz/KpLYHTZlk6p4iNNR07zaS16ndKnOlK4F4/3QA5GSJSs/Lao8sPgIClnB3hhfN
         xWuA==
X-Forwarded-Encrypted: i=1; AL+hErE/RegAOKwkUu/HOCy+xQOvUzJWqCCz9fgdRveNcscFo7vVpCeSA2xadFdPelxpz+6yEbz1Su/9Cwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeGeOxg2DpywmV2dpY/ugzbTCwY1FZFrxiJm0EWUyqK/NbgF7a
	mqYXWe++693oBNbVlGMks/EjL6K60sqhjTPW5mp+fR36glB6CwZ7ruMw
X-Gm-Gg: AZFdTZdIV52phud2vc9pMEu0XTB82yMmFD6hJ1auZia1O0dX0tgTAGfcXpwI6NrmMX1
	ZHajG3r3EcAFAVBDvWitep+ntCjKJofs4AE2o9TEQK9VAtsb5QejGOT0HZ/26XI5uKtZ8WcEjuF
	1CkhrSCNdiIq1Cm+h4cwACBecaoeXdZiv/EHBqa0+gipdUjkXXjSAsTrUz/vNyF8oFR4QKmpjL4
	zHl5wT+L6pJJfbssnOYeTmwErQEHPT/NUWWU/msiaoWe/yvnMnQPf664F2sJ7c/wnOL5sJoAGJM
	hY91IDplj8BjIZq8oao2U3hlJUKJDpeKfKAwkYTEz/Bb2GVi5gHafeLTqxCnLOAtxcJohY+o2bj
	XpvfO3gT2+5wanW5Gt3MxfA7Sm8rSRuIZuJrbfFM0PNUIxh0eEuUNiHKor11EEMmbwx0wC2KDpf
	5qh5rWiwyYKAoYCK5OdhG7M5RNFvxLMvh+H8uaFcCmk4WJheaTmvb/jFceSd+T8IsR/JG3DaSdg
	Mjv2ZFGI48yRVXuNzfMoTAqeKHKXGl0hib55hbniU+c0nAvNixdTWw2nN6t3tw/pN1ijkYP5VNH
	cyQ1enkVyQRqBFIxSjMGlsOfkTqLdGfEdlONegkTuqfRj176blcqhMkBIPPmm4zbYd32A8JqPC6
	UvLGrt19NBw==
X-Received: by 2002:a05:7300:30c8:b0:386:c3c2:a37b with SMTP id 5a478bee46e88-38a5744ff0fmr1535595eec.4.1797401522451;
        Tue, 15 Dec 2026 22:12:02 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30316sm10141116eec.16.2026.12.15.22.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:12:01 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-api@vger.kernel.org,
 Christian Brauner <brauner@kernel.org>, bpf@vger.kernel.org,
 Shouvik Kar <auxcorelabs@gmail.com>
Subject:
 Re: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG destination
Date: Tue, 15 Dec 2026 22:11:42 -0800
Message-ID: <179740150271.711611.3743195024614287192@gmail.com>
In-Reply-To: <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
 <7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jens,

Thanks for your review and corrections. I will carefully go through an
updated version of the patches and run thorough testing and validation.
I will send v2 once it is ready.

Thanks,
Zixin
