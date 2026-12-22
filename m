Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910984;
	b=4WjwhDdOKrkaDyuqzPVjpfE1/l+QU9/gLygJ5KiAHgCkAIAzRdZwuaW0oIILIh6mSvh4
	 BDEbPhG5SjBnoVjJyhv+noGT5MdK7LEmDcAbmqo2w2QNBKn2eT1JUsjnfwES1u1PBjSG6
	 a8gsi/cHMUNuhI5SlTKg15bxU6lo3Z9bKB3of069hQnzlAqpJQZPxtQHZRuq120pZAYeQ
	 9jYnZxCtdgiqqj/pLas5HTpw1q4bvU7O/nHuCk94Y9+RzXkeJqp4jdA/rNEh2tj1TNTn7
	 U6Jw9b3MKO8gLyrXjzJ/YZp9KmcSgIx8NLwy5s8HNkb+iceAe3V8kLijIDcTdmqWiBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910984;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QO5PHtJsQUrl8ns4hzzzmUhOMTFoNFnSG9rcIaK6U2Y=;
	b=FaGLBzM9dPUlhCJrUCF0EDPvXUL3yzfXiG02Yc4S4rpcv66g+v2T9WaCj1atbnnqBnBG
	 es0zCRYFjcjmiv3Xl0lB+u0q/lKAJWTSndixtDaLo5NzYq6+eYsauvZABSQ+XbQw087K4
	 3dQTyne3eJwUCnEI4xSKjpiu9aTwSS6B8kNa5u9fiQgwRjmhXOHssCknrN9HGJX28bVMe
	 qcvoKPpPwT5zba39u3uI6lDtztfz5YC8A5ucyEBW5mfLA1jS8fjir2wuq0QlGBsq99wCF
	 HbDfVfZPuUWESuD3LA6y6YUtXhvnFN+97gjT8LhgXpNwH6saz4qZhHBYGgzwH41VbDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNdVutkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C5B606A31A;
	Tue, 22 Dec 2026 03:43:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNdVutkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABA891F000D9;
	Tue, 22 Dec 2026 03:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910984;
	bh=QO5PHtJsQUrl8ns4hzzzmUhOMTFoNFnSG9rcIaK6U2Y=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QNdVutkh4u0zuSFbsVSuk+qh+Uqerw/wMut9AO+rzf153YOHeNQhpoPsvFgC0WAL9
	 EwrtOmkNLgOqkrZrUe9PMUsRLENTWRDzYJO+LMPJIWkssIsBIZE+bppHCWUHUwYPS9
	 lDoeZJ5f2tEC9I7x4z2GeFqZ0rRdghjKRD3VAiYqM1GO625Jrl3FzDeA1Ia/pHw7qF
	 2n9ssPC9zwP0/Vr5nO9wI7/FU7fLXMZpLz5eEG6+zT+9MleqMPiAGe/9EI14fNQLVm
	 2I/11eqAecayvD+6pG8GJNQMgDjsRiZ7OX1A10NQmaVzoGfLsI1yFdG9sdm48B9Lpf
	 zYdYj3o38dvag==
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
Subject: Re: [PATCH 0/2] liveupdate: Check the ioctl number before reading
 the user size
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Mike Rapoport <rppt@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 pasha.tatashin@soleen.com, Shuah Khan <shuah@kernel.org>, 
 Shuah Khan <skhan@linuxfoundation.org>, 
 Pasha Tatashin <tatashin@kernel.org>, linux-kselftest@vger.kernel.org, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-api@vger.kernel.org, kernel-team@meta.com
In-Reply-To: <cover.1796710977.git.chris@chrisdown.name>
References: <cover.1796710977.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 22:42:59 -0500
Message-Id: <179791097924.2593083.12834928084939828261.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=537; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=qd9x1LaNVLM7u2hbRdgUul9SC7L/ZBqpezBnavPgGVw=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKfHGxqbnyNiJUgUPQRA6j4wVhJFXCee1iX7So
 8VMnoNrFB+JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynxxgAKCRC7dyhM23N6
 3mcqD/9EEwLLfpLv8OtRvvAk7Fu+ROiTzFU9MMVNVDqMmHH1FGyU4qENdOYS5Ivcs1FhaFZL3ta
 CaHfbJYrFcfyVATt6UzqIo0aTvpgqL08fETiOstfu5gmP20s74PWmliUH2QgAOiyxwSDhpa2ePB
 P/NXcPwpOabvgr18yWshUa6+0Z6SD1goABIxdBpYQjb2UtWxd+qI5d2O/0pVyW98nAGbDriVAkx
 rBPWR9yVNAjkLk/NRYnPtuodw86Mqnkg8eylt/wy41vinctXjpTAfvppkpPke2W73cJTcO2XqwY
 dA482nBwtHAKWZFEwBqe6U4zBBgc0AL5OCNBzXA93CWmfjQIOGb1q8CRf36ewRphpEczE/DSbhW
 xr/R/FVFkEgUSVH48iKv77V+S3niPvwVnNZlCjTGf5vXv8pS23AKvnw4ZRqfrwVzP8Izbobw/Op
 QJuIZRnzyyZBQHxoGkovqH4s3Dj5THDSTL1PfSmh6l5OFyhHcBUmXayqdhvNAy3H9PRrGzsyyyz
 gjXCu4uQGP2/AK9wk/bEaC5Yxn7cDbvceGT5IGqP9cDdlVx+37W4rhhBm7qm089hTzZvx3YhPZI
 cEAe39Bq7NYdiUgjNjugpfad7nLIDh6r7V5UzwQaNsOB05fo1CADPhkRBajhh+Q/1jSNAyX6+Yt
 QSQqbeNg3bASpRQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On Mon, 07 Dec 2026 22:23:26 -0800, Chris Down <chris@chrisdown.name> wrote:
> liveupdate: Check the ioctl number before reading the user size
> 
> luo_ioctl() and luo_session_ioctl() read the size field from the
> argument before they check that the command is one of theirs. So
> another driver's command whose number falls inside their ioctl table
> fails with EFAULT instead of ENOTTY when its argument is NULL, eg.
> TCGETS on /dev/liveupdate.
> 
> [...]

Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

