Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259716;
	b=kX9iFlNyPEp7kxFrek1uTCtqqOCyLoweSRhkIz8ppoc+x/TVNNBUkCAJqm2k7nRjyvhS
	 ddXFEd9OVNJgMabQHHyeTKz3PGTk7TLx6ljXhFP80quWNx/8auDxxqCHnBOon4ctgyTW6
	 tIUKw+fHP+R/MnN+rC7Z2PskDgy+qxJOphnnRb13AyA1Qvbs2PYuizoBmnnRrQRU5wWcC
	 M8uodKxyOYHLAhG4h8cZD3k/2T4Fko/q/xw9fe/JA3H2IVEF7LCGNbOGTk4bfds9h2yt0
	 6HmoZQbWeHTX2f/SNjXfHiyq048BIsX4BI0pi8RNfFRIUMlc3rkCHI+8+SQK9gwNHIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259716;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u4TZ7XAtJa5PhRaFF77/hZoMQrMHqxpbSkcb7rwFAeE=;
	b=ST4ikUEibmKqArj/w0DA4CWVdQo4UNi3JbOMoz+T2OUx5T0XMnrlrCUHnBPnM3gSdwdB
	 zrMfAscRxwmZ5jRKUkIwaPIgt5VAvcdOz6E5MCMmtJT4kzpRyi1KmYWtxOUVUEvvP38R6
	 QYOjqluHk9ro8Lm7jfeHLSXUpYgyeAms7IFaLfz5CLvFCJzjc2Jb5euwtYn28tD3HZhND
	 IHY+k3QwbeFS2ci4BcS/5pWPX+QViK5ZJf0VYaJ1brpPVATdDIspyxqByS2ptG+RCc1T1
	 PrYsB9fYVjGl7ZJLWufpLUFcqSOBj0q7HIE088rE0AK/W9M6I5AtcLTs7tS6ioEJavg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCFVZ0Nu;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C45606A6AA;
	Mon, 14 Dec 2026 14:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C45606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZCFVZ0Nu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797259715; x=1828795715;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=u4TZ7XAtJa5PhRaFF77/hZoMQrMHqxpbSkcb7rwFAeE=;
  b=ZCFVZ0NuZr8QhHJSJn7By5SnUMCanF9E+QzpeR8gh/RZTAM1pwroCGwv
   SsahRSctg8H7VSmlC7RFDBfjsO9g+DDFRbHm7piHQhoGAhwPFMYEN/gNW
   WV3Jb+7W4PHBLfz/BS9z3mNfsM76xQzDX2l0asjSGhDQqDZtNGrJZ05mu
   3XO33tWiIUzl2Bd3B2g13D4eKYud8xvL51g6y7JBVGHcsrr9C6zxGFZlJ
   aqgd6OSKmzau6DRc/HLEbl7iOgwcQPwuLbfoETW0n0tZE4hEi3fqKmrVw
   NlldYDoKd3uo45OHDYEkyPOlD75J7GzlQd9Gk7JAzyw8do4OAuktfxA+Q
   g==;
X-CSE-ConnectionGUID: mAiupbAEQSeyHRal75lmbw==
X-CSE-MsgGUID: p0HUo7RDSXW+dJvykZ2irQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6300507"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6300507"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:48:34 -0800
X-CSE-ConnectionGUID: awdrYfBbSNWDD4H2pWg7OA==
X-CSE-MsgGUID: 3hvPBqZXReevayk0+sllgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16572877"
Received: from linux.intel.com ([10.54.29.200])
  by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 06:48:34 -0800
Received: from [10.246.17.17] (unknown [10.246.17.17])
	by linux.intel.com (Postfix) with ESMTP id 5711E20B8DD7;
	Mon, 14 Dec 2026 06:48:31 -0800 (PST)
Message-ID: <db672f43-9af9-448d-a2a2-8667bc57d107@linux.intel.com>
Date: Mon, 14 Dec 2026 15:48:30 +0100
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
Subject: Re: [PATCH 2/2] i3c: master: Expose GETSTATUS CCC via sysfs
To: Greg KH <greg@kroah.com>
Cc: alexandre.belloni@bootlin.com, Frank.Li@nxp.com,
 linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-api@vger.kernel.org, dawid.glazik@linux.intel.com,
 maciej.lawniczak@intel.com, iwona.winiarska@intel.com,
 Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
