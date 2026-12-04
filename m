Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.1
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378248;
	b=If99epDjNe2lBS62rew8yfzzkEP0KY1ij6jtU2dVNRpgVgkQFpiKQZkbPe2Yxo2DLRcs
	 fybr99YN99vVI4UGhXRXv+GiP2jIM234fg0CHSeAeGk60AjeOfjm3mgfLicLW9e6MvI8b
	 3Uru7HtMjWe2Ru7kdspDOCcdHgEiVmgG+p7aLMfluSTLEht7LXtlpi5PZck+HFP8eSb2j
	 4Y4P1bLvBgdmSjqijk/k6QtdIPDkiRLzh2ZUqdy5XTK7YHMko2uka2zMvxDed6euGclKn
	 SYu1CO5TOjqwQlmi4xOFIyv0rinbSX7Y9o6TCfmywlgrgrVMZKG87e22VpWqW6CXRtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378248;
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
	bh=BFJJLXyHiSVFvwAESIdro3fwHXf1g+dyb4eniphTTCo=;
	b=R4u68UTrVZliViaZF5C7wRzGNwwtswrN3Ez2wuDHd3rWgAAC4PjKImL61gfNQBH7tbdQ
	 3V+sB8Wj3+BqtCN48w9sO7q5ztbPXZzR+37bVW0B41W4DS+qhDwiOKO10wqrpXTFdiM1Z
	 SAAWcllE6+HLXvJIqcep7ceSizcdjaqdRkEfN3XL25b4OBpaMFv5iKcZgArTwxgWVuen/
	 BtzLq8qr/6O8cw6zVsf39QHGa7AarklyMByPo8qX20TXf6vsC+55AcIHybBU9Tgj5ByBw
	 YGF2Dlhfd8x2rwTn2HothPA40mxbvX+9tg/8Av/kmVmtC3PYAJWg7IR7ylAGoz7/U8A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sj5c2WK+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.1
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012001.outbound.protection.outlook.com [52.101.53.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2186606A339
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:57:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2186606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=sj5c2WK+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RWAh0yKxc57wB0R13W9yCqGw1XDT0t8mhAm2XgASsV42syfPhbxVmlktajxFjq0qqZeuMCUj5xWZZCOxwZ3iipAbuNO9YJBcXCUJ4D+0ekBG2WI12bZNlNwfnpAD2XSgviLbH3SFLMejmrccdEMTbwz4pI73aFT2L3sYzHGKE++mP39ZPnP1n3xhe6OB8NCJgDYLmLs6C6zrbbBQmmlvj3AQ8ikmrtJucctQK8X+eytcuLNr/9YiYRaUWcadx5qHXblcaCwBOq03BtVbcLhLkOSEQZSEoZqMOR8gjnUsFg+ELbm06jTe7zr0gOY2xdyeoXCJ+pitsCKivcD5nvNlRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BFJJLXyHiSVFvwAESIdro3fwHXf1g+dyb4eniphTTCo=;
 b=iHdVN8icNASvSXmISRWmzqWTbtfBZvtxOM93AbNjUbbbIQh0rRiHXO0CuqH6+mALyRaMEurpyW3dACq0RjRPX9hitBX/M8FA4Phq0HrWvs1wEV6wxfqRNs7QFjtNT//7gO9DK7urFBBAKiZSZP7lXhfVVGmtgtyio2wqqRaJ0CjHsItFw9WyBAgcMUtFGKIHCHWWk5z6snsvx7Lsdz/eksKLsJJSxiPz93hkjRBvyvghSS04iBTmxY4v86OLwl3f+4SJ5CV/PjTCzZahlYzQ0BefWputnlNCWy1NELzv/JZ+uy7KzhqdyqaxEKjw4B46XLxnCk7lNe9goZ44CrWWIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=BFJJLXyHiSVFvwAESIdro3fwHXf1g+dyb4eniphTTCo=;
 b=sj5c2WK+RmybL0g36Wm/w/E4ag5vtZ6VjYVWiLASe5ZJdk1GKDt2gdnEk6lBOz4H2g4QNSqhcADE4VyImrJEOZyyg26rEFQUHXc+WxtqRqQ6UuApNKbTLe+UOtIkl6EE7wClOw7vEGE7FkBvFJ/qm5nhWtxH20d8W6d5vqOmkpo=
Received: from CH0PR04CA0084.namprd04.prod.outlook.com (2603:10b6:610:74::29)
 by CY8PR12MB7193.namprd12.prod.outlook.com (2603:10b6:930:5b::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 09:57:22 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:74:cafe::94) by CH0PR04CA0084.outlook.office365.com
 (2603:10b6:610:74::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:57:22 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:57:22 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 03:57:19 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 02/38] iommu/amd: Move page-table setup into init_pgtable_params()
Date: Fri, 4 Dec 2026 09:56:00 +0000
Message-ID: <20261204095636.335222-3-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|CY8PR12MB7193:EE_
X-MS-Office365-Filtering-Correlation-Id: 37561c38-84be-4d2d-8e7b-08df51ecfdbd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|261026140227099003|56012099006|261102123227099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	HZrZm3s7nI7rFv/wKvu43TAqQIHQNTGcWbVvZMlJlRIlKIfrizYlvc+If7Ym2zgETe2gZTQZvZo4CbYbuwyTjrMWd/ShskDbNpKKEdwpiSlmjXgXs1OCWk8bl8qJPLvghTGqCkwtguKrCuPh5g0Z50/0XlyqT4d2xvjGt+npKXyFj+LS3hJHnL8KiILdiqHhnr48fcsm9Q0G4pAFE5L05QZUK5BWWd+PTdkbUjzoIu0BemXhiMdrpOKPQv3ZEBo0+PgYcv7BhfE4TqMPjtltdrQ3ui5MmsDOxDakZ3kaqgsCSm3fiMSigy7Xs+KVS2yiuc54EMieiySgh05DkmvyUokJdnOoLOV58aCzEAe2Xmaw0AaAd9POF8wTWR+C8A3msk2B0JH3rw2ZhMj4r2AlObMmXB4bMjGFmAVehVK4IZ9VFRDi628f/5zzqyLS1D7JPtmP0OC688+vd+sDWV4Y3k0Ywcc+h5ewnAeGWgrqutb3rNL1zd0D8JujbYJRYdyvaDd7k/d4QmJ2YBpfzZpxFvP/ukX84W1NwJvpDz5F3iSpg/A5pbF7qhsB91ECS6Rcd7gH5+bAuvOi6zGoqKaEYGepPswovNzL8Jvc0LvzpLFS4iRAwJGcfSShE87sVP5mNPVwvBjYEJk6Y+7nv3cf83Hd0ehEcDDdt4EfLP/FMd14yuzG8z+AU6z/dnwFqGEh/CQpKy8INwTCvDhUwMOE8Q==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Am+/MFJuT/itGt4drhTCTGrlwZuZ8BrPA7F8YdD5sqqVBndwuxlDzOa6bPCLN/qSOXfApnShb2KpdLsVqCMVwsXZ7JXBYUehrfV5bYKT11fYUOw34tG8YdImFYrj+ZQHr+vCTVyoPSfs4GcOI357VKwSWd5vOXiyOKnfSGXTUWr8krqLg+9qG4Y/IFhHYq6zVGGX1ne7UcvhErKzAcZIM3v4frMcPK8Dware8NA3LzAfed5CIv1PR+NXBe5HHvMIF0RSrB0HKfBtIhjJMU252nFoBfb1E6SAJxHiAUikfD06OYz6EVXopUgPmkfrO3NX/XYedTAU9Kx6YTLe0Ix9+dYYvuMJ8e0f2miGviIbkz/0Aw7KVIiSfREeWXfImwgWK0bSlGQPojuc9iSctKGi3CCIcJxq9EH10RG+9lcRyXlXvA6CVIzUeJlGVlebs42u
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:57:22.0520
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 37561c38-84be-4d2d-8e7b-08df51ecfdbd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7193

From: Ankit Soni <Ankit.Soni@amd.com>

early_amd_iommu_init() currently sets guest page-table level, host
address size, and v1/v2 fallback inline after the IVHD walk. That
clutters the function.

Move the page-table setup into a separate function. No functional
change.

Signed-off-by: Ankit Soni <Ankit.Soni@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/init.c | 88 +++++++++++++++++++++-------------------
 1 file changed, 47 insertions(+), 41 deletions(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 58f63298493b..b63a5e69279e 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -3303,6 +3303,52 @@ static void __init ivinfo_init(void *ivrs)
 	amd_iommu_ivinfo = *((u32 *)(ivrs + IOMMU_IVINFO_OFFSET));
 }
 
+static void __init init_pgtable_params(void)
+{
+	u8 vasize, efr_hats;
+
+	vasize = FIELD_GET(IOMMU_IVINFO_VASIZE, amd_iommu_ivinfo);
+	if (!vasize)
+		vasize = 64;
+
+	/* 5 level guest page table */
+	if (cpu_feature_enabled(X86_FEATURE_LA57) &&
+	    FIELD_GET(FEATURE_GATS, amd_iommu_efr) == GUEST_PGTABLE_5_LEVEL)
+		amd_iommu_gpt_level = PAGE_MODE_5_LEVEL;
+
+	efr_hats = FIELD_GET(FEATURE_HATS, amd_iommu_efr);
+	if (efr_hats != 0x3) {
+		/*
+		 * efr[HATS] bits specify the maximum host translation level
+		 * supported, with LEVEL 4 being initial max level.
+		 */
+		amd_iommu_hpt_vasize = min_t(unsigned int, vasize,
+					 (efr_hats + PAGE_MODE_4_LEVEL - 1) * 9 + 21);
+	} else {
+		pr_warn_once(FW_BUG "Disable host address translation due to invalid translation level (%#x).\n",
+			     efr_hats);
+		amd_iommu_hatdis = true;
+	}
+
+	if (amd_iommu_pgtable == PD_MODE_V2) {
+		if (!amd_iommu_v2_pgtbl_supported()) {
+			pr_warn("Cannot enable v2 page table for DMA-API. Fallback to v1.\n");
+			amd_iommu_pgtable = PD_MODE_V1;
+		}
+	}
+
+	if (amd_iommu_hatdis) {
+		/*
+		 * Host (v1) page table is not available. Attempt to use
+		 * Guest (v2) page table.
+		 */
+		if (amd_iommu_v2_pgtbl_supported())
+			amd_iommu_pgtable = PD_MODE_V2;
+		else
+			amd_iommu_pgtable = PD_MODE_NONE;
+	}
+}
+
 /*
  * This is the hardware init function for AMD IOMMU in the system.
  * This function is called either from amd_iommu_init or from the interrupt
@@ -3335,7 +3381,6 @@ static int __init early_amd_iommu_init(void)
 	struct acpi_table_header *ivrs_base;
 	int ret;
 	acpi_status status;
-	u8 efr_hats, max_vasize;
 
 	status = acpi_get_table("IVRS", 0, &ivrs_base);
 	if (status == AE_NOT_FOUND)
@@ -3362,10 +3407,6 @@ static int __init early_amd_iommu_init(void)
 
 	ivinfo_init(ivrs_base);
 
-	max_vasize = FIELD_GET(IOMMU_IVINFO_VASIZE, amd_iommu_ivinfo);
-	if (!max_vasize)
-		max_vasize = 64;
-
 	amd_iommu_target_ivhd_type = get_highest_supported_ivhd_type(ivrs_base);
 	DUMP_printk("Using IVHD type %#x\n", amd_iommu_target_ivhd_type);
 
@@ -3377,42 +3418,7 @@ static int __init early_amd_iommu_init(void)
 	if (ret)
 		goto out;
 
-	/* 5 level guest page table */
-	if (cpu_feature_enabled(X86_FEATURE_LA57) &&
-	    FIELD_GET(FEATURE_GATS, amd_iommu_efr) == GUEST_PGTABLE_5_LEVEL)
-		amd_iommu_gpt_level = PAGE_MODE_5_LEVEL;
-
-	efr_hats = FIELD_GET(FEATURE_HATS, amd_iommu_efr);
-	if (efr_hats != 0x3) {
-		/*
-		 * efr[HATS] bits specify the maximum host translation level
-		 * supported, with LEVEL 4 being initial max level.
-		 */
-		amd_iommu_hpt_vasize = min_t(unsigned int, max_vasize,
-					 (efr_hats + PAGE_MODE_4_LEVEL - 1) * 9 + 21);
-	} else {
-		pr_warn_once(FW_BUG "Disable host address translation due to invalid translation level (%#x).\n",
-			     efr_hats);
-		amd_iommu_hatdis = true;
-	}
-
-	if (amd_iommu_pgtable == PD_MODE_V2) {
-		if (!amd_iommu_v2_pgtbl_supported()) {
-			pr_warn("Cannot enable v2 page table for DMA-API. Fallback to v1.\n");
-			amd_iommu_pgtable = PD_MODE_V1;
-		}
-	}
-
-	if (amd_iommu_hatdis) {
-		/*
-		 * Host (v1) page table is not available. Attempt to use
-		 * Guest (v2) page table.
-		 */
-		if (amd_iommu_v2_pgtbl_supported())
-			amd_iommu_pgtable = PD_MODE_V2;
-		else
-			amd_iommu_pgtable = PD_MODE_NONE;
-	}
+	init_pgtable_params();
 
 	/* Disable any previously enabled IOMMUs */
 	if (!is_kdump_kernel())
-- 
2.31.1

