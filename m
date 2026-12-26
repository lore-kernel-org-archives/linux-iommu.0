Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300877;
	b=Fe2lOghYyC3AazqXaGRVyELcVTlJJE/oyUcQRjfkMkDn2ApA+6hgC1iqm8tzRi6xYn8b
	 kcl1JNfqNWF5k/s4W692xXkYkA3DHJYhXHyIVV6RyMxK2926LREwZGpSesEYun//RvxW+
	 cqIY+nFp87kMdTJKRXdWN43Y0cISXx1gTlyT1C6/vDQJbzO6td5fpzCH+4hnqdig8xc/G
	 4zu33todLWq2FVIqKHVkAkRyqXjmCK2BUC79gK1yoKQK89mbW3le9VeYrJE7akUeIpNem
	 SndqmEWagw7z5Qd5tWMnX+hXMEeCeINa12DRYQ2R+rfbuLT7/vTd53gTY0kjg39LTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300877;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=yjvAGNrehIQ15aAdVWceFW6WtEOrqcATpiQYIv7Dxtk=;
	b=RAmpOR3gp2tVCg35ErmnrSf/g8L5TpNgmL/vhw2Pk6IUQo1YlP3lhXDED0/b55kVCxzu
	 h4PUANZB2ua4Hvw4b3JaGkajm5eV0E6qNsGdSXhPK+M7rTcElxrDILJvupcVc0nOcplu7
	 HzDoCwhWG8iEnaa50/+AwKlD427nnQW5eHNNGXyO9XlXCokFbmL0B0hKMVbGIql/qJLLx
	 IaRbNpfQjEMlzkDs8YWD/L9CwSJb2txhgSLaxttl1wuH2lL7j4uffwChYgkwAHW5GakjG
	 x8ZCaqQJrjN+LAzyParKmab3FTD9d662CpE623KN9ZWQ9MVPriLEz/9XhcbPO6XMeAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hzhxyxzI;
	arc=none smtp.remote-ip=115.124.30.98
