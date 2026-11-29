Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916465;
	b=GPPatz+c7Py0nuL6o+f1KVVomHnjsFY6VmzhYzUbobmRevOzPR9QikCiUL17fdBw8cei
	 uQWaKPeqq/3/XqnQvmMhm0rZP67/Z5HXdlGEl1xdqbftcGcRDRtQpNQxTQau7Sbp2ZFcj
	 +MS1929BoRq+3jt0gXtGdHX1fOG48Q1zYzVcyxVq4GxHT9su8VI8UUCeIO18ersoD01n6
	 ARzA3y/jBSYaMNs0zm5+fb6C8sbQf7hwyEFJesIMd7ZhKgC8kmMkUVMEsWpMgT2Hmozlp
	 afuwxTZ+xxMtLASRrfCVlFxbkBnB/eIl1+Qu0YU/v0ljvactI3O9nP0Pr8rcx7MMIEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
	b=fWvw6lgHBVGoT3yBuqrjTznKk0AvQopQxtf2qMDL5Uqq0RaxeswrJ/ufIevEMCbX2BRU
	 Qc8H2uyptVfhAZlA11YF4QwQTEPbqrJBxmUDrR95LAIjJMap8q85hc0BltImg3TmvlkEy
	 vchZ0ru3NhfIVwu/gONHB4cshCwHWTGypal0wjvVPVrMD1//WU5KQRPKjoV8YWRn/tEhr
	 fU2RYPEkOYGYf1+7wAQlx0QBhofnt5K4E+ffaD0eQrJU/Vb1b9BW7v5M9eLagz8CZjoiw
	 6z85SVfN5Tl1famRdnDx4C1aljZQa4irvohIYgxbFMjzkQp97tH0wjeSYCZFE65NMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cysdU2IJ;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55C0606A324
	for <linux-api@vger.kernel.org>; Sun, 29 Nov 2026 01:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D55C0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cysdU2IJ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55ade1de0b4so105569901cf.3
        for <linux-api@vger.kernel.org>; Sat, 28 Nov 2026 17:41:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916464; x=1796521264; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
        b=cysdU2IJKQTgbuyyh22Hx9/bWnU7qiZhbx+ZmPrKlWqbuZC2lhPgI/7RT7G0W1Juw9
         WaHMgClec8lyd315JlgroOCo1sKzrgldR30IJ+Amj+R4vgFmW5vIPtoUMAK/mXYssFth
         Nq6kQ+YWxZCb1k/FC3XiPaTcA7mEKtekfOfiDTg3gy9ZjwG0w0L0WxGisna1crqK4Ii/
         wXlCyZrP1it4ghHslcZZCZNX1hCYE7WsWEpxX7jtMWKmRrAyscDCAewxCv+GWfjCafDF
         8Op9zgSmIMjHP8vyVEHLA+ZaDLZ5MtRngJvGPTmhxLX6Nbc0E5wdbvz0paK5LseEtKIc
         ed1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916464; x=1796521264;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=siIK00OFKZAieSP9W1E6xIqyTZ+EBK84xeBvPccINV8=;
        b=FsCBmzL3hLWSjk3kwOddwaBiQ6C+SM+JmYbT7SZJgkSunnAXbtejNap0SjNouHTEzT
         2pUQ/GPJg8mVCBrFqCE3ftvRhEFm5ZJ4KE7KciqcLlA3MQdSmY48uYmz5kC52E8CLzE+
         ShdBq7Z1c0sLwqRVnZtel65oIunMzt2+NI3Mz3+yzSOud2EwG3pCDDxrArUxubtQlD6q
         /PVkg4x5/1NTxX56OMMj+Hy6qpHh8rEx979zgN3SkCQuvako41+2z9D8Qm3OiEk4GUD3
         pMyUmKdfbOSmzzR5ZCC3B5JI1OqkGSu03M2kc78Vhsd+DWbOFE+XeSeMA+MLWz2gsr5R
         aQGg==
