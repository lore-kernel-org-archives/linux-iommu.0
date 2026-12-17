Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520901;
	b=Us73blY3S3aY+7wc4VXZ0xAk/vr+F5zXcMZYNvDFJoVzMw5yc2s0PdsaZoMZIAPPMe6D
	 9dzI2KpxI7lXEk87JmVMGVdpVRUY0/COAMoaAOEZr4FtnCY1CzY8H+j6uUWZIPvm0LDQE
	 zlsH5DdFpNvmrTAQuqdlxela0Pmt4gRQuuJHifL2cA4nmmaa8k5KiBDNcHpZKUnRWclcQ
	 4NaUlgXgXViTHq3uugTsUTmM5ns+8vbu3AnWg/sy17gdnXtV2a4gJPwjsSclaCoVRTOUX
	 PRpmI36a9VJqVhI35ux1vZ5F1HQxoD1a9GWAxEJbMS7KVLe5aj/C/Xp/0V+Ba20/uTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520901;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=o2XPHQ6mjdxCB+Oi6U5WetV+Lzk+mRpx8X70AdPNq8A=;
	b=rXex1Lf01diJ0jE4LutvNMjiDNi7a4luDYvADtFI/Tu4BFKFQit0EfnfsZFsWD5M2OXp
	 OsgQ/Na+ES6/vByKGh+JGc2m5iG09++PEZTngpph2sJLTsllctcxdoh2MHNSAiYdXnUd1
	 4Xc7aK+Nr16lByUzHb6xxYqN2pMSm/5bZ1Q3/oLdW69JmdJHu1T7DVMIB84ecpry2MiGI
	 d0C5jqtkVj60LqEWmmsmMCvndAU+KmZnWxCWgLwa/Dn3Xslrw8Hn3u55iEH/V1IuWY7Hx
	 38xyXK2rxvs2FLCXKTJY6Dzm7WoRcKk8jXGkixz6Jxpg7yx+IkpVVIGIkJtHHxD2Bpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PLbZAleZ;
	arc=none smtp.remote-ip=115.124.30.133
