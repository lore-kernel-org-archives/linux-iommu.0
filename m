Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378533;
	b=rk4L/Myuyrb0YUqCRGkYg+O6lMZyMUhJDDEJuGmJALDHU0rp5P42OLXjJtAniPuCDMwU
	 K/vv4YtwFeOfkjq/GceFEo99EcneVU2WwLiU27rvDf4Jm87gCVy3Bm3xNHqn5Oo8mkRXA
	 Zwo9gOWAJAWV1SvK2yKkjhQ/Q3BPJyA4q5w3F+dSTyBS+vK/1LGBsCNWdN751XEB/2SEb
	 XfN9gSNJvkSzm4Rz2evHStGwBSApRIiMJakSdtM5lFrS1rFNI61dp9FczS4qhDXNVmxra
	 p70MuPCmSaU9e5WGcZWEiMmNuNg5nYTFyTyioPvEywa3GMma/r/cAH0lRrsSQVIPuvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378533;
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
	bh=FHJHTMnU+ACVnwZBerrYZeSloDse99Fl/eGu+qTHgYA=;
	b=RlwskovpcKd4JyUMFV4aIqGEYVmpBpHIv7hbRRUcjTsPoCNWyU9ye1f0WT7s/5+aphvN
	 JeHWNm6CK0tJxQdqVCXpLMk4cwGazkdqrh0yvo3fKkNcT+ned3JF2233mfS5MVCJ9mq2+
	 NSTgG5GVp1YMi1gALCC6g03P8tZlFFv1vzJ/Oc49I/J/cjYG3rTvsnyYIdmTGmkuUmJXE
	 uEvzYhrcBGfP5Rmz/4oEhBnKnpjXQ96IYWwKfOrYg8xxQEVvMoHuP6RIdZn7WAex5hz33
	 TxHB09OB9Nrr2+96LSznKCEOS7yWIqr7oHLROzic8//AuS092jI3jwEHgdfw5YXr24Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Au7Dld59;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.22
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010022.outbound.protection.outlook.com [52.101.61.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2E2606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B2E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Au7Dld59
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xE8LU/35Lweqyf3gi4Ke6lrnovtvfWPmCxnp3gSr8nGNUipqP1JW3Nm3E4lGQjQQiDZTVpjPQmLmWOyepAEVyiPNZdc8uCIYEJA/1Fm8HhIWBtO6ewiHuYEqVnEZbG9twRi5TRQu0ibXEy4bcjwuvIsRGGluLn3yiNjik95JtLp4mnEPDEPs1InJ14I36JEwl53de2bMugI7OqdLkI0zTYGFUV/zqeOcG2PVqMgpJ5onW348aDQniQpWe/q593T7yJQsoQFgKRIpxE4rOPQ6Ity1iYEzTOopvDgmxhDWwwRGe00hpjF90gk/Z+E+oiww7JZHS+KlbRRXWS9N0AL9Uw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FHJHTMnU+ACVnwZBerrYZeSloDse99Fl/eGu+qTHgYA=;
 b=wZFlzxjDPByGJPXZ2EPB5H0ex2QD8LjwLD0JnVoDh3kySICg8Q+tJyZ9sNTBYI6g/b/Ohjs0Nw4sby86DeBAhxdlVMOmBWyyrY4sXfV06o3dZwApgz7vto682p+lFOsaSv4Iku4TEi487aTltIfCj2Zzj9tR079KQ5m/p9x4rq7vTnmZgA+dNwfl4NwqEpIc0whYiLEmwGlHLAgYOWcIGr6gsfcBi65DaTgtBp+h7uOYzy/5WejQAMDl5NEuplSkQUznMAl26Xihi+AoFkKvQrsgme7fOb+/Pq7riJ3V0kiqYk9P1bSrLoVviCpkq2WscZ+nxz2sn6xFZbFzwMC3bg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FHJHTMnU+ACVnwZBerrYZeSloDse99Fl/eGu+qTHgYA=;
 b=Au7Dld59ab70aNSNY8zcdxkW/4uc0DUQhrwRgbIFIDMPhDmtS32NFshsh+Imv9Wb6KfsuJNT2h1CWBM3YcbeYaeCrpFKX8spKZj/msXC0n09jkuxgA5Lm6e+/qPDqWiOCitGrDOgarJIxdoD5awkJbXg1lMFBdfu45UAa5OH82c=
Received: from SJ0PR13CA0165.namprd13.prod.outlook.com (2603:10b6:a03:2c7::20)
 by DS5PPFE52C859EE.namprd12.prod.outlook.com (2603:10b6:f:fc00::666) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:02:09 +0000
Received: from SJ5PEPF000001CC.namprd05.prod.outlook.com
 (2603:10b6:a03:2c7:cafe::a2) by SJ0PR13CA0165.outlook.office365.com
 (2603:10b6:a03:2c7::20) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 10:02:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CC.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:02:09 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:02:07 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 19/38] iommu/amd: Drop redundant flushes when the page table top changes
