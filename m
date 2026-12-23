Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798039041;
	b=c95apCvVqYdsjmd0BBqLupbd1KepeQbpW0X9XHPiz+zEsjJxYi6NN0T9cEmowqTk62CS
	 98czn1xlrXUhme1Kzuq4SUhYmhu818kZmiTuzmqJmN/xmqNqfK99NdI+kmKnzO6xIsu+e
	 X650/EzeUlJWHS4Ec9bakoILGiGs2FMzos+9vQxhltHhpmm314hOvVzkpxs4qUSf1ikKs
	 lICcdE6ePoCqhbgsirD788NkMXFQgmLna14iJLqagTbw7cv8RcrDj9LCvkQGCilYqyjg4
	 5UdJ9oY+8gMP6qKmJFclWVHK9O2ZSbjUQ0eUzO8h75/ro5SCmQASx4sDKYApgYWEiNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039041;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=nw0p4P5b7CRJ97rMjbGLGhJz1VS0tZkO9EQjbsjZuDc=;
	b=O2G9KQ9ZYk4pNQsMEsgJsmVUU6pxESGy10IQmElkDZer1n1L5NG+LsEqDSpFseXLEflN
	 +WbZHPFPAAY9C5eIULpr8KJZvLzc8aNael2p/C2BR1FzuImrgMKb3h6HjCuK9ImJQYgDB
	 cTI/G69/u+LebQ6SHWAGMmrL+9/lOmbnLKpCBWH9dPmPO7ZNzKk6WzRt8sWQ+YcKVq34e
	 sfShf/N80OxwrV0G+WIL0pya3wZHWLYl3g7uoi1MIemm4SJvZW+lCAzucL7sZ3E4Ombk5
	 ks8DhGFOyteqkzvdmf+1oQ9adb+kXasfjvJeFarNxnsIbW4PRZsWY82euYpAwCukYww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O6uXdKXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.51
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012051.outbound.protection.outlook.com [52.101.43.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A419E606A31F
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 15:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A419E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=O6uXdKXy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F2iDRiC/Ul+AT540AR5MHrirKwa5o8UPmjNL4DKm3M4QDeM+YBEqH3gtoT3ba4HoBTRn3+p2HwqgqaDgB8y2AcBUgvdBNT5NNaRua9/7KEidpkelV/oVplH5q7s+05VkUQBe8jCElbwEYb+kW7wBVLCqErW2uzPqYqC5/ELp3y5ejCDa0mkO691N+RYd9y8abW6dcyVcwflQdioY5ENkyUlD12Rld1dNgJul8XW4B0H58QCmJNy58EAAy7zSZneDNg3QRhWDkGH/sMsmOqnGfleCU43aSR8KWQcJp55QG4K0cLoTMKHvKbuMoMebYqzTt6mopPXbu2DNtgkXDV4Wbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nw0p4P5b7CRJ97rMjbGLGhJz1VS0tZkO9EQjbsjZuDc=;
 b=BrZMXltLi6UvZ6A5RpMhyj9gLqCQ6nOO7NmQWumegb7C+1qRtrNGtmblRhAutjCYWOkbJPO4zK0kqniwHmC5a39D/3EqGBrL6AgJBp9vz2o/5R+wAvwKWRl7EBfwji9WTo9Pw502m8IeSaCykvKz7Oe1+FbEhrxdj7TzziEfuVJRm5NPqsuTbG2iMXWiHolwiiiDeRvxoMT6iavPizFpsmtz8j25Sb2lWss5dmeCoolMUmznzQWeIH5SGSHyBURyvXUFuo+EQJkpx7aFyKD0tEn5oayEcG1VDyjtqFjKhaRj+xgTd4rzXmAVYtpmQ7f3u0OywLnFGlSkEunKZaS6eQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.alibaba.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nw0p4P5b7CRJ97rMjbGLGhJz1VS0tZkO9EQjbsjZuDc=;
 b=O6uXdKXyXLzi0LxcOMA91032Q3FamqGAeHSR6zqeIqkjFwPCNkx2gLz5jWrZK2weWKDnU/IOOqjTCttxQ9s7SusGp7bBqGl/GKS5OA+3RVzKva3E6QrUpcgTktc5qMKXp3G21NAuUiI0excKahYAbCjAwLJvBG9Vl8dKgrwJZBc=
Received: from SJ0PR03CA0065.namprd03.prod.outlook.com (2603:10b6:a03:331::10)
 by BL4PR12MB9478.namprd12.prod.outlook.com (2603:10b6:208:58e::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 15:17:05 +0000
Received: from CO1PEPF00018869.namprd03.prod.outlook.com
 (2603:10b6:a03:331:cafe::98) by SJ0PR03CA0065.outlook.office365.com
 (2603:10b6:a03:331::10) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 23 Dec 2026 15:17:02 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CO1PEPF00018869.mail.protection.outlook.com (10.167.249.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 15:17:02 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 09:17:01 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 07:17:00 -0800
Received: from amd.com (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 09:16:58 -0600
Date: Wed, 23 Dec 2026 15:16:54 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
CC: <joro@8bytes.org>, <vasant.hegde@amd.com>,
	<suravee.suthikulpanit@amd.com>, <will@kernel.org>, <robin.murphy@arm.com>,
	<iommu@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 1/2] iommu/amd: Fix spurious IRQ disable from high-rate
 log MSIs
Message-ID: <lgodax2b7emdncnasuprqaq26ahinoabu3wdtkzr5vfd2owhxo@3lixuoaegg5q>
References: <20261218145834.1269554-1-guanghuifeng@linux.alibaba.com>
 <20261218145834.1269554-2-guanghuifeng@linux.alibaba.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261218145834.1269554-2-guanghuifeng@linux.alibaba.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PEPF00018869:EE_|BL4PR12MB9478:EE_
X-MS-Office365-Filtering-Correlation-Id: 9775d0be-8de5-439b-b98b-08df6107cbd1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|82310400026|23010399003|22082099003|18002099003|261102130727099003|261022105027099003|261026140227099003|10067099003|261021121427099003|261102123227099003|261021123027099003|261028144727099003|261009223027099003|261026121527099003|261022075727099003|6133799003|5023799004|4143699003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	3c2VqsHZcu4BOvlmOxKWCZwjhmeZrSPbIC6ycncGaWyQ3FFrT5SEm7c7V4ndVWoFjPHVc91dAGfz1Yh9b13df53hgPG0WA5uYgW+cAP7iVj28I46Ow1O/BHyU7smpgrNncO7aCqO88YsXLTPkxlIqDPlmp0YX/G2oJropWI/ZLSwQuncwliclyM0G86uooNC3yVmcWa15sMZj/FNnMWK1ri4YTkjK6RyXwBod0p7cD3bxdZXLKFHKS2OLp1AGSpGyoHqzskxSfuJ79s3doFOikmVjnTmHko+vg0A3uZ0vC9M5pLwbvXgehMUCsLP9hcbFDTH2FTIuZ3ZEq/DAKGgel+dg2zEXl/ZfOuxR55o+7Ahq6AybTnTq7uqtr9ePuNEpqNCkqoJSi+eXoHS/y8DZICCU4zw6DG7pwhhXz6IiFg669LigU/mPulMDfJjlwI7fjFH8CYS6tSW5cmpefE7FEVjdwKg0nF3xUkymu/UDNfB9gb8Aqnz/TkXwnQmx1zEePOyvbyL2DLnSGdO39KrIaeOE/QSG2LR3atexoAM43t6RD2pJYcZgo5u//VX6cemRqWnT/LueJ/ml+8BfUebcYD1aHD6N00iC1qxxU1+b6d+sQ0LR8vU/MGpd7pBdGBN8FQzDenNkeZNqv2aVgBEbV6JlVo93iLTMaINw8BnRtvDsWU7QafwKFJ+0yxcBOi4WjOAZnyNReM1vEsGHr/y+A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(82310400026)(23010399003)(22082099003)(18002099003)(261102130727099003)(261022105027099003)(261026140227099003)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261028144727099003)(261009223027099003)(261026121527099003)(261022075727099003)(6133799003)(5023799004)(4143699003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9NgBIR8p8hPz2buw+7F0DshyXgyviOx7FYtFvmr6P93p/Vgm21jgKvYzSBWppjg9ZW/6zBuDvw1P2sjtc6o8DjuQZt2fI9Zk5pm638zW2/MmBs2ovijPenVVdsDYPEMiyWBAiur3r/6qYz0zJluYqij/4t9vBytDghxuQgxMYTe7q64R8FguwBRgHC1rSKha19FFLnT2ybeNEttT/dK2uL/K5V2ZYsUoLHHzcwF37AAN9UtASh3SB7Og19FY3jrgntFDyYmGsQlGuRe08eH/Tju1rUQWKQVPtQntPE3JzPbFuDU4DKix57Re2WoDfZ8zK6Wl8emv51szX+TRXWbCnLSh9jTDxoFFPJujJMNEsXg4j9w00AUVKvP7lk29uebjyTNWSPuzBRgWdkHGAETqdEdjNstwXL80Q1az/9gBz2ks0nA1L7ftlZZMPsjn0fHY
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 15:17:02.0989
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9775d0be-8de5-439b-b98b-08df6107cbd1
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CO1PEPF00018869.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR12MB9478

On Fri, Dec 18, 2026 at 10:58:33PM +0800, Guanghui Feng wrote:
> The log interrupt status bits (EvtInt, PPRInt, GAInt) gate MSIs on
> 0->1 edges. amd_iommu_handle_irq() clears the status up front and then
> drains the log in an unbounded loop. Under high-rate logging (e.g.
> AVIC GALog entries for non-running vCPUs), entries arriving mid-drain
> raise intermediate MSIs that count as unhandled while the previous
> thread callback is still running; the spurious detector eventually
> disables the IRQ ("nobody cared"), permanently for a dedicated
> IntCapXT IRQ, and the unbounded loop can keep the thread running
> indefinitely under a sustained storm.

Hi,
Thanks for the patch, this looks to be an issue with high rate.
did you hit this on hardware?

> 
> Rework the handler to drain at most one ring capacity of entries
> from a tail snapshot fixed at entry, leaving the INT status bit set
> for the whole batch so no intermediate MSIs are raised; a zero-budget
> head/tail probe accepts a backlog whose notification an earlier W1C
> already cleared. Overflow bits are cleared only by the restart path,
> which runs in the same pass; if the readback still sees OVERFLOW,
> e.g. the restart returned early with the Run bit set, another pass
> drains and retries the restart. If entries remain, skip the W1C and
> re-run the thread via irq_wake_thread() after cond_resched(),
> bypassing the flow handler and the spurious accounting. Once the
> snapshot has been drained, W1C only the INT status bits sampled at
> entry, let the ERBT1312 readback request another pass for re-set
> bits, new notifications or leftover overflow, and finish with a
> zero-budget probe for entries queued after the snapshot.
> 
> Each batch returns IRQ_HANDLED, so threads_handled advances batch by
> batch and the spurious detector no longer trips. The gate opens only
> after the snapshot has been drained, costing at most one edge MSI
> per batch. Per-invocation work is bounded, but no RT latency upper
> bound is guaranteed under a sustained storm.
> 
> Fixes: 72fe00f01f9a ("x86/amd-iommu: Use threaded interupt handler")

The loop came later:
3f398bc7762a ("iommu/AMD: Per-thread IOMMU Interrupt Handling")

> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> ---
>  drivers/iommu/amd/amd_iommu.h |   2 +-
>  drivers/iommu/amd/iommu.c     | 166 +++++++++++++++++++++++++++-------
>  drivers/iommu/amd/ppr.c       |  18 +++-
>  3 files changed, 149 insertions(+), 37 deletions(-)
> 
> diff --git a/drivers/iommu/amd/amd_iommu.h b/drivers/iommu/amd/amd_iommu.h
> index 29355810db7c..0ad38ddc0260 100644
> --- a/drivers/iommu/amd/amd_iommu.h
> +++ b/drivers/iommu/amd/amd_iommu.h
> @@ -81,7 +81,7 @@ int amd_iommu_clear_gcr3(struct iommu_dev_data *dev_data, ioasid_t pasid);
>  int __init amd_iommu_alloc_ppr_log(struct amd_iommu *iommu);
>  void __init amd_iommu_free_ppr_log(struct amd_iommu *iommu);
>  void amd_iommu_enable_ppr_log(struct amd_iommu *iommu);
> -void amd_iommu_poll_ppr_log(struct amd_iommu *iommu);
> +bool amd_iommu_poll_ppr_log(struct amd_iommu *iommu, unsigned int budget);
>  int amd_iommu_complete_ppr(struct device *dev, u32 pasid, int status, int tag);
>  
>  /*
> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index 0f04013f590d..e793b6f5a100 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c
> @@ -1017,21 +1017,34 @@ static void iommu_print_event(struct amd_iommu *iommu, void *__evt)
>  		memset(__evt, 0, 4 * sizeof(u32));
>  }
>  
> -static void iommu_poll_events(struct amd_iommu *iommu)
> +/*
> + * Drain at most @budget entries and report whether entries remain
> + * relative to the tail snapshot taken at entry (head != tail). The
> + * ring holds at most capacity - 1 entries while @budget is the full
> + * capacity, so this normally returns false; late arrivals are caught
> + * only by the caller's zero-budget re-probe. With @budget == 0 this

So "more" is never true, and the "if (more)" path looks like dead code.

> + * is a side-effect-free probe of head != tail.
> + */
> +static bool iommu_poll_events(struct amd_iommu *iommu, unsigned int budget)
>  {
>  	u32 head, tail;
>  
> +	if (!iommu->evt_buf)
> +		return false;
> +
>  	head = readl(iommu->mmio_base + MMIO_EVT_HEAD_OFFSET);
>  	tail = readl(iommu->mmio_base + MMIO_EVT_TAIL_OFFSET);
>  
> -	while (head != tail) {
> +	while (head != tail && budget) {
>  		iommu_print_event(iommu, iommu->evt_buf + head);
>  
>  		/* Update head pointer of hardware ring-buffer */
>  		head = (head + EVTLOG_ENTRY_SIZE) % amd_iommu_evtlog_size;
>  		writel(head, iommu->mmio_base + MMIO_EVT_HEAD_OFFSET);
> +		budget--;
>  	}
>  
> +	return head != tail;
>  }
>  
>  #ifdef CONFIG_IRQ_REMAP
> @@ -1053,14 +1066,25 @@ int amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
>  }
>  EXPORT_SYMBOL(amd_iommu_register_ga_log_notifier);
>  
> -static void iommu_poll_ga_log(struct amd_iommu *iommu)
> +/*
> + * Drain at most @budget entries and report whether entries remain
> + * relative to the tail snapshot taken at entry (head != tail). The
> + * ring holds at most capacity - 1 entries while @budget is the full
> + * capacity, so this normally returns false; late arrivals are caught
> + * only by the caller's zero-budget re-probe. With @budget == 0 this
> + * is a side-effect-free probe of head != tail.
> + */
> +static bool iommu_poll_ga_log(struct amd_iommu *iommu, unsigned int budget)
>  {
>  	u32 head, tail;
>  
> +	if (!iommu->ga_log)
> +		return false;
> +
>  	head = readl(iommu->mmio_base + MMIO_GA_HEAD_OFFSET);
>  	tail = readl(iommu->mmio_base + MMIO_GA_TAIL_OFFSET);
>  
> -	while (head != tail) {
> +	while (head != tail && budget) {
>  		volatile u64 *raw;
>  		u64 log_entry;
>  
> @@ -1089,7 +1113,10 @@ static void iommu_poll_ga_log(struct amd_iommu *iommu)
>  		default:
>  			break;
>  		}
> +		budget--;
>  	}
> +
> +	return head != tail;
>  }
>  
>  static void
> @@ -1107,49 +1134,119 @@ static inline void
>  amd_iommu_set_pci_msi_domain(struct device *dev, struct amd_iommu *iommu) { }
>  #endif /* !CONFIG_IRQ_REMAP */
>  
> -static void amd_iommu_handle_irq(void *data, const char *evt_type,
> +/*
> + * The log interrupt status bit is a 0->1 edge gate: while it stays set
> + * the hardware keeps appending entries but does not raise a new MSI.
> + * Keep it set for the whole batch so that entries written during the
> + * drain do not generate intermediate MSIs. Such MSIs arrive before the
> + * previous thread callback returns and are counted as unhandled while
> + * threads_handled makes no progress; a sustained storm can then trip
> + * the spurious detector ("nobody cared").
> + *
> + * Each invocation drains at most @budget entries and returns, so a
> + * sustained storm cannot keep the thread in an endless loop and the
> + * spurious accounting makes progress. The poll helpers report leftovers
> + * relative to the tail snapshot taken at entry, so the entry check also
> + * accepts a backlog with no status bit set. Once the status is cleared,
> + * a readback plus a zero-budget probe of the ring catches late arrivals.
> + * Leftover work is picked up by re-running the thread via
> + * irq_wake_thread(), which sets IRQTF_RUNTHREAD directly without going
> + * through the flow handler and without polluting the spurious
> + * accounting.
> + */
> +static void amd_iommu_handle_irq(int irq, void *data, const char *evt_type,
>  				 u32 int_mask, u32 overflow_mask,
> -				 void (*int_handler)(struct amd_iommu *),
> +				 unsigned int budget,
> +				 bool (*int_handler)(struct amd_iommu *,
> +						     unsigned int),
>  				 void (*overflow_handler)(struct amd_iommu *))
>  {
>  	struct amd_iommu *iommu = (struct amd_iommu *) data;
>  	u32 status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
>  	u32 mask = int_mask | overflow_mask;
> +	bool more = false;
>  
> -	while (status & mask) {
> -		/* Enable interrupt sources again */
> -		writel(mask, iommu->mmio_base + MMIO_STATUS_OFFSET);
> +	/*
> +	 * 1. If the initial status has INT or OVERFLOW set, continue without
> +	 * probing. Otherwise return unless a zero-budget head/tail probe
> +	 * finds entries without consuming them. An earlier W1C can clear
> +	 * the notification without draining entries beyond the last snapshot.
> +	 */
> +	if (!(status & mask) && (!int_handler || !int_handler(iommu, 0)))
> +		return;
>  
> -		if (int_handler) {
> -			pr_devel("Processing IOMMU (ivhd%d) %s Log\n",
> -				 iommu->index, evt_type);
> -			int_handler(iommu);
> -		}
> +	/*
> +	 * 2. Drain up to budget from the tail snapshot to free ring space.
> +	 * Service sampled OVERFLOW even if INT was clear.
> +	 */
> +	if (int_handler) {
> +		pr_devel("Processing IOMMU (ivhd%d) %s Log\n",
> +			 iommu->index, evt_type);
> +		more = int_handler(iommu, budget);
> +	}
>  
> -		if ((status & overflow_mask) && overflow_handler)
> -			overflow_handler(iommu);
> +	if ((status & overflow_mask) && overflow_handler)
> +		overflow_handler(iommu);
>  
> -		/*
> -		 * Hardware bug: ERBT1312
> -		 * When re-enabling interrupt (by writing 1
> -		 * to clear the bit), the hardware might also try to set
> -		 * the interrupt bit in the event status register.
> -		 * In this scenario, the bit will be set, and disable
> -		 * subsequent interrupts.
> -		 *
> -		 * Workaround: The IOMMU driver should read back the
> -		 * status register and check if the interrupt bits are cleared.
> -		 * If not, driver will need to go through the interrupt handler
> -		 * again and re-clear the bits
> -		 */
> -		status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
> +	/*
> +	 * If the budget leaves snapshot entries, skip the INT W1C.
> +	 * Here and below, irq_wake_thread() sets RUNTHREAD on the same IRQ
> +	 * action. It runs again after the current threaded handler returns;
> +	 * repeated requests can coalesce.
> +	 */
> +	if (more) {
> +		cond_resched();
> +		irq_wake_thread(irq, iommu);
> +		return;
> +	}
> +
> +	/*
> +	 * 3. W1C only INT bits from the initial status. OVERFLOW bits are
> +	 * cleared by the restart path invoked above; an OVERFLOW the
> +	 * restart did not clear stays asserted for the readback below.
> +	 */
> +	writel(status & int_mask, iommu->mmio_base + MMIO_STATUS_OFFSET);

Overflow is no longer cleared here. If the restart returns early because
Run is set, overflow stays set and the thread keeps waking itself.

IMO, A smaller change is enough to fix "nobody cared": keep the current
W1C-first order, drop the while loop, and if the readback still shows bits
set, call irq_wake_thread() and return. Could you try this?

-Ankit

> +
> +	/*
> +	 * Hardware bug: ERBT1312
> +	 * When re-enabling interrupt (by writing 1
> +	 * to clear the bit), the hardware might also try to set
> +	 * the interrupt bit in the event status register.
> +	 * In this scenario, the bit will be set, and disable
> +	 * subsequent interrupts.
> +	 *
> +	 * Workaround: The IOMMU driver should read back the
> +	 * status register and check if the interrupt bits are cleared.
> +	 * If not, the handler has to run again to re-clear the bits.
> +	 */
> +	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
> +
> +	/*
> +	 * 3a. INT set: Request another pass to clear it again. It may be a
> +	 *     new notification or a hardware set racing with W1C.
> +	 * 3b. OVERFLOW set: The restart has not cleared it yet, e.g. it
> +	 *     returned early because the Run bit was still set, or it was
> +	 *     set after the initial read. Request another pass, which
> +	 *     drains again and retries the restart.
> +	 * 3c. Neither set: If int_handler is present, probe with a zero
> +	 *     budget without consuming entries. This catches entries queued
> +	 *     after the tail snapshot but before W1C whose notification was
> +	 *     cleared. Request another pass only if the probe finds entries.
> +	 *
> +	 * Skip the ring probe if either status bit is set. The readback
> +	 * and any ring probe are not an atomic snapshot.
> +	 */
> +	if ((status & mask) || (int_handler && int_handler(iommu, 0))) {
> +		cond_resched();
> +		irq_wake_thread(irq, iommu);
>  	}
>  }
>  
>  irqreturn_t amd_iommu_int_thread_evtlog(int irq, void *data)
>  {
> -	amd_iommu_handle_irq(data, "Evt", MMIO_STATUS_EVT_INT_MASK,
> +	amd_iommu_handle_irq(irq, data, "Evt", MMIO_STATUS_EVT_INT_MASK,
>  			     MMIO_STATUS_EVT_OVERFLOW_MASK,
> +			     amd_iommu_evtlog_size / EVTLOG_ENTRY_SIZE,
>  			     iommu_poll_events, amd_iommu_restart_event_logging);
>  
>  	return IRQ_HANDLED;
> @@ -1157,8 +1254,9 @@ irqreturn_t amd_iommu_int_thread_evtlog(int irq, void *data)
>  
>  irqreturn_t amd_iommu_int_thread_pprlog(int irq, void *data)
>  {
> -	amd_iommu_handle_irq(data, "PPR", MMIO_STATUS_PPR_INT_MASK,
> +	amd_iommu_handle_irq(irq, data, "PPR", MMIO_STATUS_PPR_INT_MASK,
>  			     MMIO_STATUS_PPR_OVERFLOW_MASK,
> +			     amd_iommu_pprlog_size / PPRLOG_ENTRY_SIZE,
>  			     amd_iommu_poll_ppr_log, amd_iommu_restart_ppr_log);
>  
>  	return IRQ_HANDLED;
> @@ -1167,8 +1265,8 @@ irqreturn_t amd_iommu_int_thread_pprlog(int irq, void *data)
>  irqreturn_t amd_iommu_int_thread_galog(int irq, void *data)
>  {
>  #ifdef CONFIG_IRQ_REMAP
> -	amd_iommu_handle_irq(data, "GA", MMIO_STATUS_GALOG_INT_MASK,
> -			     MMIO_STATUS_GALOG_OVERFLOW_MASK,
> +	amd_iommu_handle_irq(irq, data, "GA", MMIO_STATUS_GALOG_INT_MASK,
> +			     MMIO_STATUS_GALOG_OVERFLOW_MASK, GA_LOG_ENTRIES,
>  			     iommu_poll_ga_log, amd_iommu_restart_ga_log);
>  #endif
>  
> diff --git a/drivers/iommu/amd/ppr.c b/drivers/iommu/amd/ppr.c
> index 2039a9dd71ac..968988094aa4 100644
> --- a/drivers/iommu/amd/ppr.c
> +++ b/drivers/iommu/amd/ppr.c
> @@ -161,14 +161,25 @@ static void iommu_call_iopf_notifier(struct amd_iommu *iommu, u64 *raw)
>  	pci_dev_put(pdev);
>  }
>  
> -void amd_iommu_poll_ppr_log(struct amd_iommu *iommu)
> +/*
> + * Drain at most @budget entries and report whether entries remain
> + * relative to the tail snapshot taken at entry (head != tail). The
> + * ring holds at most capacity - 1 entries while @budget is the full
> + * capacity, so this normally returns false; late arrivals are caught
> + * only by the caller's zero-budget re-probe. With @budget == 0 this
> + * is a side-effect-free probe of head != tail.
> + */
> +bool amd_iommu_poll_ppr_log(struct amd_iommu *iommu, unsigned int budget)
>  {
>  	u32 head, tail;
>  
> +	if (!iommu->ppr_log)
> +		return false;
> +
>  	head = readl(iommu->mmio_base + MMIO_PPR_HEAD_OFFSET);
>  	tail = readl(iommu->mmio_base + MMIO_PPR_TAIL_OFFSET);
>  
> -	while (head != tail) {
> +	while (head != tail && budget) {
>  		volatile u64 *raw;
>  		u64 entry[2];
>  		int i;
> @@ -205,7 +216,10 @@ void amd_iommu_poll_ppr_log(struct amd_iommu *iommu)
>  
>  		/* Handle PPR entry */
>  		iommu_call_iopf_notifier(iommu, entry);
> +		budget--;
>  	}
> +
> +	return head != tail;
>  }
>  
>  /**************************************************************
> -- 
> 2.43.7
> 
