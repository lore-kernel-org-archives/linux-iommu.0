Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105246;
	b=HFHdtXo7lc5rToc9+IDfg038/eIs9Xq55gRgGpZ1gcJAFTPVBYzgSrmcCLILY4UTB8KI
	 uFdfpfk2sDzKxJ0fRSKZfnrvsVAob4G9zh9XBOzKTurbG8FXF9/6SKYyFjH1aY7O9K+1o
	 h3eNdm6dP4+O/w/nZwbs9RwrpqMKXtVMx4vSzf8/FMqcj13Uj4MpRMreb49gjqwABiEK1
	 0HhSsuKGVy0Bs7eQUfrw18KeYGGCJkNLekBl190uMXbV16+wv9Q3DuisZNMnhHzQhbIbm
	 eVAq2jJPNsVhEp59O6E7CurJKpZ3eo0jkvM8Ar9YouKlrlayXCMeyfDt6lRFbt59yag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105246;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=KutcAAFHDiHdESVC/lbSinGH83h7iWLatTzV7r5TDEM=;
	b=zAlhWb/wUTKqxX6YoxXqiAdRRyPPSSRNSdoWfuBIwmQAPaZvQXve4mnYpMFNkaPGYhZs
	 3hLxcom510Cy/92TeyZ7v5S47CYmDwV3UP8Bgw797wf7LMYGCxeAA1rltGrvdaWNvC68i
	 doy6oY0aGWBUwFs+z/9xlxy8F6tmCGpknK+g5Z7ro+3kCXXNfyrNfS43USswsyJPt0N68
	 tOu4JEPnVwolAQNe3YQlHPZ4L64VasUuM+jW9iL9Yh/EIKa09C1yM3UPJTzqiW/zfzZ2W
	 vYptlgluLZP4H81Mqdb78a9f8qQ4aUGVVTwaQxFDQZhAIaNpKO3UHfnYmj0RXtAULMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C9ncquYf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.14
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012014.outbound.protection.outlook.com [40.93.195.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674B8606A324
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674B8606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C9ncquYf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vXDBdaXTE5HvnE/ey2dNDkOzEmSN6xDEyfNoB83V+K1WBebItUnDNnSvC5iBljeoslHW9Vd9a8tb8QkzOg3FVnUXDgncrmIeEY1Hm505F5pOFsaDPv7Gr589EnWoC+3UHWiUD4e/q4gb9cYF8FT+6ru68jjwKVT8LpSUcjkiQ2YIr4/1SHmKuaWL3Gjly7VmHXzK+ZxcD4j5pm1QXtglB/oIOcHtAwLJYbWwcCDmdXPUHgYehO9WUUaG95yNwYOE/t/jC7f91JglgseEVScyk/fTBzuxY/pNuyf6GPwbAAnXBjwUtU8/BRitgVkU77QvwkqgH17hZtdF8EkbA9W6fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KutcAAFHDiHdESVC/lbSinGH83h7iWLatTzV7r5TDEM=;
 b=IHRe6P+QG0zgqhn828BfPMcaB2a/xKGc/hjEQF8iiEObZveQzIYkWoVNIKc88LFA3f3M+6O+T8S8Dz14/unWBbs3KfxgwDf+vC2SZOchzl+a7+Jc/Zld/PSrz9fY+dFB4BrWa0H0HU7OzNJoxyISermDg/iyf+4lDrar006UZ3bEFiKLU9fo2Uzkk6PaTwHMwK6jKm8TZG6Y3lhQuLHvIRVV+7SlFMu6uvOQbZyhGbr7dmS7kzB2aW1Aha7gjgex0QmJNIEkCKQilnKUaXy6N9Y5OPxsUoNhmS868Gcf0jpu8yELYguTqCeaekr0LIv9w6ofThMmmJL0mstkF+JuuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.alibaba.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KutcAAFHDiHdESVC/lbSinGH83h7iWLatTzV7r5TDEM=;
 b=C9ncquYfFb9aJsFppnUVaePDve7Z5vu8SSMgTgwac6sinExRkv+NCCa50KNqW09FFF3SZgNS+xESc8HaauOtGEILYMyLu2y1qikj10j/SU96hy7WVMBd+XzhdO0ky6WJbk+yHd58QydJZLxkGSTlF/VEHrntCFVJheeWp3U4nA0=
Received: from PH7P221CA0066.NAMP221.PROD.OUTLOOK.COM (2603:10b6:510:328::29)
 by SJ2PR12MB7920.namprd12.prod.outlook.com (2603:10b6:a03:4c6::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 09:40:39 +0000
Received: from PH4PEPF0000B60E.namprd21.prod.outlook.com
 (2603:10b6:510:328:cafe::48) by PH7P221CA0066.outlook.office365.com
 (2603:10b6:510:328::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend
 Transport; Thu, 24 Dec 2026 09:40:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH4PEPF0000B60E.mail.protection.outlook.com (10.167.243.89) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.779.0 via Frontend Transport; Thu, 24 Dec 2026 09:40:38 +0000
Received: from [192.168.0.108] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 03:40:33 -0600
Message-ID: <226894f0-4872-4037-9a2c-8ffb96368e7a@amd.com>
Date: Thu, 24 Dec 2026 15:10:13 +0530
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
Subject: Re: [PATCH v2 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the GA
 log overflows
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
CC: <bp@alien8.de>, <dave.hansen@linux.intel.com>, <hpa@zytor.com>,
	<iommu@lists.linux.dev>, <joro@8bytes.org>, <kvm@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <mingo@redhat.com>, <pbonzini@redhat.com>,
	<robin.murphy@arm.com>, <seanjc@google.com>, <suravee.suthikulpanit@amd.com>,
	<tglx@kernel.org>, <vasant.hegde@amd.com>, <will@kernel.org>,
	<x86@kernel.org>
References: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-1-guanghuifeng@linux.alibaba.com>
 <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
Content-Language: en-US
In-Reply-To: <20261224080719.180959-3-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH4PEPF0000B60E:EE_|SJ2PR12MB7920:EE_
X-MS-Office365-Filtering-Correlation-Id: 682f69b9-3a79-4b50-ee7f-08df61a1f80e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|82310400026|1800799024|23010399003|376014|36860700016|7416014|11063799006|4143699003|56012099006|261009220027099003|6133799003|261009223027099003|261009221727099003|261009223327099003|261009221227099003|18002099003|22082099003|261026121527099003|261102130727099003|261022075727099003|261028144727099003|261021123027099003|261022105027099003|261021135927099003|261022113327099003|261021121427099003|261026140227099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Sl/lcgI43w1F5EZPn5hwMG3QwGSkeIX6cBWNoAoFAy58dqBb78GKl2PTinlRLL/RRDFLQH+wNdv/cG4yOXzVfKx0nv+NCr38LKMLQQtjfQS1tL5cQv5QDIwvnygGboWBzDczlvL0tWaKmmtHREWM1MHos5aGMI5aPd/VGJxLPyit0oX5isjWVnWfk9JVSVT5KAX9nN3iyLEKmrpRcv2Dk9JPxp+zJIUqD8/TS+ZSrFUsMi59IqBuG46T0H3HU7N++94h2r1NquibH/4wkpyIPYzHVJ6319+IXruhicvZGS58hk5XjfqeZfkIZb8LbTC9KXBti8mVFrXT6Gzt+zsFrvCcdjLy84r0g8CcJwV1WZwdbWc48VRyFqICyq8n3lTX2Ap46FVx+/XrNudZrIhyjx+fcktHg0MDrC9wVzD7aLSJ3FByfZ8BpkV6nGd24O+N5SG636jDPVqbBaDoYeBBr3mnyGYTSnGQ9fQdGquCXn+z+ckiIXDTW+MkCtzW/ehqF6pPfMNRDW9zPY13uuOjdQf4zBvQQyjvmE/RqhQSDAmJOZTFasPpJVWTCiqDJpqgeKDR5eFwZo5azTrgG5pGPijJoQoaw4jbRrKXZKHm43w0Fa4L9bUSV+1b3sD9Q52ElrY05BI/kS4gyyVCsVPdxl873GVRNkTNr3TymuhxiMn6dSyjDf2wSFR5McSpUyI1VP6GtMXlQK7X27RBG9L2gA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(82310400026)(1800799024)(23010399003)(376014)(36860700016)(7416014)(11063799006)(4143699003)(56012099006)(261009220027099003)(6133799003)(261009223027099003)(261009221727099003)(261009223327099003)(261009221227099003)(18002099003)(22082099003)(261026121527099003)(261102130727099003)(261022075727099003)(261028144727099003)(261021123027099003)(261022105027099003)(261021135927099003)(261022113327099003)(261021121427099003)(261026140227099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TEmfPkg0+AeRozr5A2ciPCtlUadgzxGycSYzTC+AEhEOPvwWSbJFSp1sczIJwao0ryjZNAZAPb4TZl/D7O5iJkmeXj3xhluNMyNBFbEWDDfIyDPytVAsdqIleBDLWdyehIBYlcvi6Ir6dPKQeib/uNdSImJ/m533qmrSU39IHQtJp3IJ2Kpq241DWorCTwf3flQmT1OJlgC1yJtPMCkaMCtzqBfffG7BbmemhGL9sO8z9V3NFOX3h9VpZAAg+yLmULfb4i8seebxn2IIyQ64m5qAp8YjdSXC5AoPJjNZH5ag96BqsBPVj0CFMAZR3ZmYjf+UEGbaaXKZZsbvqnfJ0pP3JtrFig3l8sjGqjCVNOvMuB9JnoiuKbs4r5WKvpgkWqWibttIPn2n8tx4VnWE3Bbbq4+6QVhOBE4kqJBv42WsQewk+hagFf6Haa1nJ/+p
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:40:38.8448
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 682f69b9-3a79-4b50-ee7f-08df61a1f80e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH4PEPF0000B60E.namprd21.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB7920

On 12/24/2026 1:37 PM, Guanghui Feng wrote:
> Register the GA log overflow notifier exported by the AMD IOMMU driver
> to compensate for wakeup notifications discarded on overflow, a gap
> left by commit af47b0a24058 ("iommu/amd: Handle GALog overflows").  A
> single delayed work item on system_dfl_long_wq coalesces overflow
> bursts, and scans are rate-limited to a minimum interval of 100ms
> between admissions under kvm_lock.  That interval separates the starts
> of two granted scans, not an end-to-end bound on wakeup latency.
> 
> The scan walks vm_list under kvm_lock for its whole duration, with no
> allocation and no VM references, and reads the IRR backing page
> directly to wake vCPUs with pending interrupts.  It does not filter on
> blocking state or APICv activation: both checks are racy and a hard
> filter could skip the wakeup this scan exists to recover.  GA log
> overflows are rare, so the long lock hold is acceptable; cond_resched()
> between VMs yields the CPU but not kvm_lock.
> 
> On teardown, unregister the notifier and wait for synchronize_rcu()
> before cancel_delayed_work_sync() so no new work can be queued.
> 
> Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> ---
> v2:
> - Rate-limit scan admissions under kvm_lock with a worker-owned absolute
>   monotonic deadline (100 ms minimum interval); an early arrival retries
>   against the same deadline instead of being pushed back by each
>   notification.
> - Document why blocking state and APICv activation are not hard filters.
> - Simplify commit message.
> 
>  arch/x86/kvm/lapic.c    | 61 +++++++++++++++++++++++++++++++++++++++++
>  arch/x86/kvm/lapic.h    |  2 ++
>  arch/x86/kvm/svm/avic.c | 48 ++++++++++++++++++++++++++++++--
>  3 files changed, 109 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
> index 884568923044..d89d2fcdc578 100644
> --- a/arch/x86/kvm/lapic.c
> +++ b/arch/x86/kvm/lapic.c
> @@ -840,6 +840,67 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)
>  }
>  EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_find_highest_irr);
>  
> +static bool lapic_has_pending_irr(struct kvm_lapic *apic)
> +{
> +	int vec;
> +
> +	for (vec = 0; vec < MAX_APIC_VECTOR; vec += APIC_VECTORS_PER_REG) {
> +		u32 *reg = apic->regs + APIC_IRR + APIC_VECTOR_TO_REG_OFFSET(vec);
> +
> +		if (READ_ONCE(*reg))
> +			return true;
> +	}
> +
> +	return false;
> +}
> +
> +static void kvm_wake_vcpus_with_pending_irr(struct kvm *kvm)
> +{
> +	struct kvm_vcpu *vcpu;
> +	unsigned long i;
> +
> +	/*
> +	 * Read the backing page directly: irr_pending is only a software hint
> +	 * that hardware posting does not update.
> +	 *
> +	 * Do not filter on blocking state or APICv activation: both checks
> +	 * are racy.  A vCPU can block right after the check and hardware can
> +	 * set IRR right after the read; the atomic IRR update and the
> +	 * IsRunning decision that discards the GA log entry have no
> +	 * software-visible ordering barrier, so a hard filter could skip
> +	 * exactly the wakeup this scan exists to recover.  Waking a
> +	 * non-blocking vCPU is a harmless no-op, so scan broadly.
> +	 */
> +	kvm_for_each_vcpu(i, vcpu, kvm) {
> +		if (lapic_in_kernel(vcpu) &&
> +		    lapic_has_pending_irr(vcpu->arch.apic))

Hi Guanghui,

Instead of defining new function to get the pending irr, you can use the
existing kvm_lapic_find_highest_irr() to determine if the vCPU has any
IRR bit set.

Thanks
Sairaj

> +			kvm_vcpu_wake_up(vcpu);
> +	}
> +}
> +
> +bool kvm_lapic_wake_vcpus_with_pending_irr(ktime_t *next_scan,
> +					   unsigned int min_interval_ms)
> +{
> +	struct kvm *kvm;
> +	ktime_t now;
> +
> +	guard(mutex)(&kvm_lock);
> +
> +	/* Time scan admissions under the lock, not the worker starts. */
> +	now = ktime_get();
> +	if (ktime_before(now, *next_scan))
> +		return false;
> +
> +	*next_scan = ktime_add_ms(now, min_interval_ms);
> +	list_for_each_entry(kvm, &vm_list, vm_list) {
> +		kvm_wake_vcpus_with_pending_irr(kvm);
> +		cond_resched();	/* yields the CPU, not kvm_lock */
> +	}
> +
> +	return true;
> +}
> +EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_wake_vcpus_with_pending_irr);
> +
>  static int __apic_accept_irq(struct kvm_lapic *apic, int delivery_mode,
>  			     int vector, int level, int trig_mode,
>  			     struct rtc_status *rtc_status);
> diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
> index c44764aa207f..a7026e273b32 100644
> --- a/arch/x86/kvm/lapic.h
> +++ b/arch/x86/kvm/lapic.h
> @@ -171,6 +171,8 @@ int kvm_apic_set_base(struct kvm_vcpu *vcpu, u64 value, bool host_initiated);
>  int kvm_apic_get_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
>  int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
>  int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu);
> +bool kvm_lapic_wake_vcpus_with_pending_irr(ktime_t *next_scan,
> +					   unsigned int min_interval_ms);
>  
>  u64 kvm_get_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu);
>  void kvm_set_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu, u64 data);
> diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> index 96ca39c0045f..4358c9c2c276 100644
> --- a/arch/x86/kvm/svm/avic.c
> +++ b/arch/x86/kvm/svm/avic.c
> @@ -17,9 +17,12 @@
>  #include <linux/kvm_types.h>
>  #include <linux/hashtable.h>
>  #include <linux/amd-iommu.h>
> +#include <linux/jiffies.h>
> +#include <linux/ktime.h>
>  #include <linux/kvm_host.h>
>  #include <linux/kvm_irqfd.h>
>  #include <linux/sysfs.h>
> +#include <linux/workqueue.h>
>  
>  #include <asm/irq_remapping.h>
>  #include <asm/msr.h>
> @@ -279,6 +282,41 @@ static int avic_ga_log_notifier(u32 ga_tag)
>  	return 0;
>  }
>  
> +/*
> + * Minimum interval between scan admissions under kvm_lock. GA log overflows
> + * can burst, and each scan walks every VM while holding the lock.
> + */
> +#define AVIC_GA_LOG_SCAN_INTERVAL_MS 100
> +
> +static void avic_ga_log_overflow_scan(struct work_struct *work)
> +{
> +	/* Only this non-reentrant work item accesses the deadline. */
> +	static ktime_t next_scan;
> +	unsigned long delay = 0;
> +	s64 remaining_ns;
> +
> +	if (kvm_lapic_wake_vcpus_with_pending_irr(&next_scan,
> +						  AVIC_GA_LOG_SCAN_INTERVAL_MS))
> +		return;
> +
> +	/*
> +	 * Retry at the existing deadline, even if the notifier already
> +	 * queued another run while this one was in progress.
> +	 */
> +	remaining_ns = ktime_to_ns(ktime_sub(next_scan, ktime_get()));
> +	if (remaining_ns > 0)
> +		delay = max(1UL, nsecs_to_jiffies(remaining_ns));
> +	mod_delayed_work(system_dfl_long_wq, to_delayed_work(work), delay);
> +}
> +
> +static DECLARE_DELAYED_WORK(avic_ga_log_overflow_work,
> +			    avic_ga_log_overflow_scan);
> +
> +static void avic_ga_log_overflow_notifier(void)
> +{
> +	queue_delayed_work(system_dfl_long_wq, &avic_ga_log_overflow_work, 0);
> +}
> +
>  static int avic_get_physical_id_table_order(struct kvm *kvm)
>  {
>  	/* Provision for the maximum physical ID supported in x2avic mode */
> @@ -1342,12 +1380,18 @@ bool __init avic_hardware_setup(void)
>  		enable_ipiv = false;
>  
>  	amd_iommu_register_ga_log_notifier(&avic_ga_log_notifier);
> +	amd_iommu_register_ga_log_overflow_notifier(avic_ga_log_overflow_notifier);
>  
>  	return true;
>  }
>  
>  void avic_hardware_unsetup(void)
>  {
> -	if (avic)
> -		amd_iommu_register_ga_log_notifier(NULL);
> +	if (!avic)
> +		return;
> +
> +	/* Stop the IRQ thread from queuing any more work before cancelling it. */
> +	amd_iommu_register_ga_log_overflow_notifier(NULL);
> +	cancel_delayed_work_sync(&avic_ga_log_overflow_work);
> +	amd_iommu_register_ga_log_notifier(NULL);
>  }

