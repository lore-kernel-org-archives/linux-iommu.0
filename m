Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797915618;
	b=u3Yp1J8NS2rTPkQ9ThWoKIVDh2HiRRjfwOayGRY8BufSgLGZq1BtVYcCFv2WF1Lxh/hG
	 0AvpunWgf3GAFMllsK9JxcLI3KjSs2BViBP1QcG1Yox3826uKVa2DOnyQ5LJLRiApZ7FY
	 BnEtoxM/HUFOu2M+FE88tCs/oLKavIBPivdfAMWG+pTdD4eoPsylM75JHTvwd9nbTxh+W
	 sohuZdNVKQlQWcWacx4lXwjCP/BWafr6A1UvEABt17G6moWV2bsposaVSBUGA5jOVqq/y
	 vSvL8uHgUhvs5OKWcUUH61dMYyzsK+7wR9Bow7NxC3CHQR186hgTUi3UhZDcdcZJIMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915618;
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
	bh=A2aMdeC4x1W7pqkfEQtJdl+f0LkhQWmihDRl5apg3Pw=;
	b=siYEZ0CJBIDGAV8cVQyA10ydHxEC7y/jM5218KB9lbY1JnOFH9gphhyHoj04brF/fIiJ
	 QYE4nK4gMQtT4d4n9KRkcU+YYYUbTHAFafcUy+kGnfIg/yL5v9P2VAKBHDJ8oqfzjbssd
	 /frjVOt5S9ZPpxe7T0u4e7uNQ/jN7+FoGfhflwcQkxKNm7XVG9EGpS3Vsj6sZshi4+nwx
	 q+Z2XDNr4J5tTBHcpJLilNbNozk3cvmbI4Kw+SXTaLekDK1lTVmKw2KwAu+auw2NyPa8O
	 8RWFREdwXPUNjoWRTGJhdc1fAfdMSdFHg6BQBbd3zH7q3TJWIApvmbbafWbW6mh4qqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OlXU4U1R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.51
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010051.outbound.protection.outlook.com [52.101.85.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4FFC606A333
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 05:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4FFC606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=OlXU4U1R
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=genFj1NbyHNURVq1ESFinFs17oedRQT21b8ZfLJsmLGBPCyC+9Jv4p2uiUVSFgK44N3joijqJjdYwacCSGV4t48F68YpqbTdfWlrc0QXeoBurMArV50wJPSmVE8ZpVNrb3+UhNuccp7bdUUQbJR+uRhomSS7KbS5R3hRVhHHNIQTSglsD1TGzsQpH8cxLwm9lJwlVM5acLOPjNTqA8DYviDfu6K2dxoD+THOuj58RLNV+wGMn1whEM1E4tZucuAFs6PcqGJFd7zhwppIKKkc+CiALrWa4iWTQLkV2asBGzN3MZOr87WzWyZjHSM0w5dGLQS24QAjMCIDKOg+AWa00g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A2aMdeC4x1W7pqkfEQtJdl+f0LkhQWmihDRl5apg3Pw=;
 b=vU9D7p/nFzO9n0P22uRX+GvdPZhqH7L2kBWkCtaQku8VAkNcbo6gC9UDEqKaAjRp2GXyXfJa/lq0zmYkdWol/HjuJhznxe8L8VYtAVEgFRSdPuwTcWgEsHDZEwV2c68Pop7jYza8c6p/qgNAldJH9/2aFj8slT/HftDfZxFUSCnvAqJbUDcS7OqE7NvV6PFnnR9pEZo6lJBSqMATpjnZ9A5OxlNaaruxBKNsmwlGrWR4YIJCd13OBAPMm7pzZNbit5bIfRw1dWHpnEfT1xdxkrEhc5nLCVHlInG7FVWZb/zud6HPF5koUqgEgid0pxwsaGGZjMAHhI8kc60BkyV2CQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.alibaba.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A2aMdeC4x1W7pqkfEQtJdl+f0LkhQWmihDRl5apg3Pw=;
 b=OlXU4U1RskIWI7BEW6Ta0VE/WIURoobRvfRY9zOzTsaM2q0cKjJZALJQl+IRtaG8alSXkX9Y+9V586UVVfOs2C8/lrmbfBBGQ6c1YxJRbGadqZuw8xZLaaMvplkvsJVXI2S+FX0hheF1I1nMnGucL/NRr1Q+K3il24hHm5xU11Q=
Received: from SJ0PR03CA0174.namprd03.prod.outlook.com (2603:10b6:a03:338::29)
 by SJ2PR12MB8183.namprd12.prod.outlook.com (2603:10b6:a03:4f4::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 05:00:12 +0000
Received: from SJ1PEPF000037AB.namprd03.prod.outlook.com
 (2603:10b6:a03:338:cafe::49) by SJ0PR03CA0174.outlook.office365.com
 (2603:10b6:a03:338::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Tue,
 22 Dec 2026 05:00:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb09.amd.com; pr=C
Received: from satlexmb09.amd.com (165.204.84.17) by
 SJ1PEPF000037AB.mail.protection.outlook.com (10.167.244.185) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Tue, 22 Dec 2026 05:00:12 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 23:00:09 -0600
Received: from amd.com (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 23:00:07 -0600
Date: Tue, 22 Dec 2026 05:00:04 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
CC: <vasant.hegde@amd.com>, <iommu@lists.linux.dev>, <joro@8bytes.org>,
	<linux-kernel@vger.kernel.org>, <robin.murphy@arm.com>,
	<suravee.suthikulpanit@amd.com>, <will@kernel.org>
Subject: Re: [PATCH v2] iommu/amd: Wait for the log to halt before restarting
 it
Message-ID: <qlha626soutja3sivvtpvdtxxypysdkuydfyitwnmozjrven4r@r3jltgtx56lq>
References: <b9244e37-3f0b-4dad-ad65-63fb4911d6e6@amd.com>
 <20261218154728.1309975-1-guanghuifeng@linux.alibaba.com>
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
In-Reply-To: <20261218154728.1309975-1-guanghuifeng@linux.alibaba.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037AB:EE_|SJ2PR12MB8183:EE_
X-MS-Office365-Filtering-Correlation-Id: 8759a39d-966d-4700-6676-08df5fe875bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|1800799024|23010399003|376014|56012099006|11063799006|4143699003|5023799004|6133799003|18002099003|22082099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	yg4aNRgNeKSIZUQZarWo8iXX/MwLnFtUNqffe1Q2KU4GzZ+RQ8hunYjV+DDQIGc/LxG6cZ/mdRk+dR5SgGOY6tovqYrVF9q/dlwjD4tP5lyQrFWAkyy6L+wFGvSPa7ujYveTQvIMLbpb9SWlYL8dkCc7KNDKvsEH0+3wqaa1jMBPJY4Fam4/ZG0ijsLrkhFH7SxTh46I53rPlyjMFuNZRKKw8SWLC//KLZYDQdSH7VK+ohRXbtT71Vm4utmi4XD2OlAL9LIargmbH/c27pW0nT5rYa2N7M+TohornXuHGOZtHe5zcNWUMLRMnmF2IzQxELjORbDfMAsqkONBocD3T8euBZqInXmRFFAybAVe1lnORUDbdWDGCG0OYYCpkEr0l2CypbKNDAfv+pnCPYxLqqa6BCVpxnjgd2J1ki8wb3IlPi9Bc3JX44QyHOFAvwqYNH3ZE9VzfLOhbgIEnmP4qWqzAsie7DdU2+IdNdDEQ2ikIMnDHdDSjnkcHefLQhF0Px66r0ZtwiT/0lBNeOVBLcBniXUxz2qDs63Frv1n4aRwpB6zSv5CgVXWbiLYFfiVbypTp3F7AqeSwH7lTYiazJ/7LV4VxFNRY39A0vAlVEw7QrRIdQ9yKMfBCE/OAxOryeLJ3OcuTmd/6LbtPTziTeksiIHKqzOT1DZJid/GZrdUqciC8r6ZOD5/MjjmyygtbkLco/+wSE4JdtHY8aP+CA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb09.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(1800799024)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(5023799004)(6133799003)(18002099003)(22082099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HKahqQSkj8b3Rly7f7M7lUA3g1JQ7ciT/bMMWkwwjxNkYxZCpgV1hUAwahvs2T3uJtv2qD7ApCzuWKjUl2Ak2NlGcVKIdS307hMc6HtlvX/ZBeIJQPVvuw+PVAT0WdajCCQ/fzOEgazUXDFN0qnAmMN1LusUsrOmjXk0ftfJIX9lbK+Z8a0SqhFiDtWXEup/BB95a+H4LftoAVLjD0CPWfyH35JJ+ElzVR9ys+CL8YRseV9UFdMVBd8sK5BCcbT9dlNfWXrJXwMZ/4l9GJ7rRT3wqHRwPk2CgAOwKFHGD41+dUJTnP0OKlcaMLpGRsvsQpEF15oWjKxVUygB3S9xN6dcQ54+kUZGOxkiDxgC0qIvLf3um8mruTqGGadbrNMp6tZW6LcgFJMzoEEfL+TUnWr5FWW8VsRmEHMnq6STElsgWkbQ9xn+gxTh5iEeLabQ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 05:00:12.1590
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8759a39d-966d-4700-6676-08df5fe875bd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb09.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037AB.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8183

On Fri, Dec 18, 2026 at 11:47:28PM +0800, Guanghui Feng wrote:
> amd_iommu_restart_log() samples the status register once and returns
> early if the Run bit is still set, while the spec's log restart
> procedures prescribe "Wait until ...Run=0b ... as circumstances
> allow" before the log registers are modified.  The Run-bit
> descriptions (MMIO Offset 2020h) explicitly allow Run=1 while
> overflow is set ("even when EventLogRun = 1b", likewise for PPRLogRun
> and GALogRun).  If the single read sees Run=1 while the hardware is
> still completing in-flight entries, the early return skips the whole
> restart sequence: amd_iommu_handle_irq() has already cleared the
> overflow bit, and GALOverflow raises no interrupt of its own, so
> nothing re-enters the handler.  The early return can thus skip the
> restart in that window, silently; for the GA log this loses wakeup
> notifications for non-running vCPUs on that IOMMU.
> 
> Replace the single read with readl_poll_timeout_atomic() busy-waiting
> for the Run bit to clear (10us poll interval, dedicated 100ms timeout
> MMIO_LOG_RESTART_TIMEOUT), matching the Run-bit polling idiom used
> when enabling the GA log and when disabling it for kdump, and safe
> in atomic contexts.  In the common case Run is already clear and the
> first read returns immediately, so the fast path is unchanged.  On
> timeout, warn once and log a rate-limited error, then return without
> touching the log registers.  The helper is shared by the Event, GA
> and PPR overflow handlers, so this covers all three logs.

This patch does not cover PPR, please check

fcb19734fd3c ("iommu/amd: Discard partial page requests when the PPR
log overflows")

> 
> Fixes: 386ae59bd7db ("iommu/amd: Generalize log overflow handling")

Fixes should be

Fixes: af47b0a24058 ("iommu/amd: Handle GALog overflows")

> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>
> ---
> v2:
> - Use a dedicated 100ms timeout (MMIO_LOG_RESTART_TIMEOUT) instead of
>   reusing MMIO_STATUS_TIMEOUT (2s), which the existing GA enable and
>   kdump loops use as an iteration count (Vasant).
> - Drop the spec section numbers from the code comment (Vasant).
> - Clarify the commit message: the Run-bit descriptions allow Run=1
>   while overflow is set, the restart procedures prescribe a wait
>   rather than a single sample, and the early return can skip the
>   restart silently in the in-flight window (Vasant).
> 
>  drivers/iommu/amd/init.c | 21 +++++++++++++++++++--
>  1 file changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index 58f63298493b..57a751d0ab4e 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -782,6 +782,9 @@ static int __init alloc_command_buffer(struct amd_iommu *iommu)
>  	return iommu->cmd_buf ? 0 : -ENOMEM;
>  }
>  
> +/* Timeout for waiting for the log to halt before restarting it (100ms). */
> +#define MMIO_LOG_RESTART_TIMEOUT (100 * USEC_PER_MSEC)
> +
>  /*
>   * Interrupt handler has processed all pending events and adjusted head
>   * and tail pointer. Reset overflow mask and restart logging again.
> @@ -791,10 +794,24 @@ void amd_iommu_restart_log(struct amd_iommu *iommu, const char *evt_type,
>  			   u32 status_run_mask, u32 status_overflow_mask)
>  {
>  	u32 status;
> +	int ret;
>  
> -	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
> -	if (status & status_run_mask)
> +	/*
> +	 * The IOMMU spec's log restart procedures require the Run bit to
> +	 * be clear before the log registers can be modified safely;
> +	 * changing the log base or length while Run is set leaves the
> +	 * IOMMU behaviour undefined.  A single read may still see Run set
> +	 * while the hardware completes in-flight entries, so wait for it
> +	 * to clear instead of sampling once.
> +	 */
> +	ret = readl_poll_timeout_atomic(iommu->mmio_base + MMIO_STATUS_OFFSET, status,
> +					!(status & status_run_mask), 10, MMIO_LOG_RESTART_TIMEOUT);

The callers run in threaded IRQ context, so this path can sleep.
Please use the non-atomic.

> +	if (ret) {
> +		WARN_ON_ONCE(1);
> +		pr_err_ratelimited("IOMMU (ivhd%d) %s log failed to halt\n",
> +				   iommu->index, evt_type);
>  		return;

Here why WARN_ON + pr_err? IMO pr_err is enough for hardware errors.

and

The overflow bit is already cleared at this point, so on timeout the
log still stays halted, same as today. So the patch does not change
the outcome.

-Ankit

> +	}
>  
>  	pr_info_ratelimited("IOMMU %s log restarting\n", evt_type);
>  
> 
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> -- 
> 2.43.7
> 
