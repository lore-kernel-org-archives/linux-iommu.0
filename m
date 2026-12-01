Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110486;
	b=QWDwda4D1Ml4MNwQoEmgPLMr8nGAAqoHoVcmL4vlmd9TKW6afA8aV5l31Q+bZZs8BKbW
	 MbOz/TliyxoScFOcyaDHivLKEbdVce6RthVxmdGTzJCU+sedd4mGFnqPS0DApfTpDvSQV
	 VNpl16NR/XL6LHRyClVXwXRQLqiUhXbZDJbGmjfUWcEi7I5ad1gy7SqOhUYiGT5j6wV5P
	 kaKShBt75dv+RNENRBUWJmDNNEU/55vRTzbOwlBzjq/Rjji3iXEOSPUA0RHnXHN6cjXnF
	 53RVtZOjXg3VduBXTRizwgVtir8soASgeqqU8H53xweDL01oUYGBtb9L/v2NkqRxBvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110486;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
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
	bh=I5tjfNnx6efdXEgqKyk0T3Uncc2QedmTWxLd72e2jKI=;
	b=RYEa3PC+bEv420IhJg1sjjewL6jFR/rMFO6ywkwJnTyahPwlW6Q3v0310UUhsv4ZDEv1
	 UZ1QnrXKcJCUn9sOEtCAmmdSvPOqBI6F+2t+YPWHV+D64dwhQ5OjzDRcDPJX8CpkmcYwA
	 /jSu6Y4JBw88YwK+IOlLKUkwn5MzAiy3ooy9Bi+nX53ELRQ6wCJypb1Pg/kG7KG4T88ae
	 1LsMfzZSvG7jqyyNAn3ToAtivHRZ4djAdOzK0I0vTU4Uo0pLUZlqjxeHtrYC97KMOEUth
	 dpIxZ4Ex+OWSHCMzIsNCQUcBS1epTKbQ0Bjw5GNoMZgNjsRvY6NkJnSWcv4dCvnIz7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=g0AXq7uT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.4
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010004.outbound.protection.outlook.com [40.93.198.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D400D60A2607;
	Tue,  1 Dec 2026 07:34:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D400D60A2607
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=g0AXq7uT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zAZblnwlo3IWAc823iJddp/7rE+FBIDMUg9SShXyhHwTDLYNguqWlZ1ta3JjxJH2k4OhBeHgZY9r7RK6CJybREIMK9snIP/UZnDs1ijlacePr+JcMKr2yFHcMh1l6pKFbA0G0HPs+ZUGhC8jbyzQLobyDfciDWttlGTQOTYJdd+Heabf7cjZOwGBDhVabURY0fQPY2QYVSH6Su0fsYdeKs6axsbDpztHudWGMJ3KviYJGhhMIYx6pRtLHTvDn680Yc5brIh3oWKv19BaX/OoO0mPucS7w5laJnOuqHKeK2216qfTCNm8/8O0raF5nTbMMZra5nUKkulNgCCHKKPQ5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I5tjfNnx6efdXEgqKyk0T3Uncc2QedmTWxLd72e2jKI=;
 b=jLpirkuP/UofdCYkI7rPTbsnwLHAA/FgFyPUk8bbq8Gd9EvtNsMwS00nM8aXZxIYiu8nbnMWLqNb5YCT707CnfEzMWLe7FJTBD5X57Ewc3HS2ZCt6a6KxzEP7eFEeIZxe6hQrCkWtnWd7ZycAzdGjkIWNf1819UJcEj5Zr9CRPO/dgjeb3wuQqVYwGqPewNrzr2m0r4tB37Naj4CPzgzvxhPHheCCpBC65NLrG1VOGR15c3grVvfhle7yn4j1keWECNdujj47GUqMFbzIpwdupUaZcenysFDJTMH02Z9uVFtFP+izp8/WS1xfyGDchwjD/CmXLTpPfcwVQn7SgufKw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I5tjfNnx6efdXEgqKyk0T3Uncc2QedmTWxLd72e2jKI=;
 b=g0AXq7uTmZD8paSkiIYXqO8MeUA2fD85puL4oZ2510/2Wer1ZzDAnXimyIZ0yqRNxWY91rGMfCsS1GgzFnHD5irn6TppgB6SeuLTqadoRNRZNKoq2ppA56SjBqcZi4E/sZWFQiQfGYcsn4xxAkTRO87aqQegE9TYfW/rOUtyS5S7iRSuxUDemfotgnbKOcwy6CWxtUctr4gfu2VtUL6ddnyECt7/zXrYa/canAA4nW9PfmMwydTMwThbv5BUqiMIqGgj/rODR6ve3FfuGdmGD0kNYVTV5vocR90214xTFwfr0fH6/bdS2fTS/WHBkCqQIFWnYRdnlBvylMtUKg2PnA==
Received: from BY3PR05CA0029.namprd05.prod.outlook.com (2603:10b6:a03:254::34)
 by BL1PR12MB5969.namprd12.prod.outlook.com (2603:10b6:208:398::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 07:34:38 +0000
Received: from MWH0EPF000A672F.namprd04.prod.outlook.com
 (2603:10b6:a03:254:cafe::29) by BY3PR05CA0029.outlook.office365.com
 (2603:10b6:a03:254::34) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 07:34:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MWH0EPF000A672F.mail.protection.outlook.com (10.167.249.21) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 07:34:36 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:34:15 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:34:15 -0800
Received: from Asurada-Nvidia.nvidia.com (10.127.8.14) by mail.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:34:13 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>, <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	<rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold
	<johan@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
	<aneesh.kumar@kernel.org>
CC: Mark Rutland <mark.rutland@arm.com>, Pranjal Shrivastava
	<praan@google.com>, Mostafa Saleh <smostafa@google.com>,
	<linux-kernel@vger.kernel.org>, <iommu@lists.linux.dev>,
	<driver-core@lists.linux.dev>, Sonang Patel <sonangp@nvidia.com>, "Ankit
 Agrawal" <ankita@nvidia.com>, <shameerali.kolothum.thodi@huawei.com>
Subject: [PATCH v4 3/6] dma-mapping: Keep DMA memory private for capable devices
Date: Mon, 30 Nov 2026 23:33:55 -0800
Message-ID: <050d74a00fe87c1c7654479de43a3ef89f1ee20a.1796069375.git.nicolinc@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796069375.git.nicolinc@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000A672F:EE_|BL1PR12MB5969:EE_
X-MS-Office365-Filtering-Correlation-Id: 435cf77f-2e39-4bfa-fec9-08df4f7d8d59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|7416014|36860700016|23010399003|1800799024|22082099003|18002099003|921020|5023799004|11063799006|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261009223027099003|261021123027099003|261009220027099003|261022075727099003|261009221227099003|261009223327099003|261022113327099003|261102123227099003|261009221727099003|261022105027099003|261021135927099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	dfmWxU2S6/nv+Et0D7zMhvJvZWrYM/uSq9mSdFqHhEGe2ASewBgds1i/Dy7A5ye0/pzmx0dTtwbmgFHaHRz8YoxWiOBinLHTO6ODB7jEHWig6v9viIAayZ73PvpvNk22g9YxUdTN5UgKs4sQNEn4jo/N+jDIOSOqhrF5J1ZOKRsw6V+a4eblbRez8reSZ2G9pkKv1U701dbJB2ik7mAXjby+T2iAmps7yENRogbHkJEGrf2INjLdkF7SE2zoOvA7WllkRAGDxO7GiCC8YhIWBpIehdcjwjAOfDNCRWcBc4TT6/92Zx8fFCau/Rw6pJoaCtExlyy6vywZvAVLe+xYOQcLnuK7Qyda1DfD2PeGlJPhlJiD+l/Patw5EPfcYQ1MB0i7+RQEryUT+EAqQP0rgyvx4R9BgjNATpZoOhPsLu6mURTdfHzn8sQ1a4eTw7y4L/xoWHtZds3BoDY4lKYTv+Gh0DW6UClPCgabpYxGout0UhT4kU9WxNp1YQ8IOKqL0/LnxB8tmSjklve6HZG5FWGkTxpLMIowSMUmbxIfU4ppIo8wVD4Au5PDuR2dblyfUdVSHpK3ei6fyJ3UsYRD+I5D/Wgglpn2Ylq7R9jOkRFbQfTYAG5PPp4er2raj/TQkaCMXJ+22/4NVJYAYrJr72qHuJ4PMTtIu7413DueaLldGue8SpgNUECJ8drRcM366AWCk76MC9IHsyQkgE44hrozpgm/E/VFYJQt00jCvY/gndpxRpiXehr36uAxUrFK
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(82310400026)(376014)(7416014)(36860700016)(23010399003)(1800799024)(22082099003)(18002099003)(921020)(5023799004)(11063799006)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261009223027099003)(261021123027099003)(261009220027099003)(261022075727099003)(261009221227099003)(261009223327099003)(261022113327099003)(261102123227099003)(261009221727099003)(261022105027099003)(261021135927099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	PqNY4HiC/ajrnq3IiDPyf+COSjPCwcxK+yOTLq4U9+SuTnohJsNhZ64XjuUbPr0k4oaoOzc6w+D/b2ZBoHOhtTPtCsKCSeImIW/unRj/OWbb/xII8jEicgJBv31g6tafd3KzlLFaudIj02hTzhDPgIH32A+elG1PDxowHqX97MRmssCEa6K61rQD8JDO57ITnmTM3BhjfDWQ3yqXYFiRRL45FaM2JClWDcY3z7mDQMsItCnFn4MHBVkqkBNP4lKI1VechBgenSQCDqJdBPk79AlWBlGdAeNfQNnUD5Ar5+rK0eh18a1LqVzAV/Cn6M1x8HK5ebvokItMLeJXCGV5d74LA6sUgDdVHxixnOiMgC4x6nsSQndbfn/vkgldpQw8oS63OW2VX3C6QjJdsocEP+P34zJmn6qY6E+2Hetf2PhgRrW8CVjp7lgjR3/W7GzJ
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:34:36.9816
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 435cf77f-2e39-4bfa-fec9-08df4f7d8d59
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A672F.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5969

Architecture code can require devices to use unencrypted memory. This makes
the DMA API use shared memory for coherent allocations and bounce streaming
mappings through SWIOTLB.

A device marked with DEV_FLAG_DMA_CC_PRIVATE is able to reach the private
memory directly. Add dma_require_unencrypted() that combines the new flag
with force_dma_unencrypted(), and use it in the generic DMA code. Also use
"unencrypted" in the local variables that hold its result, to avoid mixing
the "unencrypted" and "decrypted" terms.

Acked-by: Marek Szyprowski <m.szyprowski@samsung.com>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
---
 include/linux/dma-direct.h |  7 ++++++-
 kernel/dma/direct.c        | 21 +++++++++++----------
 kernel/dma/mapping.c       |  2 +-
 kernel/dma/swiotlb.c       |  2 +-
 4 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/include/linux/dma-direct.h b/include/linux/dma-direct.h
index daa31a1adf7b0..9d548e545f7a6 100644
--- a/include/linux/dma-direct.h
+++ b/include/linux/dma-direct.h
@@ -134,6 +134,11 @@ static inline bool force_dma_unencrypted(struct device *dev)
 }
 #endif /* CONFIG_ARCH_HAS_FORCE_DMA_UNENCRYPTED */
 
+static inline bool dma_require_unencrypted(struct device *dev)
+{
+	return !dev_dma_cc_private(dev) && force_dma_unencrypted(dev);
+}
+
 static inline bool dma_capable(struct device *dev, dma_addr_t addr, size_t size,
 		bool is_ram, unsigned long attrs)
 {
@@ -146,7 +151,7 @@ static inline bool dma_capable(struct device *dev, dma_addr_t addr, size_t size,
 	 * requires unencrypted DMA addresses. Treat it as not DMA-capable
 	 * so the caller can fall back to a suitable SWIOTLB pool.
 	 */
-	if (!(attrs & DMA_ATTR_CC_SHARED) && force_dma_unencrypted(dev))
+	if (!(attrs & DMA_ATTR_CC_SHARED) && dma_require_unencrypted(dev))
 		return false;
 
 	if (is_ram && !IS_ENABLED(CONFIG_ARCH_DMA_ADDR_T_64BIT) &&
diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index 25e9a86835fd3..29ea832b9f0af 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -41,9 +41,9 @@ static inline struct page *dma_direct_to_page(struct device *dev,
 
 u64 dma_direct_get_required_mask(struct device *dev)
 {
-	bool require_decrypted = force_dma_unencrypted(dev);
+	bool require_unencrypted = dma_require_unencrypted(dev);
 	phys_addr_t phys = ((phys_addr_t)max_pfn << PAGE_SHIFT) - 1;
-	u64 max_dma = phys_to_dma_direct(dev, phys, require_decrypted);
+	u64 max_dma = phys_to_dma_direct(dev, phys, require_unencrypted);
 
 	return (1ULL << (fls64(max_dma) - 1)) * 2 - 1;
 }
@@ -72,8 +72,9 @@ static gfp_t dma_direct_optimal_gfp_mask(struct device *dev, u64 *phys_limit)
 
 bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
 {
-	bool require_decrypted = force_dma_unencrypted(dev);
-	dma_addr_t dma_addr = phys_to_dma_direct(dev, phys, require_decrypted);
+	bool require_unencrypted = dma_require_unencrypted(dev);
+	dma_addr_t dma_addr = phys_to_dma_direct(dev, phys,
+						 require_unencrypted);
 
 	if (dma_addr == DMA_MAPPING_ERROR)
 		return false;
@@ -226,7 +227,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 	struct page *page;
 	void *cpu_addr;
 
-	if (force_dma_unencrypted(dev))
+	if (dma_require_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
 	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED) {
@@ -385,7 +386,7 @@ void dma_direct_free(struct device *dev, size_t size,
 	 * If the allocation used decrypted/shared backing pages, restore
 	 * the encryption state on free.
 	 */
-	if (force_dma_unencrypted(dev))
+	if (dma_require_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
 	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
@@ -452,7 +453,7 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 	struct page *page;
 	void *cpu_addr;
 
-	if (force_dma_unencrypted(dev))
+	if (dma_require_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
 	if ((attrs & __DMA_ATTR_ALLOC_CC_SHARED) && dma_direct_use_pool(dev, gfp))
@@ -496,7 +497,7 @@ void dma_direct_free_pages(struct device *dev, size_t size,
 	 * if the device had requested for an unencrypted buffer,
 	 * convert it to encrypted on free
 	 */
-	bool mark_mem_encrypted = force_dma_unencrypted(dev);
+	bool mark_mem_encrypted = dma_require_unencrypted(dev);
 
 	/* If page is not from an atomic pool, dma_free_from_pool_page() fails */
 	if (IS_ENABLED(CONFIG_DMA_COHERENT_POOL) &&
@@ -665,7 +666,7 @@ int dma_direct_mmap(struct device *dev, struct vm_area_struct *vma,
 	const pgoff_t pgoff_end = vma_end_pgoff(vma);
 	int ret = -ENXIO;
 
-	if (force_dma_unencrypted(dev))
+	if (dma_require_unencrypted(dev))
 		attrs |= DMA_ATTR_CC_SHARED;
 
 	vma->vm_page_prot = dma_pgprot(dev, vma->vm_page_prot, attrs);
@@ -814,7 +815,7 @@ size_t dma_direct_max_mapping_size(struct device *dev)
 	/* If SWIOTLB is active, use its maximum mapping size */
 	if (is_swiotlb_active(dev) &&
 	    (dma_addressing_limited(dev) || is_swiotlb_force_bounce(dev) ||
-	     force_dma_unencrypted(dev)))
+	     dma_require_unencrypted(dev)))
 		return swiotlb_max_mapping_size(dev);
 
 	return SIZE_MAX;
diff --git a/kernel/dma/mapping.c b/kernel/dma/mapping.c
index ded585b39fb92..cd405309358e7 100644
--- a/kernel/dma/mapping.c
+++ b/kernel/dma/mapping.c
@@ -673,7 +673,7 @@ void *dma_alloc_attrs(struct device *dev, size_t size, dma_addr_t *dma_handle,
 		return NULL;
 	}
 
-	if (force_dma_unencrypted(dev))
+	if (dma_require_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
 	if (dma_alloc_from_dev_coherent(dev, size, dma_handle, &cpu_addr)) {
diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 2c57b49ac7c06..29ecfdab22957 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -1550,7 +1550,7 @@ phys_addr_t swiotlb_tbl_map_single(struct device *dev, phys_addr_t orig_addr,
 	if (cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT)) {
 
 		/* swiotlb pool is incorrect for this device */
-		if (unlikely(mem->cc_shared != force_dma_unencrypted(dev)))
+		if (unlikely(mem->cc_shared != dma_require_unencrypted(dev)))
 			return (phys_addr_t)DMA_MAPPING_ERROR;
 
 	} else if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT)) {
-- 
2.43.0

