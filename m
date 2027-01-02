Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798916438;
	b=q440qs/3RamGA5V/cC91uzYcjKYJqQIC9vB42+zaUMRaLoV6czPG7FBnUY2ZN5oxx3uG
	 APcd9oYnhPpx6Ihf6zUSaC0YThT4z5Unf3gm4MIyfKVWMkM8wI26upPnxTyk3nWJrRU3B
	 tLg2LeNwFmew9QFh3OB5hyJfKBkepZxgZfgBrw4N2+0cj+dA1vqjFCsFAtPdU68XyQ0ZJ
	 g1QVO7BpvfpPXBrDRIJJo6Yx07ie09cc8+BAz2qRs86aVTEQjaLIRSEW5qbOuNgDLxZj6
	 TRv/dDMIz6/BEbWfpniShPHzSEbjJbyDjAH15N9sdrPwnhz3hI4qNRkX80uNatsFKvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798916438;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EtHa8kKw7anhREn5HRhchMzvCQ53xU5lkbabENQl02U=;
	b=j3ZPV+G7kFyX+c0mLqKuqRmFr+6RTUl+2s1zmrKHfifKtXFIZc2Fg/eB34EEsZcvtG9w
	 36s83L5Akwn6id/YmifaL1tvoz8R+i4Rfd00X50EPcicbTizVkyjmA78eNiYMkbgijFqZ
	 k4S7qh5ai2CsnQCTe1RihnhxUGeSgmLc0EG/3PjzpBzsSsbdc2t4be3TRswvFExyTmF5Q
	 Halp+tkC/ggPkHHmKvaBrbsplg8jBFbjNGkMmqvLP1lq8PRoa/Qqz3peFw8v19zJTjJDB
	 D0JOannnNIh10ujdu1PjI+HLSfvqkDQrIQFG4MaokHdgd0H+XBjmqm1MdsDpxjl1xEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xl1k0zVN;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5303E606A31F;
	Sat,  2 Jan 2027 19:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5303E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xl1k0zVN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Content-ID:Content-Description;
	bh=EtHa8kKw7anhREn5HRhchMzvCQ53xU5lkbabENQl02U=; b=Xl1k0zVN3GaKHXPcw17GdIxJ+w
	CgbSqtFCqVIVYG7DKrccAtNDs+kXUUXwWJ09jdHr/AHDLtCLEKQI1IzV8j9bFL3x5CkWeWCy4Uzhc
	2pm42unEPd5RLo0hnt8GFlD7DpC6ORPWmNc6Jk0N1I0BYP/5b1udrwEu8MDoqUwcgcYQ9VZR0JWYo
	XGyPM/XcDx5xxPkui+J577brBMZc7nsG8vy6gWzmW/S2TQMlzC1pUsEYalhgWbCt7ZBY1N5WBdc+L
	yRwCSgnOXx3XBC8J/ZC0tS/Sp/XUnoAtCu1QjvOvm1WykM8p/z6ckLoYyZFfa560wlN22pNxf1ajB
	uAN+zdqg==;
