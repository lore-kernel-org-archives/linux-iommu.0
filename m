Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378554;
	b=onV2RSgywGU+nhcPJa50btzi15sTrYWPLktHo9JuVmAjSJthADmOFNA6n3964CPteLpY
	 dc5VtebX9dCSV7gHsS772QaLfdZrXn8OIa95I7z5n1t4Uuk7MVyJQX02MerB6mVkO8Bed
	 g2LQVRIsuGnJvTUvfZrX9WiM6qpUKQ9fvR5j0B4qImlLHGHJByEV9Y58y7ZZcL3D6UvXG
	 aEn0/51by7uyqqm35z40DYHoQBr+NNwdblfEOpuKVNVwXqblvwoV0r6xIWd93c93MlnlO
	 wy7OOPPQ0JevoKISPBDIyc32DSBj2Ym1RGfvfUHMqXOHI5Z8x0Vg5spesEeOsbezgHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378554;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=9WwBi1FMzoidLP/auYwRcaJx1rIyzXNbcnQiFO/bNLg=;
	b=n3TivejLFMkdvCf8anRfHKyqGR/gX4oD5Uwvx145j0ZJIDI7P9EZfiWS0ocoO6SPIrZH
	 0E84Fq4a8wGx9pUVhQLN9UYBYT5vDA/OhiKFqE36RpJdrk3avZdpHatig68uQjUERMLtb
	 TT2alShtIy67NL4rofsamKDDiRyCHva2QZMimQ/Rk5Nc1eHW5WFu/h8P3mbgEKhykQM+B
	 7hqFrphF13ontej4smSfbt5VCBGLOI8JcakK+q6suEwwsJnlv3HdF2AqqLEqW/XrxoRWQ
	 f1JGL6uHnxvu9TYDm/J/Xe+w3gMNrmMk5MdyWchiKRXj/ylRRPxndSKkcKbOvvPdtcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=04b2u6yi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.42
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012042.outbound.protection.outlook.com [40.93.195.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77A69606A32D
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77A69606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=04b2u6yi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jesMABe7Arg1exILGwO1/mSpJz/+QeeNbcd49Hwej8v7SwQ63nSJf2wUQUQDrmfbF8WhnCHYvF8fp4Pd/MJ4Pve5RfIAmDxtAKJZf3cqGiK21xEu+AeAyqjiOy0UzqV4uabFoMX4u74SXWKNqgDth9FLFes58p42kS49GfAysAgV9JHFceqgWjco9jvpYhIh3pnHQdua3eqUTzhj8rbWMkq0RyZMGfJjBjmC6luog0sZ08/jWYVhHEx/DYdVyfEU4JJ3IGGHKInAXv3sbjpCqMzzTh9NHj+0i/lNSsb1uEuLytcFSMzaYgx2W3NTKH+j6ZQ9mYuGPcFYmaUkJp+upg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9WwBi1FMzoidLP/auYwRcaJx1rIyzXNbcnQiFO/bNLg=;
 b=eEH8XHOti140DU+AHNQeedRJzjKRaRwiBvwWN9pYH17TYNoGk1s5EoGXTI52zXaSrSv23AqGMeiJns3bJY5D0z+PXy2zkt8q9Or7hJmxbQ43EhPqT9rCnxz8+s3AzAmq5Zu20a09Pj04uAxJVmrZB5uPjKSK/jxrn6gKI8B4Yj33br2TOED5uXKRmdHEC5wx84+5zf3viTQtLYII/Yout6pEISb4MQjFfHPEm58KIVoIq5eceyhs5cTGjfVR9oWa06hMyAZUISv7SdsdR8lPSn0SG9hTTqHYe2G5oVs7o31dPBMI38wUgptSlwNLbDuQFu30btfztNKeid4a2YUeXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9WwBi1FMzoidLP/auYwRcaJx1rIyzXNbcnQiFO/bNLg=;
 b=04b2u6yi3zNFkYNEGQ1zPwkai2CFJ2Ok6pEpv9GvBdFFGprOM4cN83OfQCKp5hzh/ZcuondnpRs0NWhar8+tjcQvtNdQTX7ZuEJNcMctDVNHU0eeT4InfZJececBYddXSd3zrSIghW+1tYTGW4Lom9Qi+Cqh/bDKq4ntmionrdE=
Received: from MW4PR03CA0010.namprd03.prod.outlook.com (2603:10b6:303:8f::15)
 by IA0PR12MB8715.namprd12.prod.outlook.com (2603:10b6:208:487::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:02:29 +0000
Received: from SJ5PEPF000001C8.namprd05.prod.outlook.com
 (2603:10b6:303:8f:cafe::aa) by MW4PR03CA0010.outlook.office365.com
 (2603:10b6:303:8f::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:02:28 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001C8.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:02:28 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:02:27 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 20/38] iommu/amd: Fix page-counter drift in multi-level GCR3 table teardown
Date: Fri, 4 Dec 2026 09:56:18 +0000
Message-ID: <20261204095636.335222-21-vasant.hegde@amd.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261204095636.335222-1-vasant.hegde@amd.com>
References: <20261204095636.335222-1-vasant.hegde@amd.com>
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
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001C8:EE_|IA0PR12MB8715:EE_
X-MS-Office365-Filtering-Correlation-Id: ea699ba3-4fe2-49b4-c114-08df51edb45f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|376014|82310400026|10067099003|11063799006|261021123027099003|56012099006|261021121427099003|261102123227099003|261026121527099003|261009223027099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	bupgzKRGJAhiTGatQeJAFNwkDySlXxVSg9D8vvVNk1avO9kI+smfaePN5I+PmtNN4QFlJq2Bh1PUk+cxwC4d2GIzgpxoyVmbCXFCHLOnKOpL0Qn7FxA46H8wHqcCTVlovfrX8NzXC+hDKgoW+iXoo/WJjM3GbJRiW458O03LnA70JJEVmmZIItNWA6LoHig1+7NGLwwxCmTj7UJruZxtlEvxP2VpWq5bEY5FLXImCeZQuIyGkz2ay+43Otom2XT32ohgZrmxF4AlmkT1sIDnXjXaOThltLGOC786owNMkk8z0itqybz2JRNaEM8rGjV/J1AYwXt8Fq9L41WOfxRyTBGcniCkKg1Mgh4Wndscez4RAB/3f8jrVJFT8RS6HBRFruMwKb1nRvVgkbb0AitKxIyzHr3ACbN5a75Y4WzSXE8PpThi7aEL47ciYLSPePZp4zZB9QJ/ScduMsimeSetWQ2W8tNcx661DYB85i1KI2scb9UAqYdjC5avOZtl0cIuTqiaoussydpgWCiLX2e5B9Xn8GjRndUm2FrKrOkeQBnvgrQsQy6mba1DZOo+CnPp+uOeEYPuLyQp52AMrzIjNXjtcW9lJMK2xG+hD3zLujnryFTEGpfVraHGFf6Qdh9nK53WBDhh8mw8zoqRMpJjI0ChLjlq5b664gHVJfRix2Cwl63nbmSNaQpS3r0OumarEPBKKKehdKcmRTT5tk9I+Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(376014)(82310400026)(10067099003)(11063799006)(261021123027099003)(56012099006)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	9LsmSKuoxi99VWEfXSVjGQajFS1qywUoCV6oQ4AyrqGl97psGCTZ93Yf6nG3W4tBFCgaDEBFZW26ZD10YUXgqokazF6XfD/N3lQZiPaeAKwMa0Ve7RtLVghbn1aeeAZm04MFqBMpQmxD5ajBoirOmIqCfwlyH3SeXyLhI/4DIEufw9xoDFuOtVPSSUpxnn6gJ0IgbhhH+1e3Y3eNHbh0k30qN7HkBsY04vSKsvRX3GDYZPZqxQTkJTPWaQx+HaD+nqO06oTQF1vmanxqLX7gdEAJKhQtImr4hqe9xEbOBT5bvx6RyzaxOBxfddaW9CVeCaBN/p8K16qpTy8EkJicqM2+09Scnln6FdZQhVGkK1hsylwBN1ER0c1dKoCIROkQpSwWiQ3gYyKOFk5P8e2ZdrY1PP9rtC0UBg57eW87Gl4B+kG4rpwCMVibRLAsyCCD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:02:28.4161
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ea699ba3-4fe2-49b4-c114-08df51edb45f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001C8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8715

__get_gcr3_pte() allocates intermediate GCR3 tables with
get_zeroed_page(), but free_gcr3_tbl_level1() releases them with
iommu_free_pages(). iommu_free_pages() decrements NR_IOMMU_PAGES and
NR_SECONDARY_PAGETABLE, but get_zeroed_page() never incremented those
counters. So every teardown of a multi-level PASID (GCR3) table makes
both counters drift negative.

Allocate the sub tables with iommu_alloc_pages_node_sz() on the IOMMU
node. That matches the GCR3 root allocation, so the alloc and free
paths are symmetric and the page counters stay balanced.

Fixes: 75114cbaa136 ("iommu/amd: use page allocation function provided by iommu-pages.h")
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 303cd218bc60..f1aff2ce8058 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2019,7 +2019,7 @@ static int setup_gcr3_table(struct gcr3_tbl_info *gcr3_info,
 }
 
 static u64 *__get_gcr3_pte(struct gcr3_tbl_info *gcr3_info,
-			   ioasid_t pasid, bool alloc)
+			   ioasid_t pasid, bool alloc, int nid)
 {
 	int index;
 	u64 *pte;
@@ -2038,7 +2038,7 @@ static u64 *__get_gcr3_pte(struct gcr3_tbl_info *gcr3_info,
 			if (!alloc)
 				return NULL;
 
-			root = (void *)get_zeroed_page(GFP_ATOMIC);
+			root = iommu_alloc_pages_node_sz(nid, GFP_ATOMIC, SZ_4K);
 			if (root == NULL)
 				return NULL;
 
@@ -2057,9 +2057,11 @@ static int update_gcr3(struct iommu_dev_data *dev_data,
 		       ioasid_t pasid, unsigned long gcr3, bool set)
 {
 	struct gcr3_tbl_info *gcr3_info = &dev_data->gcr3_info;
+	struct amd_iommu *iommu = get_amd_iommu_from_dev_data(dev_data);
+	int nid = iommu ? dev_to_node(&iommu->dev->dev) : NUMA_NO_NODE;
 	u64 *pte;
 
-	pte = __get_gcr3_pte(gcr3_info, pasid, true);
+	pte = __get_gcr3_pte(gcr3_info, pasid, true, nid);
 	if (pte == NULL)
 		return -ENOMEM;
 
-- 
2.31.1