Received: from out30-98.freemail.mail.aliyun.com (out30-98.freemail.mail.aliyun.com [115.124.30.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A996606A31F
	for <iommu@lists.linux.dev>; Sat, 26 Dec 2026 16:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A996606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=hzhxyxzI
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798300868; h=Message-ID:Date:MIME-Version:Subject:To:From:Content-Type;
	bh=yjvAGNrehIQ15aAdVWceFW6WtEOrqcATpiQYIv7Dxtk=;
	b=hzhxyxzI66HV3IrHSExxXYUqhnTcGawZ/67UOlGnCLowpfTj+aPcWO4eFPqHPjd8zmP1Q52EE1d3XFa3spfHuvaDUm0HV41WNmRHCL9rVJG/nK9F+cZ9HpW2EI+ss4KYTPCygWWNymvO2dJpWobxDTq9/N7HGzNI3aB99vlGa2I=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R821e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033068066194;MF=guanghuifeng@linux.alibaba.com;NM=1;PH=DS;RN=8;SR=0;TI=SMTPD_---0XIkqk70_1798300866;
Received: from 30.42.16.106(mailfrom:guanghuifeng@linux.alibaba.com fp:SMTPD_---0XIkqk70_1798300866 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sun, 27 Dec 2026 00:01:07 +0800
Message-ID: <c0f4f22e-7872-41bf-8eeb-d408c6a1530b@linux.alibaba.com>
Date: Sun, 27 Dec 2026 00:01:06 +0800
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
Subject: Re: [PATCH 1/2] iommu/amd: Fix spurious IRQ disable from high-rate
 log MSIs
To: Ankit Soni <Ankit.Soni@amd.com>
Cc: joro@8bytes.org, vasant.hegde@amd.com, suravee.suthikulpanit@amd.com,
 will@kernel.org, robin.murphy@arm.com, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261218145834.1269554-1-guanghuifeng@linux.alibaba.com>
 <20261218145834.1269554-2-guanghuifeng@linux.alibaba.com>
 <lgodax2b7emdncnasuprqaq26ahinoabu3wdtkzr5vfd2owhxo@3lixuoaegg5q>
From: "guanghuifeng@linux.alibaba.com" <guanghuifeng@linux.alibaba.com>
In-Reply-To: <lgodax2b7emdncnasuprqaq26ahinoabu3wdtkzr5vfd2owhxo@3lixuoaegg5q>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



在 2026/12/23 23:16, Ankit Soni 写道:
> On Fri, Dec 18, 2026 at 10:58:33PM +0800, Guanghui Feng wrote:
>> The log interrupt status bits (EvtInt, PPRInt, GAInt) gate MSIs on
>> 0->1 edges. amd_iommu_handle_irq() clears the status up front and then
>> drains the log in an unbounded loop. Under high-rate logging (e.g.
>> AVIC GALog entries for non-running vCPUs), entries arriving mid-drain
>> raise intermediate MSIs that count as unhandled while the previous
>> thread callback is still running; the spurious detector eventually
>> disables the IRQ ("nobody cared"), permanently for a dedicated
>> IntCapXT IRQ, and the unbounded loop can keep the thread running
>> indefinitely under a sustained storm.
> 
> Hi,
> Thanks for the patch, this looks to be an issue with high rate.
> did you hit this on hardware?
> 

Hi Ankit,

Thanks a lot for the careful review

This issue has been triggered multiple times.

- amd_iommu_handle_irq() loops in "while (status & mask)" and
     W1Cs the status at the top of every iteration, re-opening the
     0->1 edge gate (IOMMU spec 48882 Rev 3.10, MMIO 2020h GAInt,
     bit 10: an interrupt is generated when GAInt goes 0 -> 1).
   - Entries arriving during the unbounded iommu_poll_ga_log()
     drain set GAInt again and raise intermediate edge MSIs.
     handle_edge_irq() does not mask oneshot edge MSIs, so they
     are delivered while the IRQ thread is still in the loop.
   - desc->threads_handled only advances in irq_thread_fn() after
     thread_fn returns IRQ_HANDLED (kernel/irq/manage.c).  While
     the thread never returns, note_interrupt()'s deferred
     threaded accounting (kernel/irq/spurious.c) sees no progress
     and accounts every intermediate MSI as IRQ_NONE.
   - Once 100000 interrupts are counted with >99900 unhandled, the
     IRQ is disabled ("nobody cared").  The poll recovery path
     try_one_irq() requires IRQF_SHARED, which the AMD-Vi actions
     do not set, so a dedicated IntCapXT GA line stays disabled
     permanently.


Thanks




>>
>> Rework the handler to drain at most one ring capacity of entries
>> from a tail snapshot fixed at entry, leaving the INT status bit set
>> for the whole batch so no intermediate MSIs are raised; a zero-budget
>> head/tail probe accepts a backlog whose notification an earlier W1C
>> already cleared. Overflow bits are cleared only by the restart path,
>> which runs in the same pass; if the readback still sees OVERFLOW,
>> e.g. the restart returned early with the Run bit set, another pass
>> drains and retries the restart. If entries remain, skip the W1C and
>> re-run the thread via irq_wake_thread() after cond_resched(),
>> bypassing the flow handler and the spurious accounting. Once the
>> snapshot has been drained, W1C only the INT status bits sampled at
>> entry, let the ERBT1312 readback request another pass for re-set
>> bits, new notifications or leftover overflow, and finish with a
>> zero-budget probe for entries queued after the snapshot.
>>
>> Each batch returns IRQ_HANDLED, so threads_handled advances batch by
>> batch and the spurious detector no longer trips. The gate opens only
>> after the snapshot has been drained, costing at most one edge MSI
>> per batch. Per-invocation work is bounded, but no RT latency upper
>> bound is guaranteed under a sustained storm.
>>
>> Fixes: 72fe00f01f9a ("x86/amd-iommu: Use threaded interupt handler")
> 
> The loop came later:
> 3f398bc7762a ("iommu/AMD: Per-thread IOMMU Interrupt Handling")
> 
>> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
>> ---
>>   drivers/iommu/amd/amd_iommu.h |   2 +-
>>   drivers/iommu/amd/iommu.c     | 166 +++++++++++++++++++++++++++-------
>>   drivers/iommu/amd/ppr.c       |  18 +++-
>>   3 files changed, 149 insertions(+), 37 deletions(-)
>>
>> diff --git a/drivers/iommu/amd/amd_iommu.h b/drivers/iommu/amd/amd_iommu.h
>> index 29355810db7c..0ad38ddc0260 100644
>> --- a/drivers/iommu/amd/amd_iommu.h
>> +++ b/drivers/iommu/amd/amd_iommu.h
>> @@ -81,7 +81,7 @@ int amd_iommu_clear_gcr3(struct iommu_dev_data *dev_data, ioasid_t pasid);
>>   int __init amd_iommu_alloc_ppr_log(struct amd_iommu *iommu);
>>   void __init amd_iommu_free_ppr_log(struct amd_iommu *iommu);
>>   void amd_iommu_enable_ppr_log(struct amd_iommu *iommu);
>> -void amd_iommu_poll_ppr_log(struct amd_iommu *iommu);
>> +bool amd_iommu_poll_ppr_log(struct amd_iommu *iommu, unsigned int budget);
>>   int amd_iommu_complete_ppr(struct device *dev, u32 pasid, int status, int tag);
>>   
>>   /*
>> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
>> index 0f04013f590d..e793b6f5a100 100644
>> --- a/drivers/iommu/amd/iommu.c
>> +++ b/drivers/iommu/amd/iommu.c
>> @@ -1017,21 +1017,34 @@ static void iommu_print_event(struct amd_iommu *iommu, void *__evt)
>>   		memset(__evt, 0, 4 * sizeof(u32));
>>   }
>>   
>> -static void iommu_poll_events(struct amd_iommu *iommu)
>> +/*
>> + * Drain at most @budget entries and report whether entries remain
>> + * relative to the tail snapshot taken at entry (head != tail). The
>> + * ring holds at most capacity - 1 entries while @budget is the full
>> + * capacity, so this normally returns false; late arrivals are caught
>> + * only by the caller's zero-budget re-probe. With @budget == 0 this
> 
> So "more" is never true, and the "if (more)" path looks like dead code.
> 
>> + * is a side-effect-free probe of head != tail.
>> + */
>> +static bool iommu_poll_events(struct amd_iommu *iommu, unsigned int budget)
>>   {
>>   	u32 head, tail;
>>   
>> +	if (!iommu->evt_buf)
>> +		return false;
>> +
>>   	head = readl(iommu->mmio_base + MMIO_EVT_HEAD_OFFSET);
>>   	tail = readl(iommu->mmio_base + MMIO_EVT_TAIL_OFFSET);
>>   
>> -	while (head != tail) {
>> +	while (head != tail && budget) {
>>   		iommu_print_event(iommu, iommu->evt_buf + head);
>>   
>>   		/* Update head pointer of hardware ring-buffer */
>>   		head = (head + EVTLOG_ENTRY_SIZE) % amd_iommu_evtlog_size;
>>   		writel(head, iommu->mmio_base + MMIO_EVT_HEAD_OFFSET);
>> +		budget--;
>>   	}
>>   
>> +	return head != tail;
>>   }
>>   
>>   #ifdef CONFIG_IRQ_REMAP
>> @@ -1053,14 +1066,25 @@ int amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
>>   }
>>   EXPORT_SYMBOL(amd_iommu_register_ga_log_notifier);
>>   
>> -static void iommu_poll_ga_log(struct amd_iommu *iommu)
>> +/*
>> + * Drain at most @budget entries and report whether entries remain
>> + * relative to the tail snapshot taken at entry (head != tail). The
>> + * ring holds at most capacity - 1 entries while @budget is the full
>> + * capacity, so this normally returns false; late arrivals are caught
>> + * only by the caller's zero-budget re-probe. With @budget == 0 this
>> + * is a side-effect-free probe of head != tail.
>> + */
>> +static bool iommu_poll_ga_log(struct amd_iommu *iommu, unsigned int budget)
>>   {
>>   	u32 head, tail;
>>   
>> +	if (!iommu->ga_log)
>> +		return false;
>> +
>>   	head = readl(iommu->mmio_base + MMIO_GA_HEAD_OFFSET);
>>   	tail = readl(iommu->mmio_base + MMIO_GA_TAIL_OFFSET);
>>   
>> -	while (head != tail) {
>> +	while (head != tail && budget) {
>>   		volatile u64 *raw;
>>   		u64 log_entry;
>>   
>> @@ -1089,7 +1113,10 @@ static void iommu_poll_ga_log(struct amd_iommu *iommu)
>>   		default:
>>   			break;
>>   		}
>> +		budget--;
>>   	}
>> +
>> +	return head != tail;
>>   }
>>   
>>   static void
>> @@ -1107,49 +1134,119 @@ static inline void
>>   amd_iommu_set_pci_msi_domain(struct device *dev, struct amd_iommu *iommu) { }
>>   #endif /* !CONFIG_IRQ_REMAP */
>>   
>> -static void amd_iommu_handle_irq(void *data, const char *evt_type,
>> +/*
>> + * The log interrupt status bit is a 0->1 edge gate: while it stays set
>> + * the hardware keeps appending entries but does not raise a new MSI.
>> + * Keep it set for the whole batch so that entries written during the
>> + * drain do not generate intermediate MSIs. Such MSIs arrive before the
>> + * previous thread callback returns and are counted as unhandled while
>> + * threads_handled makes no progress; a sustained storm can then trip
>> + * the spurious detector ("nobody cared").
>> + *
>> + * Each invocation drains at most @budget entries and returns, so a
>> + * sustained storm cannot keep the thread in an endless loop and the
>> + * spurious accounting makes progress. The poll helpers report leftovers
>> + * relative to the tail snapshot taken at entry, so the entry check also
>> + * accepts a backlog with no status bit set. Once the status is cleared,
>> + * a readback plus a zero-budget probe of the ring catches late arrivals.
>> + * Leftover work is picked up by re-running the thread via
>> + * irq_wake_thread(), which sets IRQTF_RUNTHREAD directly without going
>> + * through the flow handler and without polluting the spurious
>> + * accounting.
>> + */
>> +static void amd_iommu_handle_irq(int irq, void *data, const char *evt_type,
>>   				 u32 int_mask, u32 overflow_mask,
>> -				 void (*int_handler)(struct amd_iommu *),
>> +				 unsigned int budget,
>> +				 bool (*int_handler)(struct amd_iommu *,
>> +						     unsigned int),
>>   				 void (*overflow_handler)(struct amd_iommu *))
>>   {
>>   	struct amd_iommu *iommu = (struct amd_iommu *) data;
>>   	u32 status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
>>   	u32 mask = int_mask | overflow_mask;
>> +	bool more = false;
>>   
>> -	while (status & mask) {
>> -		/* Enable interrupt sources again */
>> -		writel(mask, iommu->mmio_base + MMIO_STATUS_OFFSET);
>> +	/*
>> +	 * 1. If the initial status has INT or OVERFLOW set, continue without
>> +	 * probing. Otherwise return unless a zero-budget head/tail probe
>> +	 * finds entries without consuming them. An earlier W1C can clear
>> +	 * the notification without draining entries beyond the last snapshot.
>> +	 */
>> +	if (!(status & mask) && (!int_handler || !int_handler(iommu, 0)))
>> +		return;
>>   
>> -		if (int_handler) {
>> -			pr_devel("Processing IOMMU (ivhd%d) %s Log\n",
>> -				 iommu->index, evt_type);
>> -			int_handler(iommu);
>> -		}
>> +	/*
>> +	 * 2. Drain up to budget from the tail snapshot to free ring space.
>> +	 * Service sampled OVERFLOW even if INT was clear.
>> +	 */
>> +	if (int_handler) {
>> +		pr_devel("Processing IOMMU (ivhd%d) %s Log\n",
>> +			 iommu->index, evt_type);
>> +		more = int_handler(iommu, budget);
>> +	}
>>   
>> -		if ((status & overflow_mask) && overflow_handler)
>> -			overflow_handler(iommu);
>> +	if ((status & overflow_mask) && overflow_handler)
>> +		overflow_handler(iommu);
>>   
>> -		/*
>> -		 * Hardware bug: ERBT1312
>> -		 * When re-enabling interrupt (by writing 1
>> -		 * to clear the bit), the hardware might also try to set
>> -		 * the interrupt bit in the event status register.
>> -		 * In this scenario, the bit will be set, and disable
>> -		 * subsequent interrupts.
>> -		 *
>> -		 * Workaround: The IOMMU driver should read back the
>> -		 * status register and check if the interrupt bits are cleared.
>> -		 * If not, driver will need to go through the interrupt handler
>> -		 * again and re-clear the bits
>> -		 */
>> -		status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
>> +	/*
>> +	 * If the budget leaves snapshot entries, skip the INT W1C.
>> +	 * Here and below, irq_wake_thread() sets RUNTHREAD on the same IRQ
>> +	 * action. It runs again after the current threaded handler returns;
>> +	 * repeated requests can coalesce.
>> +	 */
>> +	if (more) {
>> +		cond_resched();
>> +		irq_wake_thread(irq, iommu);
>> +		return;
>> +	}
>> +
>> +	/*
>> +	 * 3. W1C only INT bits from the initial status. OVERFLOW bits are
>> +	 * cleared by the restart path invoked above; an OVERFLOW the
>> +	 * restart did not clear stays asserted for the readback below.
>> +	 */
>> +	writel(status & int_mask, iommu->mmio_base + MMIO_STATUS_OFFSET);
> 
> Overflow is no longer cleared here. If the restart returns early because
> Run is set, overflow stays set and the thread keeps waking itself.
> 
> IMO, A smaller change is enough to fix "nobody cared": keep the current
> W1C-first order, drop the while loop, and if the readback still shows bits
> set, call irq_wake_thread() and return. Could you try this?
> 
> -Ankit
> 
>> +
>> +	/*
>> +	 * Hardware bug: ERBT1312
>> +	 * When re-enabling interrupt (by writing 1
>> +	 * to clear the bit), the hardware might also try to set
>> +	 * the interrupt bit in the event status register.
>> +	 * In this scenario, the bit will be set, and disable
>> +	 * subsequent interrupts.
>> +	 *
>> +	 * Workaround: The IOMMU driver should read back the
>> +	 * status register and check if the interrupt bits are cleared.
>> +	 * If not, the handler has to run again to re-clear the bits.
>> +	 */
>> +	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
>> +
>> +	/*
>> +	 * 3a. INT set: Request another pass to clear it again. It may be a
>> +	 *     new notification or a hardware set racing with W1C.
>> +	 * 3b. OVERFLOW set: The restart has not cleared it yet, e.g. it
>> +	 *     returned early because the Run bit was still set, or it was
>> +	 *     set after the initial read. Request another pass, which
>> +	 *     drains again and retries the restart.
>> +	 * 3c. Neither set: If int_handler is present, probe with a zero
>> +	 *     budget without consuming entries. This catches entries queued
>> +	 *     after the tail snapshot but before W1C whose notification was
>> +	 *     cleared. Request another pass only if the probe finds entries.
>> +	 *
>> +	 * Skip the ring probe if either status bit is set. The readback
>> +	 * and any ring probe are not an atomic snapshot.
>> +	 */
>> +	if ((status & mask) || (int_handler && int_handler(iommu, 0))) {
>> +		cond_resched();
>> +		irq_wake_thread(irq, iommu);
>>   	}
>>   }
>>   
>>   irqreturn_t amd_iommu_int_thread_evtlog(int irq, void *data)
>>   {
>> -	amd_iommu_handle_irq(data, "Evt", MMIO_STATUS_EVT_INT_MASK,
>> +	amd_iommu_handle_irq(irq, data, "Evt", MMIO_STATUS_EVT_INT_MASK,
>>   			     MMIO_STATUS_EVT_OVERFLOW_MASK,
>> +			     amd_iommu_evtlog_size / EVTLOG_ENTRY_SIZE,
>>   			     iommu_poll_events, amd_iommu_restart_event_logging);
>>   
>>   	return IRQ_HANDLED;
>> @@ -1157,8 +1254,9 @@ irqreturn_t amd_iommu_int_thread_evtlog(int irq, void *data)
>>   
>>   irqreturn_t amd_iommu_int_thread_pprlog(int irq, void *data)
>>   {
>> -	amd_iommu_handle_irq(data, "PPR", MMIO_STATUS_PPR_INT_MASK,
>> +	amd_iommu_handle_irq(irq, data, "PPR", MMIO_STATUS_PPR_INT_MASK,
>>   			     MMIO_STATUS_PPR_OVERFLOW_MASK,
>> +			     amd_iommu_pprlog_size / PPRLOG_ENTRY_SIZE,
>>   			     amd_iommu_poll_ppr_log, amd_iommu_restart_ppr_log);
>>   
>>   	return IRQ_HANDLED;
>> @@ -1167,8 +1265,8 @@ irqreturn_t amd_iommu_int_thread_pprlog(int irq, void *data)
>>   irqreturn_t amd_iommu_int_thread_galog(int irq, void *data)
>>   {
>>   #ifdef CONFIG_IRQ_REMAP
>> -	amd_iommu_handle_irq(data, "GA", MMIO_STATUS_GALOG_INT_MASK,
>> -			     MMIO_STATUS_GALOG_OVERFLOW_MASK,
>> +	amd_iommu_handle_irq(irq, data, "GA", MMIO_STATUS_GALOG_INT_MASK,
>> +			     MMIO_STATUS_GALOG_OVERFLOW_MASK, GA_LOG_ENTRIES,
>>   			     iommu_poll_ga_log, amd_iommu_restart_ga_log);
>>   #endif
>>   
>> diff --git a/drivers/iommu/amd/ppr.c b/drivers/iommu/amd/ppr.c
>> index 2039a9dd71ac..968988094aa4 100644
>> --- a/drivers/iommu/amd/ppr.c
>> +++ b/drivers/iommu/amd/ppr.c
>> @@ -161,14 +161,25 @@ static void iommu_call_iopf_notifier(struct amd_iommu *iommu, u64 *raw)
>>   	pci_dev_put(pdev);
>>   }
>>   
>> -void amd_iommu_poll_ppr_log(struct amd_iommu *iommu)
>> +/*
>> + * Drain at most @budget entries and report whether entries remain
>> + * relative to the tail snapshot taken at entry (head != tail). The
>> + * ring holds at most capacity - 1 entries while @budget is the full
>> + * capacity, so this normally returns false; late arrivals are caught
>> + * only by the caller's zero-budget re-probe. With @budget == 0 this
>> + * is a side-effect-free probe of head != tail.
>> + */
>> +bool amd_iommu_poll_ppr_log(struct amd_iommu *iommu, unsigned int budget)
>>   {
>>   	u32 head, tail;
>>   
>> +	if (!iommu->ppr_log)
>> +		return false;
>> +
>>   	head = readl(iommu->mmio_base + MMIO_PPR_HEAD_OFFSET);
>>   	tail = readl(iommu->mmio_base + MMIO_PPR_TAIL_OFFSET);
>>   
>> -	while (head != tail) {
>> +	while (head != tail && budget) {
>>   		volatile u64 *raw;
>>   		u64 entry[2];
>>   		int i;
>> @@ -205,7 +216,10 @@ void amd_iommu_poll_ppr_log(struct amd_iommu *iommu)
>>   
>>   		/* Handle PPR entry */
>>   		iommu_call_iopf_notifier(iommu, entry);
>> +		budget--;
>>   	}
>> +
>> +	return head != tail;
>>   }
>>   
>>   /**************************************************************
>> -- 
>> 2.43.7
>>