Date: Fri, 4 Dec 2026 09:56:17 +0000
Message-ID: <20261204095636.335222-20-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CC:EE_|DS5PPFE52C859EE:EE_
X-MS-Office365-Filtering-Correlation-Id: 789cefde-f2e1-42cd-42cd-08df51eda8e7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|376014|23010399003|18002099003|22082099003|10067099003|56012099006|261021123027099003|261026121527099003|261102123227099003|261028144727099003|261026140227099003|261021121427099003|261022075727099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	isQMFwEJgSmoQuyyDB1m/tBtTONwxxobhCgFlveFgIstKxAflTTHGgtBxZYfwJ+pzXl5wbGyB934VzlHDVfMEt3tqKK+JGaX7A/T6E0wiu2VkPU+4qldn8eiTLkPHJLCe6Xj+QTvltcuNDYRdN6m9YFoJKKrpMIT/MFfS52WrVHoqO/Gbr3csj2ueGJhQcxE9yQLaJ6WUKrrIZT45Yl2Zld+93Ay7Bk5T9WgsMV8CvGnYe4FQp7iSVb5B1X95QJGHWeyns0KmKgiynFg5ZnfJc0rZa9trcZ7RLZ6QuBdQJ7ULbu1SAEfJF9dnwLmNvlPZfs1RcMhSrL9uhIfhT5441Py6uJVk4lXdVWxWeMXEQ1JWfy8OZM3zJx0m6gjZqvDKNlixjfEo04oMNc+0UwOcnpAT/1PpjEEeaRl0Aq1Lrd8N2kh8167GFnCyx753KbVeD8Fk75FNURbkfLygcbvoB/7j5tbUyd2aPtxWUtmIDA7J2GmGicXDfJNgG6vorw05kVinusgV93v3l8ViBkEkdBmofG04vbx7/1zLYkHEBBljQQAPK/OOGyPorAHV6GOKpETwU+z/GflFZwTc6dFGpk8dTQBLMtLg6bsPuXPGDjAvyN454XBZkIY44nevoUiEqBWlCIBiMbp1vtKicHWCNU2yiHl4mKil4OK6NJzRGDFhDf3M5AFo8Ff1xfWeiqLRnZUKO3AvRzM8W4lBtI33A==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022075727099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Ok9wQVpiZe9N6EPXFIHoRDGLZ3CLzmvSGlt1Q/fQA+qyx9lMcILJmLjFPBKzSPE5hjZHEZmRbGX8aHI7rA/TOyhW7KHHK8Udn0G/FDTojL82WpgBF6PkLNP6p37s3Y8mdRow+K3ZwUm//fn5D9674JQHD82p218JOteBlRxuv65O1qtD8bHXNEMY1UYPy3NXSFhLFH6qNRj8cXC8447yH1yYa7WbRGm9/5Dknjc6e5zo3cbQSuZHRS3GbV7YboZG+fPSqAjVoOIl0a9Blr7o6I92o2QZPGN6H/y4kkGXHGlMnwO80MYV7IJJwQtqrTqUTFBSrsT0AWb+EssVhzTHqLQ+4gCgxBarr/qUtHtFU4SAOGk5+dlqqclLKQRNWQODso95YWZUzOecWjKX1N3hcYLwGJQJ93vHP40xNjsOfAuvq8+I9i7raoBl3B2gFptj
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:02:09.2084
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 789cefde-f2e1-42cd-42cd-08df51eda8e7
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS5PPFE52C859EE

amd_iommu_change_top() updates each device's DTE via set_dte_entry(),
which already clones the aliases, flushes the DTE and device IOTLB, and
waits for completion. Hence remove redundant clone_aliases and dte flush
from amd_iommu_change_top().

Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0cfaed36ce32..303cd218bc60 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2640,19 +2640,16 @@ static void amd_iommu_change_top(struct pt_iommu *iommu_table,
 
 	lockdep_assert_held(&pdom->lock);
 
-	/* Update the DTE for all devices attached to this domain */
+	/*
+	 * Update the DTE for all devices attached to this domain. This also
+	 * updates the aliases and flushes the DTEs.
+	 */
 	list_for_each_entry(dev_data, &pdom->dev_list, list) {
-		struct amd_iommu *iommu = rlookup_amd_iommu(dev_data->dev);
+		struct amd_iommu *iommu = get_amd_iommu_from_dev_data(dev_data);
 
 		/* Update the HW references with the new level and top ptr */
 		set_dte_entry(iommu, dev_data, top_paddr, top_level);
-		clone_aliases(iommu, dev_data->dev);
 	}
-
-	list_for_each_entry(dev_data, &pdom->dev_list, list)
-		device_flush_dte(dev_data);
-
-	domain_flush_complete(pdom);
 }
 
 /*
-- 
2.31.1

