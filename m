Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042948;
	b=c4cuWXUNGKQfFGf2MnKAi0sZuVNaAxzR+GSGynQuOmzHl5JxqcElWxFNk6A1Eq++Fmqm
	 1I9eV5wi0UELyypfigS8APjRf7GceIbFM5Zse/TAoQt1mMqgFvJWenZDVMABIwebMj0KE
	 5KkcJp3a70aUY0GrcFbjGIub1Q1mAt6j1UY/j1ZwQkyy+jviRwZ4mwbWoLbHiTtyx7dlf
	 0/ADcFr2NPpONugtNweQs8Cdo4Ij4Dr5PK0A3ygQRURhcB+klPsb5HDPs4KBLON1dBCa7
	 +Ul1rZSBwXaL1aUl5nWc10KzpnUrEOJlEDJDo/IaSc6YbQO8Ki0QXYCQEc7seIKW/QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042948;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-EOPAttributedMessage:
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
	bh=cwpJe/a42NZ3ebV7A4Ke2cOPebOAdGMnRllxlWzeRj4=;
	b=mdaE/yMGoy+NSYMdFLWasZ3RxjUNk6jtgQgzNOi91my8n3ZdK4XuNo4e73qgZ6Dwrxll
	 vz5Jij5jrahPNpM/S10zsBfJktYdTTQKPNtD3maBVmpzgy2TLFmnVHbB8l/Esh1+AcA/9
	 seoxgh6dh2D3BaNCybkFZYQXTO+J7TW4yhdUa2XXa/l2OSAw1sAKijcM/LKsXPByIfzQk
	 T8ZDCTlS+xBI/Ec9XHNpdD7alyWHEue/t3+Ul0d5ILMsfRVPWnFQFaWiYQc5qbPvpxNJ/
	 8gMOeLCBeX0ye2C5PKfjKd+xk8hPp+ZAmuTUksLTT+U40p0ntb9YU1brmj/FARRdmKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kjzk9GXz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.27
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012027.outbound.protection.outlook.com [40.107.209.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 626DC606A31F
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 16:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 626DC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=kjzk9GXz
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FgkS+7AILcbXiBYoiKtf6DdcKtfENfeZ46fmWZTrOOStZKh1WvPZcki3UeT0uDwzmL8TSvuJnKNK+xICMMUFFcMp4baynGNyuMxwkLGzdNa9+P1ebev5fQ2pbjPzb6suqkXr0qYfaLLFOCAHVIh+GP9E1gd7WW4hFB+CjgHuwZYDiFFDZh/bUo4rFDp5ZTtxsrXyrkaQvbBXNiiQIIjn8wXDjazJORxsPAb5icLq3b2n8GCTnp3pkf0wAqwOB5aHRTv6fYiSgfvRsEu4zs9Yw5Ehi5cXA9GOU5xNbiAADLPAIiEF5KSAcrsvs2eyYwT+IhUeoe/Tget89eRHggmlgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cwpJe/a42NZ3ebV7A4Ke2cOPebOAdGMnRllxlWzeRj4=;
 b=HMxi0qQgoYoReF3gUF4y7CqXJnG2Mw3/yb75pYmzRCow3aSBhECY7Kxuzp3spzHteWv/b7SMTS9qFcEf2FDogPw4h2TTdmeiGTMBt+gE2C3cyG29ZnWgp+/s+52PCNhdOdZ8BuF2XQA6MFK9RlnNP7j+oUv9BBpaEywrKKgfdZH7zupL1/vBvsnSy1rlJhYhR8HpuvdIuFDJ6LcVHnUNSgrW5sQX6FfPvQZypUAZ1pgav1hZh4JP0y6aYjWB/2JmLejuD3UL+hEu6lg8WqDQfvFJFHvc0g/ZbuEPLQBBVXmW3kHyOgM01pwi0Qt+WPvYZxxIYoqfWlidTKjVgi/SoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.alibaba.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cwpJe/a42NZ3ebV7A4Ke2cOPebOAdGMnRllxlWzeRj4=;
 b=kjzk9GXzdqd149jPHGw/CbCFAVFgI7Bp9N49VHLlLUy55t+URhOpf/aBahZ6QkCMTR6d7yzli3HKpB547x78Bbzd6l8QBhSA0bJEsLJOm9v6L3AONwMm9dMShdZCZ1PzCNx+GMo+ZDLtT7y6gxHf8S0zNbgb3MjhAxsJ1aCgPoM=
Received: from MW4PR03CA0242.namprd03.prod.outlook.com (2603:10b6:303:b4::7)
 by PH0PR12MB999090.namprd12.prod.outlook.com (2603:10b6:510:38c::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 16:22:23 +0000
Received: from EA8PEPF00000008.namprd05.prod.outlook.com
 (2603:10b6:303:b4:cafe::aa) by MW4PR03CA0242.outlook.office365.com
 (2603:10b6:303:b4::7) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.13 via Frontend Transport; Wed,
 23 Dec 2026 16:22:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 EA8PEPF00000008.mail.protection.outlook.com (10.167.249.231) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Wed, 23 Dec 2026 16:22:23 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 10:22:22 -0600
Received: from amd.com (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 10:22:19 -0600
Date: Wed, 23 Dec 2026 16:22:17 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
CC: <joro@8bytes.org>, <vasant.hegde@amd.com>,
	<suravee.suthikulpanit@amd.com>, <will@kernel.org>, <robin.murphy@arm.com>,
	<iommu@lists.linux.dev>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 2/2] iommu/amd: Clear stale GA log status when enabling
 the GA log
Message-ID: <mhrnh7cyat4cdc2rkouvrrcowjug2fwgu52jqt5rahzlpe24kd@cgiv6yo2tlqb>
References: <20261218145834.1269554-1-guanghuifeng@linux.alibaba.com>
 <20261218145834.1269554-3-guanghuifeng@linux.alibaba.com>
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
In-Reply-To: <20261218145834.1269554-3-guanghuifeng@linux.alibaba.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000008:EE_|PH0PR12MB999090:EE_
X-MS-Office365-Filtering-Correlation-Id: e3830395-0cb0-4b1e-bac0-08df6110ecfb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|4143699003|56012099006|11063799006|6133799003|18002099003|22082099003|261021121427099003|261028144727099003|261026121527099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261009223027099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	3DK+TYTE/hzohGdMS5E2aulZiqxa3lewtvJaZAmFCjdH4Il8XUJ0EqFBUABIsBeN7XJG9GOsFDsdm6gCm6EBmDC5duhBf7fzLl55ci801CH753KzQ6mfr0v+l4lq85U1MqThX8EU8cazqF52vEKKGzzJNWKRfrvVNEytiSYKj7g7HwlpV4ZeQX91UjGZkKc3ctH9X/amXFv2eqcay8GGD3m/11+fSqwhrk5dUd2w2GgCF0huP4+4TA1ePhfB6R560RPKrCu9gKYCtg5M/W96p5uFoWbAch+j+d3NU4NnD6M08pCRjWXlRw9ecnEV7otbbUjGNLpP9Hd2fBjmT6neSGlldJ3e2x2k9fbUtioqdBvx1FU5GOA3+toyOSxGjwThN/G0y2dVGb1znqqUznQ6Td50KrlYD0OtorwyxRfQ/Lqdu7dc4NP72HLx1Wt2fTxxB1nEkkrn2NwYY+pak684S06koaMmxZohptKWKPm7XDP/K+Qq9WAQcB+tHgwAnfaEedT+NHsZPRXi5qf9R2p2GH6ai38QlL1OqdqQD3WInHyCDQ/H/6Pz7Q+dBM0bk2JZEmE4ibtbuhuUBO9CFS/vy6ljK2QFhK4LHDubPEY6RTqK9VEi0RgnzkqX9RK9fDTM1n5egLuJcmaC/24TNPJ2OIhEp5KtbBktpHA8f+EvcIr7/mEkwWzpgW6ziVzG7h/ePc2lL1cH3nDxpL0nC2QSLw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(4143699003)(56012099006)(11063799006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261028144727099003)(261026121527099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261009223027099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TF+PWxbqbClXjpno8+CjMrSJUrgokR2ePpwvHKufT8KxkW0s/dZEq98pmjkik89OnFsRU5PFqnKXSBpT/SM8hGUoSUqAGhX2J9LwWRqh3FhD5uKtbQDD6PZT+E5DU6SL7CRIFusgWRrLePM3XH1yfyzJUQG7m9ea2vHaBCFhLEgxtd0q7wnpEQ3VwFy23/0GRaxqttQ94HDEDiBUzBJfnHy9Om8oUL+m8h6svQEhcdcyvw2BhpJtJ3uP45+vbjmCAcmmUctS3rhjZhRKKUhjKguVByvrDwLhnZSRGVU9tEy3PfXlO7iO7eGrWltawsv2qZwWtdmWCXbOcktk/hCO75SfvrxvbuFtAILozD/uGVMcE9hMV6Grz3vNdg9P4qYgScuDZiZol+e/MeEc/Ibs0j/ynenfN9diCCnGD21KvST5WKBMahuYCWJ2twvY8NIg
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:22:23.1839
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e3830395-0cb0-4b1e-bac0-08df6110ecfb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000008.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB999090

On Fri, Dec 18, 2026 at 10:58:34PM +0800, Guanghui Feng wrote:
> GAInt and GALOverflow (MMIO status bits 10 and 9) are only cleared by
> a system reset or an explicit W1C, not by toggling GALogEn, and
> neither iommu_ga_log_enable() nor the kdump disable path in
> enable_iommus_vapic() clears them. A stale GAInt suppresses the 0->1
> edge for the first entry of the new GA log. A sticky GALOverflow
> stops log writes, and its own 0->1 transition does not raise an MSI;
> with no interrupt in flight at enable time, the overflow restart
> path can never run, leaving the GA log permanently silent. With
> AVIC, interrupts targeting non-running vCPUs are then not delivered.

The interrupt is still posted to the vAPIC backing page; only the GA
log wakeup notification is lost. Please reword.

> 
> W1C both bits in iommu_ga_log_enable() after programming the ring
> and resetting the head/tail pointers, before GAInt/GALog are
> enabled, and in the kdump disable path once GALogRun has been
> observed clear. The log is disabled or not running at both points,
> so this matches the clear-before-enable step of the overflow restart
> flow. Runtime overflow recovery still goes through the restart path.
> 
> This restores the first notification edge and log writing after
> takeover or kdump. Wake notifications lost while the log was silent
> are not replayed. The spec does not say whether GALogEn itself
> clears GALOverflow; the explicit W1C is correct either way.
> 
> Fixes: 8bda0cfbdc1a ("iommu/amd: Detect and initialize guest vAPIC log")
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> ---
>  drivers/iommu/amd/init.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)
> 
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index 69f38ca8ff87..5f4991a49253 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -987,6 +987,18 @@ static bool iommu_ga_log_enable(struct amd_iommu *iommu)
>  	writel(0x00, iommu->mmio_base + MMIO_GA_HEAD_OFFSET);
>  	writel(0x00, iommu->mmio_base + MMIO_GA_TAIL_OFFSET);
>  
> +	/*
> +	 * Toggling GALogEn clears neither GAInt nor GALOverflow. A stale
> +	 * GAInt suppresses the 0->1 edge for the first log entry; a stale
> +	 * GALOverflow stops log writes and its own 0->1 transition does
> +	 * not raise an MSI. No interrupt is in flight at enable time, so
> +	 * the restart path would never run and the log would stay silent.
> +	 * The log is disabled here, so W1C both bits, matching the
> +	 * clear-before-enable step of the restart flow. Runtime overflow
> +	 * recovery still goes through the restart path.

This is too much verbose, something like below would be enough,

	/*
	 * GAInt and GALOverflow may be left set by the previous kernel,
	 * and toggling GALogEn may not clear them. Clear both so the
	 * first entry raises an interrupt and logging is not blocked.
	 */

-Ankit

> +	 */
> +	writel(MMIO_STATUS_GALOG_INT_MASK | MMIO_STATUS_GALOG_OVERFLOW_MASK,
> +	       iommu->mmio_base + MMIO_STATUS_OFFSET);
>  
>  	iommu_feature_enable(iommu, CONTROL_GAINT_EN);
>  	iommu_feature_enable(iommu, CONTROL_GALOG_EN);
> @@ -3120,6 +3132,18 @@ static void enable_iommus_vapic(void)
>  
>  		if (WARN_ON(i >= MMIO_STATUS_TIMEOUT))
>  			return;
> +
> +		/*
> +		 * Clear stale GAInt and GALOverflow left by the previous
> +		 * kernel: GALogEn transitions clear neither. A stale GAInt
> +		 * masks the first 0->1 edge; a sticky GALOverflow stops log
> +		 * writes without an MSI, and with the log halted no restart
> +		 * can ever run. This W1C matches the clear-before-enable
> +		 * step of the restart flow.
> +		 */
> +		writel(MMIO_STATUS_GALOG_INT_MASK |
> +		       MMIO_STATUS_GALOG_OVERFLOW_MASK,
> +		       iommu->mmio_base + MMIO_STATUS_OFFSET);
>  	}
>  
>  	if (!AMD_IOMMU_GUEST_IR_VAPIC(amd_iommu_guest_ir))
> -- 
> 2.43.7
> 
