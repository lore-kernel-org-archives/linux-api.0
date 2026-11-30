Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056748;
	b=BjFjDPyavRuIVULS4k3qD+SBa4le/C/2dzJ8kVHxk3YmX7ck57LhdL/EU1polGy/gIyv
	 eCTiAAeJsF2KBGKOS1uhdEiEDfJWa75FkDoc1G+gddoOrRsLaiwia81OlmLSQLkYlQFDD
	 MWvM81Z+OeoISiLcvpdKAcGof/ksnAiwyTSzqu/VmRx7W3OfGC5IZ823gB3OrlMzIRXmH
	 EHaNAxjAk3JUo74BYuDUQqihPv64yO/Dfc+9Ood4oMzNjLjRUwiqACjXCb9tfVRQxHlVI
	 Bcy3VrvOSIThDLhVupniA1tQ/Zlpbmnp9L/HnYf5PGfyonDbKxal2LbGOY/HG3Sj4tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056748;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=jChbQpxs2pbjSy3D4Mtq+o32SqnMAaASF5jHfAaoO0E=;
	b=JpZnKRzcvNafpDHQ3V0KEmQHaIRwjLixHOAJPPIPXbpl5zAcQBAaN05EuBf9GfVVK85G
	 cZJWtwlCESa7I27h2nnvA/mB7yfD/QlwCc3z4rJfSsY4PHCQHioopL7LSHmBZzgGcBl5r
	 yh6gTwU2wpQTG+7ffvMvekqS1u3yNSiauCs/tHyj8yqSPEJhTHyxYWn9pJp/7lVzJKEKm
	 Nomc0OKS1fgZfDzsTU1tobjG/OOyAHzj5smGHgeM/hPW17yhL94D9XXzwTGnSHNqmZJUJ
	 rbyDM/dQyu78Gm8hDr4hcrKJ2eOJdRTmiZTzJiBQ7dZStYMVrJ0Xdk+cePXC8aZNMcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPZs2oPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7670F606A325;
	Mon, 30 Nov 2026 16:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPZs2oPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF2CB1F00932;
	Mon, 30 Nov 2026 16:39:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056748;
	bh=jChbQpxs2pbjSy3D4Mtq+o32SqnMAaASF5jHfAaoO0E=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=RPZs2oPoNod9apmhYil3IRnnspSqQres2s4C7J+cP9MsNCZAo0hszj5W6Uw0+iY5u
	 mbx/iG3oVHckhefRe9qbjCavZ7wQBeHf1RhCvD9PdpdItxT+wKVmTNTYZMSvRfX2u2
	 KGjkIptpjMQyeiucLh540cNu0nkgxqRuGUvduG1bJsPn+Qbww64QAxvqn8MGWIwYmK
	 RM3g+NeVS2TptLKNGMFp/AZKXcAH1gs7NblV/UxP4b33cAU4GiOqnZ+RJ6vOrHN9RR
	 VKPGwAiMrDYkQLbxQ9DMDxDAaMtCJ2z1DTY8vENHbVIHTNz9KTAP6ji8foCYYffuIG
	 edlL5kW//Llxw==
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/2] spi: spidev_test: Add an option to request DTR
 transfers
From: Mark Brown <broonie@kernel.org>
To: Cheng Ming Lin <linchengming884@gmail.com>
Cc: Mark Brown <broonie@kernel.org>, linux-spi@vger.kernel.org, 
 linux-api@vger.kernel.org, Miquel Raynal <miquel.raynal@bootlin.com>, 
 alvinzhou@mxic.com.tw
In-Reply-To: <20261130054931.2441438-3-chengminglin@mxic.com.tw>
References: <20261130054931.2441438-1-chengminglin@mxic.com.tw>
 <20261130054931.2441438-3-chengminglin@mxic.com.tw>
Date: Mon, 30 Nov 2026 16:39:02 +0000
Message-Id: <179605674208.253439.15004520517575916319.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=704; i=broonie@kernel.org;
 h=from:subject:message-id; bh=xZRuNbt+SWXi27XcfKVJq2Bkcfnw5q/b3zYv0ZHtDNU=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLJ5ly3TW7bEIPWYm2ZY03bHJZ7BpqltU6ImdaQWcCmw2
 qfohid0lLIwiHExyIopssRlcb+sL3m9hu/gwjaYOaxMIEMYuDgFYCKu1YwMhyNuP9965kvSusBK
 PkaHh/u4fZ3Db5wvm6A4c365z2O9NIbfLP/M/8gbfDhj9b54Obtxl+zESZfzIz69tGeZMqnwVrw
 gGwA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> Add a -x/--dtr option setting SPI_IOC_XFER_DTR on every transfer of the
> message, so that Double Transfer Rate transfers can be exercised with
> spidev_test. Like the bus width options, it applies to all the
> transfers. Report it along with the other device settings.

> Controllers without DTR support reject such transfers, in which case
> spidev_test reports that the message could not be sent.

But old kernels that do not understand flags will silently ignore the
flag...  I'm not sure there's a good fix for this other than a new
ioctl() number, what we should have done is explicitly check that the
pad bytes are 0 but that ship has sailed.

-- 
Mark Brown <broonie@kernel.org>
