Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798090458;
	b=a98LhpSsV5ETXEY3bCMP/vvj/UTxywmtXDxR/O8WBHGCL7hNpNlocw4WIiFBOdqzkYW4
	 hf6JQjqBZwaVkAPyn53jRHR1rT0U8VspgMiwyhtFQQ+HV1Poj2m/B1eeNE8waxITTQrcC
	 VZWiUuyAF9Z9k7lKj8lsQfjitxcRe0eG6l/h+l3Luns1o0h4TxRCA/0cVmdOpHaMChoM4
	 f2N4IQJ0ZL6FPDintaNsDXLV2UiQpI0I/Nx6NFFark3dTZeJb0p7jS8Ojd9VPJWcWMujw
	 fdrlqMK5WduMrBJoYwQI0nsJfhHiSWM/OZisdYZBBoJOVGjNJE3INOAN1A/iJFitjJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798090458;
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
	bh=SD1oWOpmD8eVag/AZvbreY/oqQkW2bRNvITW7b7Ej70=;
	b=Cc28ljChsUUKjmH3H8VwdE15iiM8LylA3Xe2dfhUvKYfWg8GfS8x4w1ihGML83j/bESQ
	 8ayFxn1wi4+9OH6jVF6naLR9Nn7h1WsHbh+aSRVefYuK5M/nOOfjjWsNJ0d5SSh4OR4lb
	 JTZ3QFw9c0eb5R+7VgXreVxI/SdQXzrF1LkfsQdrow95c1tCd8MR4wQcOsBRoDo53meVH
	 qjHpQ51JN81COq5u/8tPumyEDoDn2CDCpy8WgLXEx9A/t+K28exC8OQhqisQ/KWg04R+N
	 NLiq29l9LCdHjWXCkIaCqA8P1RPh5VuMymd1OHS3p1omFYdjlmZ6k7ioopG7T6g29+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xLnUyMgr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.35
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011035.outbound.protection.outlook.com [40.107.208.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B309606A334
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 05:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B309606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xLnUyMgr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EWurnt7BxQqNUV7PEbEw3Ys5tWcUEd2JjLKZvjZaX1zV4+1lZUF+0vvebxbRQ7O5mqKoRO95LGAPYTn3uiV9L04EprfOFOXXnE01MW1beNEIRW8nWSWTa4mKafLM3VaNv7qNp7pURmmy0K2uSx3hho/2GUId9wgV7JFKTDI3QgQ61sqRLrQ0sjpiCycunnorKNZ0pl2GP4R5TWV8732m1LXGQFyUf1y0aZk/12N7GdCvkp/1V/ZWe3UlZP/9UqMYG7IrytTpCrhLTipcIcvZvJ0gtvGUz2qhzUyVU5a6lNDvkxEdlp4CBwnejxPHsliGabCJyI1jPfcrVYSo4/SNEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SD1oWOpmD8eVag/AZvbreY/oqQkW2bRNvITW7b7Ej70=;
 b=FqHd9c8Hdg6ajWz8oKp1OEU4MhOBLqyokrU+drwzPIMKIiJlGReB2njLPvzanb4Bm6sz5ac/UbTLu/Px219mMjvwea5vwlJDrfk2ieszxs4EoVu9UHelv7BhtetiP3SNG5QPZOGhfcho/l4+Yc+X3N2rQICX0H6tSfO99hLuqm8HRJ4tDtDUCW7lOUvU4pQ56LfCCbuKHbXxYIf4wa8WB6cI/NDEJrpyV4lbnU2AYi5EPF5ZogtwZVJnM0znl3AY9tOj51YeSaAm1VrbbXry4kh4S86ABlp11ixZGXYZIGh1xjOhrj8S3xvvtkjMCpsSi3Gu1lO7qPDBNSV4IiF+ZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.alibaba.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SD1oWOpmD8eVag/AZvbreY/oqQkW2bRNvITW7b7Ej70=;
 b=xLnUyMgrrUCTMFroJvbJGXTNAblUqV2ulNmVGiFioMF/gqwD1jWWp4NNSev+KeIdWFAEdgacZ9A3lsSOcZ1nCCdUK1logMH6utZP4mNORd39VlwZlchs8s2tcR9OPDZMlGx4nlNmZNUh2Syyn75rBOWWo8v1N3Ikv9pNPkUs6BQ=
Received: from BYAPR11CA0010.namprd11.prod.outlook.com (2603:10b6:a03:80::25)
 by IA3PR12MB291063.namprd12.prod.outlook.com (2603:10b6:208:711::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 05:34:13 +0000
Received: from PH5PEPF0000002B.namprd04.prod.outlook.com
 (2603:10b6:a03:80:cafe::6c) by BYAPR11CA0010.outlook.office365.com
 (2603:10b6:a03:80::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.755.12 via Frontend Transport; Thu,
 24 Dec 2026 05:34:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 PH5PEPF0000002B.mail.protection.outlook.com (10.167.243.5) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12 via Frontend Transport; Thu, 24 Dec 2026 05:34:12 +0000
Received: from SATLEXMB12.amd.com (10.181.35.171) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 23:34:12 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB12.amd.com
 (10.181.35.171) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Wed, 23 Dec
 2026 21:34:12 -0800
Received: from amd.com (10.180.168.240) by Satlexmb09.amd.com (10.181.42.218)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57 via Frontend
 Transport; Wed, 23 Dec 2026 23:34:09 -0600
Date: Thu, 24 Dec 2026 05:34:06 +0000
From: Ankit Soni <Ankit.Soni@amd.com>
To: Guanghui Feng <guanghuifeng@linux.alibaba.com>
CC: <joro@8bytes.org>, <vasant.hegde@amd.com>,
	<suravee.suthikulpanit@amd.com>, <will@kernel.org>, <robin.murphy@arm.com>,
	<iommu@lists.linux.dev>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH] iommu/amd: Flush the full domain ID space in
 amd_iommu_flush_tlb_all()
Message-ID: <7nijfsiogq5qgyodptea4mfkjfgemehk2l7qafies2t7o74i67@xeyxwnxcqost>
References: <20261221113708.2727944-1-guanghuifeng@linux.alibaba.com>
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
In-Reply-To: <20261221113708.2727944-1-guanghuifeng@linux.alibaba.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH5PEPF0000002B:EE_|IA3PR12MB291063:EE_
X-MS-Office365-Filtering-Correlation-Id: e5f06c22-120b-4d62-a2a1-08df617f8adc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|36860700016|1800799024|261223233116899003|56012099006|11063799006|5023799004|261009223027099003|6133799003|22082099003|18002099003|261026140227099003|261021123027099003|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261102123227099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	GGeqXSp8T+ptrYpzmCwpODXUoWSBDMIO6IB5nCYQVa/omAXOIi5Hl+0LKkcNke/NbhmWgMTVbx6htkVLy6C3Ne6yc+SbWbH4499giHZdvTXZx0WJlvX5yteSjKfqnGfjiHoO/F4SPgMeL919vJTJpXj9/S4kQieJLbgQ1dEZx0P/WxHFr5rBqbpK1hA3dCdDcIdfl36XZDrxC3epcJW38Y0TbhYiebEWZDKI41ehEQW4qQKh2Q++mwvpP1Zis3zR35LhpLcyLUfI+PxvoB3g6bJ13M3cD/32J2dxeZVeBHqm9PyJAG2vWFDMV4D5NKo/uoUt2HFVLYdX9Qt3xlxu8KWigdlMkVqw54jh05sDApJKsEBmRAKbcLqCCI1PxE2U5a8Xp9jiEf0Mavd6Rsc0iUF+DW2MaWvXtS5rezt8aPD9weIugL2qTXs0RT0J9LY2gkAzv910wq0Fo4tmCCePzAJkYyuNeAYls3GPiQlwqImMWbC81RKwID94xbQFKOTfzaB1Rp73aqtdeMXPWVx11TNH/9eLOAS6MN1QbSbBOmfByMAFeuiWWX4xkDkQDroTiqHYwv3h2zCCsLmHBWAwajVwduCjJMziVWQjhPFm0FNuvkQfK5ln4V277QN/iyNPavlfMaNSZHfeyYHh471tGMeKit8Xir859/yNdEsSYAzry8xOU9/8SePB8zAB/+hhn7CSVxxxtVHjylKLG1D2Sg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(36860700016)(1800799024)(261223233116899003)(56012099006)(11063799006)(5023799004)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PT3o9kN9PphP7Nceo2AU5Kt+eoZDuDdGotJL8qMstbIpoU+j6Zg80m2NLr5AWVSL3yrUAostNeu10hzeM4/TsrDWJQ+XfY2c9SAJwNa6dF8gjb2ywjNeW+2VdoM1h6PlXepamMC+/GheQN5ZTVL/u+2gSDFYS8rn3jfd11VdRi3kDZR0497Ojor/P6bZLUlhizxEAUmb7JN7bHExxnwLhq2kGchg+IyS2dbcQUrTrvgshgcaEp3GYwOAaBpWeaxUlWl/LiDbk2kzwPJZWt4SxBrIZdOnxSB/N/5I4ceN5qP3UoDoCqtzkPOEaLcNB96qfJcJEKbeHhC12FwcTMomBtFLAqz9nhWFPd/uPW41OW5kZ2MJApdmrZYOR/i2eLtJD3nKtwtSOOIdxWe24ecpOzFaRAS9lqGdKnVY2/Bj44ChRY63WDcd+ttrY1oPVkJ4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 05:34:12.7631
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e5f06c22-120b-4d62-a2a1-08df617f8adc
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	PH5PEPF0000002B.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR12MB291063

Hi,

Few nits below..

On Mon, Dec 21, 2026 at 07:37:08PM +0800, Guanghui Feng wrote:
> last_bdf is the largest DeviceID (BDF) of a PCI segment, but DomainIDs
> are software-assigned tags from a global IDA. Commit a3cf6ab35751
> ("iommu/amd: Flush upto last_bdf only") applied this DeviceID bound to
> the DomainID loop in amd_iommu_flush_tlb_all(); the DTE and IRT loops
> are indexed by DeviceID and remain correct. iommufd can allocate
> paging domains attached to no device, so DomainIDs can exceed last_bdf.
> 
> On IOMMUs without IASup, amd_iommu_flush_all_caches() falls back to
> per-domain invalidation. A kdump kernel reusing the old device table
> never disables the IOMMU, so its TLB may hold entries for DomainIDs
> above last_bdf that no DTE references (e.g. a crash in detach_device()

It may help to say why only these IDs are at risk...

> between clearing the DTE and flushing the domain). The loop misses
> them, and reusing those IDs lets DMA hit stale translations.
> 
> Restore the full ID space scan, as before the offending commit. The
> sweep runs only on hardware without IASup, once per IOMMU init or
> resume; IASup-capable hardware uses a single INVALIDATE_IOMMU_ALL,

This runs twice during init, not once: from early_enable_iommus() and again
from amd_iommu_init_pci(). Please say "during IOMMU init and resume"
instead.

> and IVRS tables with DEV_ALL entries already set last_bdf to 0xffff.
> The DTE and IRT flushes keep the last_bdf bound. Also fix the stale
> comment: the function is called during IOMMU initialization and resume.
> 
> Fixes: a3cf6ab35751 ("iommu/amd: Flush upto last_bdf only")
> Cc: stable@vger.kernel.org
> Signed-off-by: Guanghui Feng <guanghuifeng@linux.alibaba.com>

With the commit message fixed:

Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>

> ---
>  drivers/iommu/amd/iommu.c | 11 ++++++++---
>  1 file changed, 8 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index 0f04013f590d..303e056b7bfe 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c
> @@ -1536,14 +1536,19 @@ static void amd_iommu_flush_dte_all(struct amd_iommu *iommu)
>  
>  /*
>   * This function uses heavy locking and may disable irqs for some time. But
> - * this is no issue because it is only called during resume.
> + * this is no issue because it is only called during IOMMU initialization and
> + * resume.
>   */
>  static void amd_iommu_flush_tlb_all(struct amd_iommu *iommu)
>  {
>  	u32 dom_id;
> -	u16 last_bdf = iommu->pci_seg->last_bdf;
>  
> -	for (dom_id = 0; dom_id <= last_bdf; ++dom_id) {
> +	/*
> +	 * DomainIDs are allocated independently of DeviceIDs, and a kdump
> +	 * kernel may inherit stale TLB entries for any DomainID, so the
> +	 * entire ID space must be invalidated.
> +	 */
> +	for (dom_id = 0; dom_id < MAX_DOMAIN_ID; ++dom_id) {
>  		struct iommu_cmd cmd;
>  		build_inv_iommu_pages(&cmd, 0, U64_MAX,
>  				      dom_id, IOMMU_NO_PASID,
> -- 
> 2.43.7
> 
