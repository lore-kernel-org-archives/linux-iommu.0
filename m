Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796188981;
	b=0VRgV3C5XLlzQOQ9CoyxCbQcjYLK0uWSRLJpbjt4KZaSt9UTlZdLqOExLY7M5bBAsslS
	 3mJ+9MHpkjxI0Fd2D4JD7nEvIR058nMa6DO2JphXM63mxTuTSsMwlOogAAzMAK+bhlT9p
	 /h2NgQMm3SwWthVBKheCoG1EDi7w2B+cfVs3dizT6dYAAusz3Dggbvt1Go7Lx8rQoemEL
	 iRARzjtYm0hWiIcF/7iUgg2AzPrNimPfTvMaCOs5sjgiGW7IjZtE5wkZVrhJXbVc6/xap
	 Iyzmaro57p0fO391uxDQ1eeLEKqKcwbjSvdpy3lUDb5HsT2ylHLqRH6H411IIWtBpWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188981;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:CC:Subject:Content-Language:
	 To:References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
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
	bh=EsbvHGHVJ2la+/WLx6ZMSh4WJR1f1GqONXz1bq9V7fI=;
	b=TvVL15t17KRV4G2mi9zW6KFuy4oWDRmjjw4+tyFRz7cFUJN0BWy/Lay3bLrhCE9STnB5
	 E7PSixdXNoVg2Yj236qS8dl35/I6WxQMUO0ck98cRvE6p1sSG6xi+XT9vGg+mGKzl+H/M
	 Oc1dMjlhuCrQ3D61+QbrZsbMYGgLQKTyvQcyWyLyed53cN+UI1qf0kSpSq6C7iO42rWg/
	 Sx3/aJQRUH6MKxqjqVy/hoxlqXVYMssuNLvS+mblyuUegIpA4C9afZIfGNxImqEaWHRRJ
	 x/3fjlfJHs5qn1hhTRGpp7ZF1o29tApfyThyWqkDVtt9lUZZX1AM6BaCA1FGUuRxq8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TQ+rkBJi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.63
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011063.outbound.protection.outlook.com [52.101.52.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3A5D606A323
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 05:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3A5D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TQ+rkBJi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MWDIC08Id6nEh1/auY12vSURY/C3eg8+pQhA6GOpMU1kpNbsp6bF36XWpw4GvWxqEdyDBg59e8AcfFK5Rn9Q4/gWo/9UxWS2EYP+FAgBovd4JEiFNZGha0YyRzKZGO73JUzO61wFnUZ1KZgL79H+0EpVXOGd4y4LNQ4vnMvRCkn7Ll4QS69PiV3vmFBn/GuPw+yHG+Tay6VPsNYgmlRbM8BLCPoSWFeqsj+w6RNL745Za2uRYCPNrDUmk+tAJ8QUryQvkgE5V917zhZ8UekJxGo2lcwRoVbFJkAz43SbWpeAWVcBTZx0itMFywEw9BPbOUsshALQybV/f7CuVqKVsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EsbvHGHVJ2la+/WLx6ZMSh4WJR1f1GqONXz1bq9V7fI=;
 b=EWuEfVPO+fC6MTcdrGgwhy38FghU9rVYwDucH2xH2xLbPau/s8aPxfWES5QzslOnhVbOOqqkceLWBtQW+NufghJhzF/SKL8K44UyycQCOLVSr6uTQrG1T7b2O1sYyStCp73zvkS6m6Sfh9A+eIMG7KvcHVaVLRUsjNDLNdYN/YYgsYoQw+GkoVdBWeHJCOy1gNpqqwcYIonCvrbebVYWMikhi56J579wGtCFKXztQiwHRjIYsEYVIcqTN9uUPN4+uu48sAD97SP0JzyhY8bdzGlAlwhhWIr0it1sf4MA8F51nVOuHUQmlaK6UHlmLq4XejwCEMecLy7msE15DEBIdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linux.alibaba.com smtp.mailfrom=amd.com;
 dmarc=pass (p=quarantine sp=quarantine pct=100) action=none
 header.from=amd.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EsbvHGHVJ2la+/WLx6ZMSh4WJR1f1GqONXz1bq9V7fI=;
 b=TQ+rkBJirYMBZSh6gkABM5C6LkngeXhN2KPu/9YILc07AxYgvAjXM3wnPLa42oyH2NuyABOhbLyxaPhU72TVNnGTvf+8PO9yByxLeAr+pyehgePXPmVN+9m9aTufoRzH0WSft4qRrYeI1k8q+439DzVG6ltbasFHgevYZJFPkhY=
Received: from IA1P220CA0002.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:461::8)
 by CY5PR12MB6202.namprd12.prod.outlook.com (2603:10b6:930:25::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 05:22:51 +0000
Received: from MN1PEPF000793FE.namprd05.prod.outlook.com
 (2603:10b6:208:461:cafe::79) by IA1P220CA0002.outlook.office365.com
 (2603:10b6:208:461::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 05:22:50 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 MN1PEPF000793FE.mail.protection.outlook.com (10.167.249.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 05:22:50 +0000
Received: from [192.168.1.4] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 23:22:47 -0600
Message-ID: <f8067379-e993-4e73-8b8d-49d8a5d52c8f@amd.com>
Date: Wed, 2 Dec 2026 10:52:44 +0530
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
CC: <sarunkod@amd.com>, <iommu@lists.linux.dev>,
	<linux-kernel@vger.kernel.org>
Subject: Re: [PATCH 0/2] iommu/amd: Optimize IRT cache invalidation for nested
 VM workloads
Content-Language: en-US
To: "guanghuifeng@linux.alibaba.com" <guanghuifeng@linux.alibaba.com>,
	<joro@8bytes.org>, <vasant.hegde@amd.com>, <suravee.suthikulpanit@amd.com>,
	<will@kernel.org>, <robin.murphy@arm.com>
References: <20261113095017.1835921-1-guanghuifeng@linux.alibaba.com>
 <9bb63df8-29b5-4b0c-9758-3fbbdb61dd06@amd.com>
 <3cab44e0-feff-45b4-8565-32e25dbc0da2@linux.alibaba.com>
From: Sairaj Kodilkar <sarunkod@amd.com>
In-Reply-To: <3cab44e0-feff-45b4-8565-32e25dbc0da2@linux.alibaba.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MN1PEPF000793FE:EE_|CY5PR12MB6202:EE_
X-MS-Office365-Filtering-Correlation-Id: 82556159-cf3e-4d88-3602-08df50344f31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|36860700016|23010399003|82310400026|10067099003|11063799006|56012099006|261021121427099003|261009223027099003|261021123027099003|261102123227099003|261021135927099003|261026121527099003|261028144727099003|261022075727099003|261022105027099003|261026140227099003|4143699003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	tslmwzomsbwV6yzTj+o4R/FAlhMOXkUo7TQCjNwojCOLYX9BiAAFvdczO7AG3VVD7PZ8NAhuDa7rsUTTrvxR1GY7FIVN9HK/p0PyOPyhMsVjr61GuUonranlO5rQbJpTFYCSAVy/sKzQIgi6k30IaTaiAoKx4YA4nOmCVAWIjiz0U4F+4dF0tgOLQL6LYxiKPLbPk9xv75an5PclQMmBQF6AYgIxjknf3isvPrUKVa1Rrmx53kTK6MO97rzGcn9RJDX5HWMqMkiIS1p38iRMSPPS7W1MDR/s5R4izVOowyxKRSw5PmaINEJSoU7loDD1CAILiQB+xPWMsVEC6eeEYKGhXV77WnUsLYW+o2S6QRftkS9GBcwCQYB7bSrHA9wT4TCF0sEnZNOOH+ndoUDoM7VNtQEVjiW32swTS2NC0W0duULTHw2aec1AZigy+tbjcYbrm+7kyfcnmfhnNNnhLx/IvG/YuPmf5OhENnb6BLkEqjCgI6BUFD+NJQiL9zeTopM/2X5vqD26J6dvyCGGXVrEYA8JvSL3lKGztrhJwVQWQANDSxGzhThsjFNa+jyp3EJM5b+o6Nr7eNzJc4LojilROFYn02L56i1QFFfNtlt5cfE+OiPLDt8z0ydOu6WBGpEm+fxwhGNnvmrvrQ9SsBnm19svsOCLJOrq9EOqxnXrcnsrb+8nIEksGLtSRu9r3X+noSCYJ66FLwsvWOFpQw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(36860700016)(23010399003)(82310400026)(10067099003)(11063799006)(56012099006)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(261021135927099003)(261026121527099003)(261028144727099003)(261022075727099003)(261022105027099003)(261026140227099003)(4143699003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	I7xRj4eytvb2PovOZncTxoaRZ9hTgtYYmv8jRQqhpRUHljMxG3PhtRcQIjDt0T85dJjTEU8vu+hbwf1pSy7OxzFPOdort+miwk3Tfp92sYmGD0IrHyGHmhfzA7KWDYXY8QrPqw5RZOxGO+zPNdh3x8SD1dAF7T3C0hvD4CBU23nQgfbgMPGC7o8JQoyL85149/QmAHJNNEI1v2ndK3wYHWcMnYuBAaQdYrTKaGYDRsZmQ3P7Z9Zn3/Ih86BVKieLE6LAxZ5Xcsu5TLYM4xkCq3i87RCBV/aPqZwEzpDps2CYLpWjnxZB05NR71YPdvtQPdAa2wlFU9Xef6bIYhlvzyHgvufMstvoRkw8cGDSIpyg6Tkxv896EqyRFzoobZkhv/77Ku2jDRQWT+nHZnOC+25vis5Z8BCrt7KlvKGW1wf7lPM6EpZ8YkxyrlkleMHA
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 05:22:50.6609
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82556159-cf3e-4d88-3602-08df50344f31
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MN1PEPF000793FE.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR12MB6202



On 12/2/2026 8:01 AM, guanghuifeng@linux.alibaba.com wrote:
> Hi Sairaj
> 
> Thanks a lot for running the tests and for the Tested-by.
> 
> Your numbers actually point at an important detail: the flush path
> taking 172546 ns *including the COMPLETION_WAIT* means IRT caching
> was ENABLED in this run (amd_iommu=irtcachedis not set). In that
> configuration iommu_flush_irt_and_complete() still issues
> INVALIDATE_INTERRUPT_TABLE + COMPLETION_WAIT, so the lookup is indeed
> a tiny fraction -- and this patch deliberately keeps that behaviour
> byte-for-byte identical, it only drops the redundant list walk.
> 
> The primary target of this patch is the *cache-disabled*
> configuration (amd_iommu=irtcachedis). There, the function returns
> early:
> 
>      if (iommu->irtcachedis_enabled)
>          return;
> 
> so no command and no COMPLETION_WAIT are issued at all, and the
> search_dev_data() walk becomes the *only* remaining cost of the
> whole function. On the reported system the dev_data list has grown
> to 4334 entries, making that walk 22-33 us of pure waste on every
> nested VMRUN/#VMEXIT that toggles AVIC. This patch removes 100% of
> it, not 0.2%.
> 
> So both measurements are correct and consistent -- they are two
> points on the same O(N) curve:
> 
>    - your setup: short list (~tens of entries) -> 373 ns
>    - reported setup: 4334 entries -> 22-33 us
> 
> The list is append-only (alloc_dev_data() only does llist_add(),
> there is no llist_del()/kfree() in the driver, and dev_data is kept
> across unplug on purpose), so its length grows monotonically with
> SR-IOV VF churn and hotplug.
> 
> There is also a second win that applies to *your* configuration as
> well: v2 removes the search_dev_data() call in
> amd_ir_set_vcpu_affinity() too. That path is a use_vapic capability
> check, not an invalidation, so it is unaffected by irtcachedis and
> saves one O(N) walk on every AVIC vCPU affinity update regardless of
> the cache setting.
> 
> Thanks again for the hardware validation -- it is much appreciated.
> 
> Best regards,
> Guanghui Feng
> 
> 

Hi Guanghui

Yeah I agree with you.

Thanks
Sairaj