Received: from out30-133.freemail.mail.aliyun.com (out30-133.freemail.mail.aliyun.com [115.124.30.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75376606A32C
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 15:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75376606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=PLbZAleZ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797520891; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=o2XPHQ6mjdxCB+Oi6U5WetV+Lzk+mRpx8X70AdPNq8A=;
	b=PLbZAleZD6yFHEEtcvtpGIFY5Bb8OSLy+B9895+V5BJWAHXfhxzK5qnvs9wrVYjfdJaPqoq80QWGc6HWWvzBgO65ftv0JjnXo71GyKp9r8V8V1Iexm/E3hrz7w00ldYp5pKfO8yyFF2s3CvD/WYf4dZW8eij8rFrlc5lN9mPoRI=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R311e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037009110;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHbygPb_1797520890;
Received: from 30.221.134.35(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XHbygPb_1797520890 cluster:ay36)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 23:21:31 +0800
Message-ID: <9bae7448-ff7a-49d0-85a1-4aceecb6ed67@linux.alibaba.com>
Date: Thu, 17 Dec 2026 23:21:30 +0800
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Wait for the log to halt before restarting it
To: Vasant Hegde <vasant.hegde@amd.com>, joro@8bytes.org,
 suravee.suthikulpanit@amd.com, will@kernel.org, robin.murphy@arm.com
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261215131618.3120610-1-guanghuifeng@linux.alibaba.com>
 <b9244e37-3f0b-4dad-ad65-63fb4911d6e6@amd.com>
From: "guanghuifeng@linux.alibaba.com" <guanghuifeng@linux.alibaba.com>
In-Reply-To: <b9244e37-3f0b-4dad-ad65-63fb4911d6e6@amd.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Vasant,

Thanks for the careful review.


在 2026/12/17 22:44, Vasant Hegde 写道:
> Hi Guanghui,
> 
> On 12/15/2026 6:46 PM, Guanghui Feng wrote:
>> amd_iommu_restart_log() samples the status register once and returns
>> early if the Run bit is still set, even though the hardware may only
>> be completing in-flight entries.  By then amd_iommu_handle_irq() has
>> already cleared the observed overflow bit, and GALOverflow raises no
>> interrupt of its own, so nothing re-enters the handler: the log stays
>> halted silently.  For the GA log this loses all wakeup notifications
>> for non-running vCPUs on that IOMMU.
> 
> Did you hit any issues with restart procedure -OR- found this enhancement via
> code audit/AI assessments?
> 

This was found by reviewing the driver's log restart path against
the IOMMU spec's restart procedures (spec + code review +
AI-assisted), not from a hardware reproduction;


> Looking into state transition diagram like "Event Log State Diagram" Hw will
> clear EventLogRun bit along with setting overflow bit. Also ideally interrupt
> handler (amd_iommu_handle_irq()) will spend time to read/process the buffer
> before reaching restart procedure.

Agreed that in the common case the Run bit is already clear by the
time we reach the restart path, and the poll's first read then
returns immediately at the cost of a single readl, same as today.

The point of the patch is the spec wording rather than the typical
timing.  The Status Register (MMIO Offset 2020h) descriptions of all
three Run bits explicitly allow Run=1 while overflow is set: the
IOMMU does not write new entries "even when EventLogRun = 1b", and
likewise for PPRLogRun and GALogRun.  Step 1 of each restart
procedure (sections 2.5.1, 2.6.2 and 2.7.4) is "Wait until ...Run=0b
... so that all ... entries are completed as circumstances allow" -
a wait, not a single sample.  Returning early on one read deviates
from that prescription; the poll follows it, while the fast-path cost is 
unchanged.


> 
>>
>> The restart procedures in the IOMMU spec (48882 Rev 3.10), sections
>> 2.5.1 (Event), 2.6.2 (PPR) and 2.7.4 (GA), all require waiting for the
>> Run bit to clear before the log registers can be modified safely;
>> changing the log base or length while Run is set leaves the IOMMU
>> behaviour undefined.
> 
> That's why current code returns early. So this is unrelated to change.
> 
>>
>> Replace the single read with readl_poll_timeout_atomic() busy-waiting
>> for the Run bit to clear (10us poll interval, MMIO_STATUS_TIMEOUT = 2s),
> 
> 2s is too much wait time. I think 100ms is more than sufficient.

Agreed, 2s is excessive.  Will use 100ms in v2 (a dedicated timeout,
not reusing MMIO_STATUS_TIMEOUT.


> 
> 
>> matching the existing Run-bit polling idiom used when enabling the GA
>> log and when disabling it for kdump, and safe in atomic contexts.  On
>> timeout, warn once and log a rate-limited error, then return without
>> touching the log registers.  The helper is shared by the Event, GA and
>> PPR overflow handlers, so this covers all three logs.
>>
>> Fixes: 386ae59bd7db ("iommu/amd: Generalize log overflow handling")
>> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
>> ---
>>   drivers/iommu/amd/init.c | 19 +++++++++++++++++--
>>   1 file changed, 17 insertions(+), 2 deletions(-)
>>
>> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
>> index 58f63298493b..967f40805e4e 100644
>> --- a/drivers/iommu/amd/init.c
>> +++ b/drivers/iommu/amd/init.c
>> @@ -791,10 +791,25 @@ void amd_iommu_restart_log(struct amd_iommu *iommu, const char *evt_type,
>>   			   u32 status_run_mask, u32 status_overflow_mask)
>>   {
>>   	u32 status;
>> +	int ret;
>>   
>> -	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
>> -	if (status & status_run_mask)
>> +	/*
>> +	 * The restart procedures (IOMMU spec sections 2.5.1, 2.6.2 and
>> +	 * 2.7.4) require the Run bit to be clear before the log registers
> 
> Please avoid quoting exact section numbers etc in comment as these may change in
> future version of specs.

Agreed, will drop the spec section numbers from the comment in v2.

Guanghui Feng

> 
> -Vasant
> 
>> +	 * can be modified safely; changing the log base or length while
>> +	 * Run is set leaves the IOMMU behaviour undefined.  A single read
>> +	 * may still see Run set while the hardware completes in-flight
>> +	 * entries.
>> +	 */
>> +	/* Here MMIO_STATUS_TIMEOUT is a timeout in us (2s), not an iteration count. */
>> +	ret = readl_poll_timeout_atomic(iommu->mmio_base + MMIO_STATUS_OFFSET, status,
>> +					!(status & status_run_mask), 10, MMIO_STATUS_TIMEOUT);
>> +	if (ret) {
>> +		WARN_ON_ONCE(1);
>> +		pr_err_ratelimited("IOMMU (ivhd%d) %s log failed to halt\n",
>> +				   iommu->index, evt_type);
>>   		return;
>> +	}
>>   
>>   	pr_info_ratelimited("IOMMU %s log restarting\n", evt_type);
>>   
>>
>> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a