X-Forwarded-Encrypted: i=1; AL+hErG/5nG8ZQCl5O3vIaY2gmeKSj3wNEjrllndCwQE5TD3AvbCgEuHqCswXfLzCsV2v/Q6UzraNPBmyGc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Pec6qgvyJo5BeM+xjgAwBWtWGAJ2qeZQhXhWckefHPlN1kW3h
	nMLmFbWZDT8cldZtRAbQUgA72HTkg6Z6EtRmeyF36ViqWFvgxfvWkwms
X-Gm-Gg: AZFdTZcn/mz0s82ERTQ6JrL8vOb2lpYOTYzHRYDXIWuKDvY4qqc8K+obt+4pRXn6waT
	VXuiYRk1rM1Kz4L+w9JwI9+96+ZcRMqyhQy4djxUiMyA2qCjPy09SKmA+rnLq2NpdsBEOgBPaO4
	6qVsVF82SqzyxKHYJ9LwPnPv3nTzwrwRV7MOO0ciLa7N5nkE3lqT1vcO9QYJHGy2/69NGv0z2Sp
	+3NXwaBdDeP5ngdm/8VQDbSQKQXUYpb1qDt9+X6OeUUQT+mmntDaNdxelV9dee7JRLDbbj2hLQH
	dpu0lm42DLhuf3xzqJMcqZ6tqHjeerC4sT/+mEgK9UwKkmvuh630ly72EYQCuytzFecugmGBxZS
	VZqmyZY39ruu2Zoe4gqEc3pvTO96By5QkJV7hgwQPO7JfM5UdAk+O0D1JY6tbD1zwcBkosMilwh
	AHSi5wickCSk8gW8mgr8z7qeYIRk7lTNDGLBqPAd74A7okRgRgX4Z62HJA3LtPvW8TerUc3XkVK
	xuW+//jmPTyNh5GE4Qb2ppdrvLvRr5amVDaY4pkV/8Ld3yA1qDlIKuuN8yeAICJ8IN8pTvr8+wC
	tRl8Wq3sPH0oo7nVESfyKuoKWeTSrXKhVDPK7GzpaVvgEm4pecLGfxtesI6xAYzOzOUe4O78MiD
	BH5wb
X-Received: by 2002:a05:622a:64f:b0:536:c00a:b7a2 with SMTP id d75a77b69052e-55d76ae7fbcmr557907181cf.46.1795916463766;
        Sat, 28 Nov 2026 17:41:03 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d784517casm243533161cf.3.2026.11.28.17.41.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:03 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Kees Cook <kees@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Alexander Aring <alex.aring@gmail.com>,
	linux-api@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] uapi/fcntl: fix the syscall name in the AT_EXECVE_CHECK comment
Date: Sun, 29 Nov 2026 04:41:01 +0300
Message-ID: <20261129014101.57272-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-api@vger.kernel.org
List-Id: <linux-api.vger.kernel.org>
List-Post: <mailto:linux-api@vger.kernel.org>
List-Help: <mailto:linux-api+help@vger.kernel.org>
List-Subscribe: <mailto:linux-api+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-api+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-api+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The comment calls AT_EXECVE_CHECK a flag for execveat2(2), but no
execveat2(2) system call exists.  The flag belongs to execveat(2): the
commit that added it is titled "exec: Add a new AT_EXECVE_CHECK flag to
execveat(2)" (a5874fde3c08), and fs/exec.c, security/ and samples/ all
name execveat(2).

The header is installed for userspace, so a wrong name sends readers
looking for a system call that is not there.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/fcntl.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/uapi/linux/fcntl.h b/include/uapi/linux/fcntl.h
index e43e3de3e9ee..faa63d0b60d2 100644
--- a/include/uapi/linux/fcntl.h
+++ b/include/uapi/linux/fcntl.h
@@ -187,7 +187,7 @@ struct delegation {
 #define AT_HANDLE_MNT_ID_UNIQUE	0x001	/* Return the u64 unique mount ID. */
 #define AT_HANDLE_CONNECTABLE	0x002	/* Request a connectable file handle */
 
-/* Flags for execveat2(2). */
+/* Flags for execveat(2). */
 #define AT_EXECVE_CHECK		0x10000	/* Only perform a check if execution
 					   would be allowed. */
 
-- 
2.43.0