Received: from [50.53.43.113] (helo=[192.168.254.34])
	by bombadil.infradead.org with esmtpsa (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xk4LE-00000002oNZ-0KjI;
	Sat, 02 Jan 2027 19:00:36 +0000
Message-ID: <6fdca59e-e415-4767-a62b-38af6107bf2b@infradead.org>
Date: Sat, 2 Jan 2027 11:00:35 -0800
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
Subject: Re: [PATCH v2 4/4] block: move block IO controls from fs.h to blkpg.h
To: Bart Van Assche <bvanassche@acm.org>, linux-kernel@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>, David Howells <dhowells@redhat.com>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-trace-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Alexander Viro <viro@zeniv.linux.org.uk>,
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>,
 linux-api@vger.kernel.org
References: <20261217235100.1583480-1-rdunlap@infradead.org>
 <20261217235100.1583480-5-rdunlap@infradead.org>
 <74c9669f-9bb7-46ab-a5af-ff8d8c2aaf4c@acm.org>
Content-Language: en-US
From: Randy Dunlap <rdunlap@infradead.org>
In-Reply-To: <74c9669f-9bb7-46ab-a5af-ff8d8c2aaf4c@acm.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Bart,

On 12/17/26 5:07 PM, Bart Van Assche wrote:
> On 12/17/26 3:51 PM, Randy Dunlap wrote:
>> David wrote in 2012 in fs.h
>> (607ca46e97a1 ("UAPI: (Scripted) Disintegrate include/linux")):
>>   probably all these _IO(0x12,*) ioctls should be moved to blkpg.h.
> 
> That comment wasn't written by David in 2012 -- 607ca46e97a1 was a
> scripted UAPI split that moved pre-existing code from include/linux/fs.h.
> The comment was already present in 7a2deb329241 ("Import changeset",
> 2002).

Ugh, yes. I have run into 'git blame' issues with the commit in the past.
I should have recognized it.

>> --- linux-next-20261209.orig/include/uapi/linux/blkpg.h
>> +++ linux-next-20261209/include/uapi/linux/blkpg.h
>> @@ -4,9 +4,52 @@
>>
>>  #include <linux/compiler.h>
>>  #include <linux/ioctl.h>
>> +#include <linux/types.h>
>>
>> +#define BLKROSET   _IO(0x12,93)    /* set device read-only (0 = read-write) */
>> +#define BLKROGET   _IO(0x12,94)    /* get read-only status (0 = read_write) */
>> +#define BLKRRPART  _IO(0x12,95)    /* re-read partition table */
>> +#define BLKGETSIZE _IO(0x12,96)    /* return device size /512 (long *arg) */
>> +#define BLKFLSBUF  _IO(0x12,97)    /* flush buffer cache */
>> +#define BLKRASET   _IO(0x12,98)    /* set read ahead for block device */
>> +#define BLKRAGET   _IO(0x12,99)    /* get current read ahead setting */
> 
> Moving these into blkpg.h introduces new macro redefinition warnings for
> userspace code that includes <sys/mount.h> before <linux/blkpg.h> with
> -I or -Wsystem-headers. Previously <linux/blkpg.h> had no overlap with
> glibc's <sys/mount.h>, whereas glibc defines BLKROSET..BLKRAGET with a
> space after the comma (_IO(0x12, 93)), causing GCC and Clang to warn on
> all 7 macros. (Note that glibc has no space after the comma for
> BLKFRASET..BLKGETSIZE64, so adding spaces uniformly would shift the
> mismatch to those macros instead.)
> 
>> +#define BLKBSZGET  _IOR(0x12,112,size_t)
>> +#define BLKBSZSET  _IOW(0x12,113,size_t)
>> +#define BLKGETSIZE64 _IOR(0x12,114,size_t)    /* return device size in bytes (u64 *arg) */
>> +#define BLKTRACESETUP _IOWR(0x12,115,struct blk_user_trace_setup)
> 
> Also note that while adding <linux/types.h> covers __u64 for
> BLKGETDISKSEQ, <linux/blkpg.h> still isn't self-contained in userspace
> for BLKBSZGET/BLKBSZSET/BLKGETSIZE64 (which expand to size_t) or
> BLKTRACESETUP/BLKTRACESETUP2 (which reference structs from
> <linux/blktrace_api.h>). That was already true in fs.h, of course, but
> is worth keeping in mind if userspace is encouraged to include blkpg.h
> directly.
> 
>> --- linux-next-20261209.orig/include/uapi/linux/fs.h
>> +++ linux-next-20261209/include/uapi/linux/fs.h
>> @@ -14,6 +14,7 @@
>>  #include <linux/ioctl.h>
>>  #include <linux/types.h>
>>  #ifndef __KERNEL__
>> +#include <linux/blkpg.h>
>>  #include <linux/fscrypt.h>
>>  #endif
> 
> Unlike the earlier fscrypt.h and mount.h splits -- which moved symbols
> into brand-new headers so <linux/fs.h> exposed the exact same set of
> definitions to userspace -- including <linux/blkpg.h> here exposes
> BLKPG, BLKPG_*, struct blkpg_ioctl_arg, and struct blkpg_partition to
> every userspace consumer of <linux/fs.h> (and transitively io_uring.h,
> aio_abi.h, btrfs.h, ext4.h, etc.).
> 
> In particular, struct blkpg_partition uses raw `long long` rather than
> __s64, which introduces new -Wlong-long warnings for userspace builds
> compiling <linux/fs.h> with -std=c90 -Wpedantic or -std=c++98 -Wpedantic.
> 
> Finally, if the block ioctls do move out of fs.h, please also update the
> comment in include/uapi/linux/blk-crypto.h:
> 
>   /*
>    * These ioctls share the block device ioctl space; see uapi/linux/fs.h.

Thanks for all of your feedback. I'll consider what to do (or not do)
about all of this.

Regarding your reply patch 0/4, are you suggesting that the block ioctls
should be in a new header file, such as blk-ioctl.h?

Jens, what are your thoughts about all of this?

Thanks.
-- 
~Randy

