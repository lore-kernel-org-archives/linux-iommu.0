Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.40
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798105638;
	b=n8kKlj9GxuyHqI1SN6YUiJxTdbEAiMGZCfsODNc1OjSvegxTDi5QKwvkyOoEAqlGd0cN
	 zJDCY6D6MDWjM99rCgwOiOMZNFK3QDAfT0NI3/cBCggdDBRutVTQUFcAgHIGyPFWwziOW
	 9B08hKivLmrISHVmqJqq3GB3wOJ4THQ0mwUfutfTrAoPZGWCr1I7+9qrj/prrmxYYI1E0
	 nYlFRaicMYlmKa3t2CDDRe1Rgu+Skqtm0+Umbfi8I/30dcRX3Q4GGmjciFT9HslNFp0Ah
	 Qpjc7BSIJpqxQk1a6ntXu40MDLUbNaBG+ZPr3baK7BHSjufu3pXkNBEURFQmWmBmEDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105638;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 CC:References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=VDuxBZ/nYimGpXO7yhz+3/MYkqoCM1WTqeMC6a9atmY=;
	b=reV32A1fgx6YWwNRbl8nSCt0+dAf+/Xd1suv6WIUF+F5qiK/+jk9duND0ZxEQSVqT0bQ
	 6tH3jXqsrIJFrRGpBRX2UZD+FlwtMmT4AP9JEGOs5eu6Q+0wPKi2/suM46DujFv1v4HC2
	 KWX8zAE7+nfQQRaSlb4LjapMbGGAjweUSTWc6yCjYvAH1ecOsaVn1dci88xRwWoglGiV1
	 fSJwSEkchF1fWeeIC7QPYlLluw7AIXWQXN/AqXxhHnGxYBhui5MDxycOV/Ypb8s3VpyNy
	 zSHJFaF+PlV3tLFCF16Amv5A9Pby2y24w7IktyNe0xHkp/yh87q7d3dDW8DMlz4uJ/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JI6Zlms7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.40
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011040.outbound.protection.outlook.com [52.101.57.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CB9606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25CB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=JI6Zlms7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QLCxCKWAR3ZJqLaJAKzy/am83NoJpARXppJd3dKT+p93S/3xHYUFQ3nPKuv9kw6nYdhXyv6PDwxWWVr97fEle1b1KMIoVvuSWU4ksEzevdXDxAZodK0Im2i7N3jvYFH6eYu2EE+uQ1sZ9Icfu6TB3PCzA4eXnrCWAc9KLdPS1iXG1KhFfz1w1M7j447eI2KxVerH3PylzadLmnF95TElp0Z0jCH6kKRSp7SxOwpqeJbP2axR626QC1JA2Dq9Qh4YWPI9S9Q1iVZ94PJJQwa2kkvGcXDuov6SJ0SBWq5/BcBUpJZ+Uk43TKmqHganmFoRW4XF0GddgwHWhdqzVIRdww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VDuxBZ/nYimGpXO7yhz+3/MYkqoCM1WTqeMC6a9atmY=;
 b=OUeYR6+ySqyR44jzAHt3Ku06IYD7mhsOzApKOv3LO3UM0328rxbs4oqnwVAiSJlkw4cL8u50zC4QxnM05FSZo2VcSx50ukyFTumze5uCQnHU24h6XLwUjNi9BiI3bWSa0eKlTdPzYC1Gm9sPhclG8BZlBK70xsI0E7FmwWC4MWH6uHhT1rNs/8yCnkHujNx8Nap54OJ8MlyphxbQM/Cey1tW3csPbMUf8p+yopZrpu1ZTdAJH/4tTWDjnAg2f/ZfcaZEr9ZpBcpmvkTaV0Qbx0BK4z5+E1SwZqgxa0okvgG3w/vCDhW33dO0MkgD3oSmsQka2WhO9eQhgEaXwuiWDA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.alibaba.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VDuxBZ/nYimGpXO7yhz+3/MYkqoCM1WTqeMC6a9atmY=;
 b=JI6Zlms7s7peaQRSwkmPA9R6y2HMWBrgxNiPUau0qu92/9GkkuhSD2XcGLkpJjjQzHTOJZM+vpLDJpvf4VQdMHK9emszOHwZDgFbCJxtKtI549YmXkk0rjFij7r/wL/DWoZpytolj111LqorXtaTVxj5rdjPPLnXyXC9MsOxCtg=
Received: from PH7P220CA0093.NAMP220.PROD.OUTLOOK.COM (2603:10b6:510:32d::16)
 by IA1PR12MB9738.namprd12.prod.outlook.com (2603:10b6:208:465::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 09:47:13 +0000
Received: from BY1PEPF0001AE19.namprd04.prod.outlook.com
 (2603:10b6:510:32d:cafe::a2) by PH7P220CA0093.outlook.office365.com
 (2603:10b6:510:32d::16) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 09:47:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 BY1PEPF0001AE19.mail.protection.outlook.com (10.167.242.101) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 09:47:12 +0000
Received: from [192.168.0.108] (10.180.168.240) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 24 Dec
 2026 03:47:06 -0600
Message-ID: <6c31739d-63b7-4aad-8cd0-9aa849bbaa09@amd.com>
Date: Thu, 24 Dec 2026 15:16:51 +0530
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
Subject: Re: [PATCH 2/2] KVM: SVM: Wake vCPUs with pending IRQs when the GA
 log overflows
Content-Language: en-US
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>, <seanjc@google.com>,
	<pbonzini@redhat.com>, <tglx@kernel.org>, <mingo@redhat.com>, <bp@alien8.de>,
	<dave.hansen@linux.intel.com>, <hpa@zytor.com>, <joro@8bytes.org>,
	<vasant.hegde@amd.com>, <suravee.suthikulpanit@amd.com>, <will@kernel.org>,
	<robin.murphy@arm.com>
CC: <x86@kernel.org>, <kvm@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
	<iommu@lists.linux.dev>
References: <20261217144344.508071-1-guanghuifeng@linux.alibaba.com>
 <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <20261217144344.508071-3-guanghuifeng@linux.alibaba.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: Satlexmb09.amd.com (10.181.42.218) To satlexmb10.amd.com
 (10.181.42.219)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BY1PEPF0001AE19:EE_|IA1PR12MB9738:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ba38893-7301-4ef4-fe65-08df61a2e2a0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|36860700016|82310400026|1800799024|376014|7416014|23010399003|10067099003|18002099003|22082099003|6133799003|261009223027099003|3023799007|261021123027099003|261021121427099003|921020|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261026121527099003|56012099006|11063799006|4143699003|261102130727099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	YW8i9EMtib6JjkdDfWGR9ijgUYk6gCqu7DXG6RVJqM5SXt1ZJQUu0mKyO9ZaY8vVTM1lMuvwOH+flnAXHlA4ZrAb+LjDnjtLi4Ws3hUM/H5H+tmWBMloUus/I5t4viT2xJz1OY2HE6h7LnL+1hxXgoBTYOV9qOh0Da1eZrXtpnXgAGjGT1y6qP8Y3Rn+Uviry7ca1tnv/spfAed3EvbOf7i9jLmNR06SPpfkUPZ1fXIJX745+5tg5eLYH1sKE5c2usAYuYxJbMEJ6KASsh49Yhm3NH0Vlp/msw80xVIq+hGBMzYp+KbfCvW5UkDS3zbO/uqXuXXDlkWTS+qQFLRlgaP+Hcig1t4KQD95Qri/AzLLCyIJyUfF1i+xkPz+dfwQvLLTiqFBm+KB6leNBFeEOhyfVde387m+j32ETBAhFvSDx/Aget+T653myPriZdqqMsmgysYxelkwLNWpq3Ltx6zN6SJekH7elc5+5+W7Kf25GVLjmQrY6aDnpdeVktmPkHtdkSwXoH/kIImxasIE1uQ3caPqyeMTdVdDFKNUnZT4GhsGsHCpDxQ0ON919KfoDfvssTXjCARlcVtKIcDF90Gsm8JZUvJmDGIA2LZ/2ks6Goh8p4xoanyT3Z/q1SuWRQTC84dqP9VrjTUj2N19raQKTuwYPTK9pHR4HHV1qkoJsPjVkbyGalNGiBqp3AIiWrj9xFadA7W6rHesJrhrqNEAOVeesihazUES5Qb9zrQQqEuhGiaEI9SCEV/8Oy1V
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(261223233116899003)(36860700016)(82310400026)(1800799024)(376014)(7416014)(23010399003)(10067099003)(18002099003)(22082099003)(6133799003)(261009223027099003)(3023799007)(261021123027099003)(261021121427099003)(921020)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006)(4143699003)(261102130727099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	RJwcBc+DYMPMCH7fgnfjO9up4bFJzjNb5xBtdD9SRfsepsEAr/M9vOHYANaFC7/demaPIunLG7AJ51iRKcuRrvMpFGMUxyrJfvVzVJKV4ebJVCQjvzwZ1lXFm5qNU4eazHL8H66WVoXJKTAv718p7Yfev25gVfICpi2ZihDgqoH5RSj7Y1xnryJJydRas2Ld+je7niJmmFRU7sslXUyyCS5z242kXWgREmfq4XYzmmcrrjiCHKBHHxwvvz8/rE3+anWSHgawU6mEC9Ea9TvvNy5dCt5mksFFtvDM4x6hA6UK0OfkMnSG75eMeiiq9t2wCw9Gx5jhQZRfFVN0rxJE8UYT9dZuM5L8NdxIztZ9qS13beZxH70SNLGZx0J6VO84c++U/Sk5g0uZpeCQoP6Tn/cc6ip6wi3ALFIN5jn/LZAVmaMzS9KcByO7zA/m/IGi
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 09:47:12.3406
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ba38893-7301-4ef4-fe65-08df61a2e2a0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BY1PEPF0001AE19.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9738

On 12/17/2026 8:13 PM, Guanghui Feng wrote:
> Register the GA log overflow notifier exported by the AMD IOMMU driver
> to compensate for wakeup notifications discarded on overflow, a gap
> left by commit af47b0a24058 ("iommu/amd: Handle GALog overflows").  A
> single work item on system_dfl_long_wq coalesces overflow bursts
> without blocking the IRQ thread; the long-running variant suits a scan
> that may walk many VMs and vCPUs.  On teardown, unregister the notifier
> before cancelling the work so no new work can be queued.
> 
> Walk vm_list under kvm_lock for the whole scan, with no allocation and
> no VM references: vm_list additions and removals both happen under
> kvm_lock, so a single hold keeps every VM alive, and kvm_vcpu_wake_up()
> is an rcuwait wake-up that cannot invert against kvm_lock, mirroring
> pvclock_gtod_update_fn().  kvm_vm_ioctl_create_vcpu() publishes each
> vCPU with smp_wmb() before incrementing online_vcpus, so the iteration
> only sees fully initialized vCPUs.  A long hold is acceptable because
> GA log overflows are rare: the log is 512 entries deep and
> commit b03500f03ea0 ("KVM: SVM: Generate GA log IRQs only if the
> associated vCPUs is blocking") restricts GALogIntr to blocking vCPUs.
> cond_resched() between VMs yields the CPU but not kvm_lock, so VM
> creation and destruction are blocked during the scan; that is fine for
> such a rare event.
> 
> The scan reads the IRR backing page directly, bypassing the irr_pending
> software hint that hardware posting does not update, and wakes any
> vCPU with IRR bits set.  No VM-level vendor filtering is needed: only
> one vendor module can be loaded at a time, so vm_list contains only
> AMD VMs.  Over-waking is harmless: kvm_vcpu_wake_up() is a no-op for a
> non-blocking vCPU, and an over-woken vCPU re-evaluates with PPR masking
> and re-blocks.
> 
> Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> ---
>  arch/x86/kvm/lapic.c    | 42 +++++++++++++++++++++++++++++++++++++++++
>  arch/x86/kvm/lapic.h    |  1 +
>  arch/x86/kvm/svm/avic.c | 24 +++++++++++++++++++++--
>  3 files changed, 65 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
> index 68baefabe0f5..f4656a4cf691 100644
> --- a/arch/x86/kvm/lapic.c
> +++ b/arch/x86/kvm/lapic.c
> @@ -834,6 +834,48 @@ int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu)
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
> +	 */
> +	kvm_for_each_vcpu(i, vcpu, kvm) {
> +		if (lapic_in_kernel(vcpu) &&
> +		    lapic_has_pending_irr(vcpu->arch.apic))
> +			kvm_vcpu_wake_up(vcpu);
> +	}
> +}
> +
> +void kvm_lapic_wake_vcpus_with_pending_irr(void)
> +{
> +	struct kvm *kvm;
> +
> +	guard(mutex)(&kvm_lock);
> +	list_for_each_entry(kvm, &vm_list, vm_list) {
> +		kvm_wake_vcpus_with_pending_irr(kvm);
> +		cond_resched();	/* yields the CPU, not kvm_lock */
> +	}
> +}
> +EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_wake_vcpus_with_pending_irr);
> +
>  static int __apic_accept_irq(struct kvm_lapic *apic, int delivery_mode,
>  			     int vector, int level, int trig_mode,
>  			     struct rtc_status *rtc_status);
> diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
> index db071d0b172d..6bf8c96d486e 100644
> --- a/arch/x86/kvm/lapic.h
> +++ b/arch/x86/kvm/lapic.h
> @@ -172,6 +172,7 @@ int kvm_apic_set_base(struct kvm_vcpu *vcpu, u64 value, bool host_initiated);
>  int kvm_apic_get_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
>  int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s);
>  int kvm_lapic_find_highest_irr(struct kvm_vcpu *vcpu);
> +void kvm_lapic_wake_vcpus_with_pending_irr(void);
>  
>  u64 kvm_get_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu);
>  void kvm_set_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu, u64 data);
> diff --git a/arch/x86/kvm/svm/avic.c b/arch/x86/kvm/svm/avic.c
> index 96ca39c0045f..2427072d39a1 100644
> --- a/arch/x86/kvm/svm/avic.c
> +++ b/arch/x86/kvm/svm/avic.c
> @@ -20,6 +20,7 @@
>  #include <linux/kvm_host.h>
>  #include <linux/kvm_irqfd.h>
>  #include <linux/sysfs.h>
> +#include <linux/workqueue.h>
>  
>  #include <asm/irq_remapping.h>
>  #include <asm/msr.h>
> @@ -279,6 +280,19 @@ static int avic_ga_log_notifier(u32 ga_tag)
>  	return 0;
>  }
>  
> +static void avic_ga_log_overflow_scan(struct work_struct *work)
> +{
> +	kvm_lapic_wake_vcpus_with_pending_irr();
> +}
> +
> +static DECLARE_WORK(avic_ga_log_overflow_work, avic_ga_log_overflow_scan);
> +
> +static void avic_ga_log_overflow_notifier(void)
> +{
> +	/* One work item coalesces overflows without delaying the scan. */
> +	queue_work(system_dfl_long_wq, &avic_ga_log_overflow_work);
> +}
> +
>  static int avic_get_physical_id_table_order(struct kvm *kvm)
>  {
>  	/* Provision for the maximum physical ID supported in x2avic mode */
> @@ -1342,12 +1356,18 @@ bool __init avic_hardware_setup(void)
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
> +	cancel_work_sync(&avic_ga_log_overflow_work);
> +	amd_iommu_register_ga_log_notifier(NULL);
>  }


Hi Guanghui

For the next revision, could you send it as a new thread instead of
replying to the v1 thread? When a new version is posted as a reply to an
older one, lore nests the v2 patches under v1 and mixes the discussion
of both versions, which makes the series hard to follow.

Thanks
Sairaj