References: <20261211115602.3334952-1-oleksandr.shulzhenko@linux.intel.com>
 <20261211115602.3334952-3-oleksandr.shulzhenko@linux.intel.com>
 <2026121133-dioxide-endocrine-b9b8@gregkh>
Content-Language: en-US
From: "Shulzhenko, Oleksandr" <oleksandr.shulzhenko@linux.intel.com>
In-Reply-To: <2026121133-dioxide-endocrine-b9b8@gregkh>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/2026 1:46 PM, Greg KH wrote:
> On Fri, Dec 11, 2026 at 12:56:02PM +0100, Oleksandr Shulzhenko wrote:
>> From: Oleksandr Shulzhenko <oleksandr.shulzhenko.viktorovych@intel.com>
>>
>> Userspace may need to know whether a target device is still available
>> on the bus. Add a read-only "status" attribute to I3C target devices,
>> which sends a GETSTATUS CCC to the device and reports the returned
>> Device Status. The read fails if a response to the CCC could not be
>> obtained.
>>
>> Signed-off-by: Oleksandr Shulzhenko <oleksandr.shulzhenko@intel.com>
>> ---
>>   Documentation/ABI/testing/sysfs-bus-i3c | 18 ++++++++++++++++++
>>   drivers/i3c/master.c                    | 16 ++++++++++++++++
>>   2 files changed, 34 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-bus-i3c b/Documentation/ABI/testing/sysfs-bus-i3c
>> index 19f5cf8b1b11..90ef1fe4a6cf 100644
>> --- a/Documentation/ABI/testing/sysfs-bus-i3c
>> +++ b/Documentation/ABI/testing/sysfs-bus-i3c
>> @@ -155,6 +155,24 @@ Description:
>>   		See the I3C specification for more details about these HDR
>>   		modes.
>>   
>> +What:		/sys/bus/i3c/devices/i3c-<bus-id>/<bus-id>-<device-pid>/status
>> +KernelVersion:  7.4
> 
> Obviously this can't go into 7.4.
> 

acked, thanks. Hope we can make it to 7.5.

>> +Contact:	linux-i3c@vger.kernel.org
>> +Description:
>> +		Read-only attribute that exposes the Device Status of device
>> +		<bus-id>-<device-pid>. Each read sends a GETSTATUS (Get Device
>> +		Status) Common Command Code (CCC) to the device and returns the
>> +		16-bit Device Status it replied with, as a hexadecimal value.
>> +		The value is not cached, and the read fails if a response to
>> +		the CCC could not be obtained.
>> +
>> +		The Device Status reports the pending interrupt, protocol
>> +		error, activity mode and vendor reserved fields. See the I3C
>> +		specification for more details.
>> +
>> +		This is useful for checking whether a device is still present
>> +		and responding on the bus.
> 
> If a device is not present or responding on the bus, why does it show up
> at all in the system here?  Shouldn't it be marked "gone" and removed
> from the device tree?
> 

Since all I3C devices are supposed to support Dynamic Address 
Assignment, by default, they do not have to be described in the device tree.
A device shows up in the system being discovered earlier, through DAA or 
Hot-Join. I3C subsystem has no way for a target to tell the controller 
that it is leaving the bus. Even if it had - the target may still 
disappear silently, while a master is still present (i.e. an I3C target 
is hosted on some other device which has been powered off).

> And does this have side-affects for when it is run?  Will it disturb
> normal device operation if a driver is trying to use it for something
> else?
> 
> thanks,
> 
> greg k-h

It is sent as a separate frame, like any other CCC or private transfer 
(for which there are also userspace interfaces), so it does not disturb 
normal device driver operation.

There is one side effect on the target, which I missed: according to the
MIPI I3C specification, the Protocol Error bit is cleared each time the
controller reads the status. No in-tree driver uses that bit today, but
a future one could, and a read from userspace would then hide the error
from it.

The sashiko review suggested making the attribute root-only - thus it is 
executed under the same rights as a write attribute (which might be more 
harmful then the error bit clean-up), but I would like to hear reviewers 
opinions first.
Thanks.

