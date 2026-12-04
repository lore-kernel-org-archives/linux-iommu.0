Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378574;
	b=LaVkNWNV7V0MpfuL0mXyKSu7rnZOU5toPS5MsKsWOeeJSjW9HfAb0p3bYT+Jfr0kA7PO
	 Au/lOwamEIo6ZYbRwPOwnYshFs8bPW/pX/NpJhGJH57iCiBcVvXvix8qsOgQ9R6F6Ixf6
	 2qSzLDASHgPDt2vj0j3+gFcDK3HBj9ES4MEICRMpnssE6FeFnWmD+g0xosILu0rJ3txEk
	 zl3opZUMBiluCLRpETOf/8EFvg0oQLsZ4hQ+bk9gZt/tLsUJDR8RFOmQGr0XcCwUv6u19
	 Kzxa9aKdX7pO533UJwjnmGWLxzDWUp7osNUVeIiW6OjxOE0q/AhY41OFL6yRI9No2Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378574;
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
	bh=Q+NEXnNKnLXKwMv8aX5YedkxU6PAybUHjzLPRP3C2NI=;
	b=DFes/hy8lwdCRuenVN9C4Gc49Wp3Li+CRdiaffLBVSl14mT24FCnMoCwyY1HS8Oa3Ccp
	 Tf0Y8usH9cwpHkY7na+L8ARwH2Y0jdrQtrR5ztDiFmadTdkp7CHRgI0z/FBkf519iSi2D
	 2ynmLPCxUIQK1A8sDrpgI+WdSVivXu1XNlZKWRi6lh4gCBlZu1xK1Fhd5+e1DiJFrC9st
	 t7ksTy7yDKSrHUE4rHarJWw99W9pNcrTXQSc8eBtFQyMTT9IzhYeZ+8BrhmaG4Ir/CJQv
	 J7cJ335gjUd1Q8pLwpLw1UrHSxZJ+ySq/scYwiCnA+9bCd5VFV6Nyfv3eBE0xrhIUTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G0gpyKg7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.18
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013018.outbound.protection.outlook.com [40.107.201.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E65D606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:02:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E65D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=G0gpyKg7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R4cqZt2fFLR9pSyHaHyB4Mart6T2a62RGGRKOb1GIQhybGHi7GEqYPqKRRzxhRCZLWAElcNNMR0/XjpoEpSaSxVYN0gBascHHr8HJklBYfvfUAygymmQZlHMJWft1TYFa1vnj+3K6JcoCOYrrcY3pm2vYehZDysLJjUKVWAoXVJrtHuI9ZO5IA64TyKaHJ8uYuqSilvv3HRfhn4Q4AH/OSb3Z2eHh/IBbPNUCeemM1EVil7pbGAlaIx/z3+u5eWR+iit0IoqzGNYgHPRZac+c2ANJjX/W4rtPUwCvlFp+zVESF8E8J8CWZwIlIvVbHFa6NJAupmlU0ygy+bS5MFVkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q+NEXnNKnLXKwMv8aX5YedkxU6PAybUHjzLPRP3C2NI=;
 b=CN3U5ZbIqxhtUlIjUWNsNvvTfcgKFAC3k7X0bQyXH8ZOXmGpmPIx3U2DxmXU4zUoTA21jeFqUqLmjXrRXUYteE8L9/jQ7NRRv+TQO9FFcyBMBV9/aKTBbKsmchH5EQJIPyniFLkiafBtB4Cy4yBS2GClKBejsd42m1BnyLXsb0wyIYwDTuvg5I92cuAV+iXfoDadzOiSu8j+oA9DBBL/jck/Ubjs9DWAdRfUdVL/CAJqWBC5dD1lWhL0cpuXm1LZg/qIySkOnhSH7sVn7Lu56xyncMeUM0Obr4SS/WgXWTmDWT4+SBtOkDYXv2NLn52JE6tQ2VgmFg458C3L+3GNqg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Q+NEXnNKnLXKwMv8aX5YedkxU6PAybUHjzLPRP3C2NI=;
 b=G0gpyKg7ZvKA1w6dgok78KHZoNMixeBm5X6HGbj0SuNG5nu5PiCjLShVA/j0Z5QpROmRNRrmVW+AfRJ8NSFKzigD17Ec3NZp+p4L3Z8ZUUv7rjbKXpYwlwMProrcVEFVADPn+PNgnr+nbmmlIH7ifAkkQjLp4WbX5okeN35pPPY=
Received: from SJ0PR03CA0286.namprd03.prod.outlook.com (2603:10b6:a03:39e::21)
 by DS7PR12MB8290.namprd12.prod.outlook.com (2603:10b6:8:d8::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 10:02:47 +0000
Received: from SJ5PEPF000001CC.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::88) by SJ0PR03CA0286.outlook.office365.com
 (2603:10b6:a03:39e::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:02:47 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CC.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:02:47 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:02:46 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 21/38] iommu/amd: Do not allocate GCR3 tables when clearing a PASID
Date: Fri, 4 Dec 2026 09:56:19 +0000
Message-ID: <20261204095636.335222-22-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CC:EE_|DS7PR12MB8290:EE_
X-MS-Office365-Filtering-Correlation-Id: 40db0f17-69ed-4b64-a3ad-08df51edbfbe
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|36860700016|1800799024|22082099003|18002099003|56012099006|10067099003|5023799004|261021121427099003|261022113327099003|11063799006|261021123027099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	0fBixMzhj7zPBWH4sgE08RHCgTHW4pFbKIrTbvxDO+MSpNYhHvvVfLDpND/Qjzx+GalMrpki5+zK7XEJUVvTy71EyqIQptunSQKfvanLbUA0vCP+/GVnwdSRptwf7/9KpmWa3f/bVa1J8bTavhIzpaiWcOGVGfdgoveplJ5E4DsK6HPgd8m89kq/T7csA+seLF9R4d+CeVWUjxk4mjfFEe2sGPm8Oe3xsBJjjmuvIu0fWHfatd8Xd0pmAPKNW+o0/qbYkMCu/smzGs2szGR+9ADbza1y4JYzqUrlbymQGh3kA2SUe+6G0qwcApJH4Lau1oOK56McwriPhZ3Ydv//CABipwZoJvhe5OjRFwA51XhmirUBOcfzZwdc1iRse6plxr685yl/jAXdnUlH37JPnsA8PEhB1K3mAoWxrQ54wAueDiCvx7SiP1hwBlt3hUuOvA3PW77vHzSpw1vVXedFohUyhLy/EWgkb37v11PXM6mnK+PR9Ldn183C7Ev87WYpx1Pxgcl35n0t+PAVqg4R/g8AdZMtrfxwOWMDaTTbT6+gG0EYO3ulrFok2tnyFECsvSeAJGv0xpgtHV5xSYfsi7DDsW0z0UTIhi7XX1yX6C4RlF867tXkD4gvjp8sMB99JprdyWvxDvcwkRWbecGKCctpSiMmD2VM9MV7PI69zeoQLwLBMHPPVrAEN4aam8Wx2qF8XstrC+/djHhgRU/M3g==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(36860700016)(1800799024)(22082099003)(18002099003)(56012099006)(10067099003)(5023799004)(261021121427099003)(261022113327099003)(11063799006)(261021123027099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6tX4RMsArPRteH7pFe6kJYQ9lROICxGsU5nq64EGOPa5ukZ+xraDr1hrp8eMzQdmCMc2pePPG0lL9ELW67F8pFsBk61ryGPeVb0VFWroDtjbFMRQf3yRiQqhu6wW7dnPd/tM2NM9eD3AGQYI3lzFKn9Z/xnEp1cudDBVJLpAV9cIGVi9bbZzt49tqfugQkfA/lfh1a1YoA7ZlcvJun9OGH4p8zigs+LMWS0NhgDHRr0CU2jojtO9jxa6atrNNvqcN9qjJ/a/3ctOXdHj5RDelquFc6R4nbit2jaZK7qa0Pjex2hiPyQn99M4bVbXLvy5dgT5h0irMt2dhZKmAh43rfXJgHqn4+Bus/KOlfjD68mSlKx0mPGh7VFH5Pcvipi9cMXxgFivFfR7ioTO7ER/FYVEb3152Ty+Hqs+7/u220qEraxnLvgz9hRA/65H8yht
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:02:47.5296
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 40db0f17-69ed-4b64-a3ad-08df51edbfbe
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8290

Allocate gcr3 intermediate tables only when installing an entry. A missing
intermediate table means nothing was installed under it, so a clear simply
succeeds.

Fixes: e8e1aac33458 ("iommu/amd: Refactor helper function for setting / clearing GCR3")
Reported-by: Akshay Jindal <Akshay.Jindal@amd.com>
Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index f1aff2ce8058..cdbbf7cf18c6 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2061,9 +2061,9 @@ static int update_gcr3(struct iommu_dev_data *dev_data,
 	int nid = iommu ? dev_to_node(&iommu->dev->dev) : NUMA_NO_NODE;
 	u64 *pte;
 
-	pte = __get_gcr3_pte(gcr3_info, pasid, true, nid);
+	pte = __get_gcr3_pte(gcr3_info, pasid, set, nid);
 	if (pte == NULL)
-		return -ENOMEM;
+		return set ? -ENOMEM : 0;
 
 	if (set)
 		*pte = (gcr3 & PAGE_MASK) | GCR3_VALID;
-- 
2.31.1

