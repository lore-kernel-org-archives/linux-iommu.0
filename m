Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378762;
	b=nfMKsSK7D7V3EpKKBpsGCSTmCENlY89vBMxrd40gmWg78gljS4E8S3qN/VjqRKuNlBzJ
	 E8sjofZBvi+/5HLDicSBLFvJ8vCoiCb3JktdnyplwJr8gnYrZG+bkZhRTLH7crOOiEwkB
	 AN4OPtgdVbR7zBY5b7QTZOL/lbcQqKICWW/upKQpBBqs0YSUJP4HoSA2f8WgQ9xF+ynPv
	 f40vtGeH/LrWAXTKYUo6XdHQ6l6Ys0DDiG9fKDCPWxyPb9hJlhPa1dUzNnmENQC0icShQ
	 mM3bMNo5zna5iy899pfQHpRaf2oBWPAryyf1Uq8P8TyBzszHWtoG9AhgCLX2xeeRtdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378762;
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
	bh=pkT1rmepu7p0nNPIFua+63RrqTC39zloYZLDN+ETz4k=;
	b=gigmFWesi+c4TCp89VFwQBOX1WxUwQxRjexNnEbvHyzm1goE24lQpFuSnlmzgJ01VJgk
	 AhkGRcehmK8hjNuR6LNgjpbuVYv4GYB+r0M50iwfHy23jI6OUk4ep41FHKHPuU1wLOzWd
	 IyuBZ9BN51fL5dU2F1pNFBOnbE1yDz3WIsytI6t1V91LiFrMkDqosTKzboOlD3Yfkj15L
	 wT56NMmWqDoAFSNoMVKfw6q3bzNNXHCUMrfKSQAH290xN5RjBFAATXS+0QL32aHO9hzwc
	 lVHMS4SquolVKN51NDEwVZDsu1vZQI+qEZ7TChRBUIGgYspX7Wm8yxCDxO9CBD7uamQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C8mkGOMJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.27
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012027.outbound.protection.outlook.com [52.101.53.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A99606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A99606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=C8mkGOMJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HXTkvpIe4stUWFfl4I88CPny/ljHtTS29ttPGwGND0tj8daACY+WCoaeVqPV2qryIFeitFGMqJ4sqPKhki0mEFEJKahI+wOs9zMcjmdJCvotOHQbX8UyT7E7MJ04SRzMPAqlGA0kg+eS61qEP7tuMPMF1oELDg9Sy8gDXR2OVOCTsSJGuvYRMFBp0Ujx1OrQ6kMV8qHx3qA8LGi/GXgOoNnGkaEmoEro2UlLA41xGgsawezYnvFwFOqyrhvlJOd6VOOHsJD6g8UlPUhAvNiMtJqbcAkvbO3Nxp0lIzV7UMF74/rN+t3L/fZDsFbyMTtUlIxs+6ohq9VtnIV5x55VWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pkT1rmepu7p0nNPIFua+63RrqTC39zloYZLDN+ETz4k=;
 b=fbmD4ZAX3ObANEv4LkoLm9Y7AKV4ac12IVd5Dg/tkVuvFX+c2IttDa2fSukYj/JfqUN6KdGLjaN259ZKMZTY0GdPv70xkIRU3flCdwZMnoaBOlcPDM/EiyY+vSPgHIfceagbPuZxIcO6sokmxVSRsYxfQBGVrcgB548NcPKbZQbfhLhcCyTh7kcRhJDoNtIaB0B1/nq6TRUuDBxsfM4lVK03Apv+cNEH3CksbxloX2FKldzKzHIRfju/NKlOr6/vjqbfKhcCvGnhAm+DBAoOwXmVKFjUtx6uA+eJXnaIz+wHbHWC/r0UA9/tejY94+J2EqHYel/Qy0PXYfu3CFzDOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pkT1rmepu7p0nNPIFua+63RrqTC39zloYZLDN+ETz4k=;
 b=C8mkGOMJ7H1myuiEE0pOEW8LQeOTfvqeFvq88krxFEpJFYoRTS2fyqPU8X/9n7EWl9js+vm7t4kP9o3HmnxdqdhbyT3JZsyKqbeN3UpClKt+V4mKAOisIFcXDWKYGBk/YZymZaE1Fp6QxWiIO7ZIdDbsDZXi7gpd0bhHqJUE1X8=
Received: from PH5P222CA0002.NAMP222.PROD.OUTLOOK.COM (2603:10b6:510:34b::9)
 by BL3PR12MB6476.namprd12.prod.outlook.com (2603:10b6:208:3bc::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:05:56 +0000
Received: from SJ5PEPF000001CA.namprd05.prod.outlook.com
 (2603:10b6:510:34b:cafe::c) by PH5P222CA0002.outlook.office365.com
 (2603:10b6:510:34b::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:05:56 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CA.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:05:55 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:05:54 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 34/38] iommu/amd: Allocate the GCR3 table from the device
Date: Fri, 4 Dec 2026 09:56:32 +0000
Message-ID: <20261204095636.335222-35-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CA:EE_|BL3PR12MB6476:EE_
X-MS-Office365-Filtering-Correlation-Id: 0218c49a-4f2c-4c65-dd45-08df51ee2ffb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|376014|10067099003|56012099006|261022105027099003|261021121427099003|261022075727099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261102123227099003|261009223027099003|22082099003|18002099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	Q1xTDhdwybL02ojufF2O7t63Bta5x1WkT0YBWP97810qRpO25TUCYRYVTCO9xrSE/sS6TFn7BEqN2t1AnmELjjrbr7mup047NFWlVgg/3xoX/MG1+4TYlQsrrnJu8iAYIs6OyYhgekidsd+gbvPDVcYbv+OaH361KpTpI+yaNoXdf484Y9IKydHwrg8mxbuVJ4VgLP96cfO4cfbRGfryUoRHfC0FiM2aJ7dS0xXlIcLGg66cFI+gDHJyzQmb+mNzoCXa1W12VsUdoFhovYoV2Ow5HgdFNXD4rhAEM8rObt5W+pkzjpXM8KjgMku2rY42RBxfQaBj00xRrLVXeYVLaObcHANLkcCWED5T3hszVTjIh5ANzviK7HR2epsYZn0KvVOdkiSROI/Vd5dPL9yRTZm0kfhQbmm72PKc7ERtw8ZkwaMRoldH7T6V0e1D7uCy8ZqjRnTG7ZfAjBGUV0u9xRAMdDbO0TCUUBbOVtLnivuyhenZBOPlLeJJaV0vsHASzJC/SBKyYMOQztxFzHqAXzuXUv6uSmGIUQEiLv8fe1IDpNRv/gc4UZ+NIoqt1qz3MtIqHqBTxP4STrxCnjkS2vNN3YAWetIXLwBcC2vzWY1/WHYryGVMz2x0doySIE7VIgoSddhZvITjr0EsyOB1/IubbnRs3l0TOWtNh8dXwKi8JU0wajL7kYKIPFITiEyrEHYT8oW2aTWy9QetyTADqg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(376014)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261022075727099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	zvPjSkrpu8Jjz72bT/VdyjOXn3CvGo44DbnXhNtLrlP0A1jKc78mfcYatyEhQOBn0SUEHfftHDqPoD/f5ZvwlGro50Mb+qsbmsiHCHGEAfFv5oMGIc/vxEwRDHCbmPLTgKgga3Br9YI4wCjFeyMf49FCm5hwscZiLxrXu/gqU3RFyTIBZEn09r/u1fSBYI8j6fR74C0rA7oIs1FwwIHQBsHTGHWyB9BAaw3fPNSK9yRtXKCotyP0hmSM5YSagHIfZ1dPfmltcQwIC9WqKEfIuCydw3rc30R1TGxZmHfBJmDf8pMjhqhSirKBrbpCfsafZ/g5rQ+RcQz48chGRgfi/TxITYp1LGftjfOP/lbkgk57A8bTZgE0ZUM1oUBivtOfRHFWNHV77dG2wnyrh0g+JnrFy5M216Xh3T4ijJ/qG7gLf7v0p/UFbP96ip62GotT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:05:55.7962
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0218c49a-4f2c-4c65-dd45-08df51ee2ffb
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR12MB6476

setup_gcr3_table() conflated allocating the per-device GCR3 table with
programming the v2 RID GCR3[0] entry. Because the table can outlive the
RID domain, split the two and change where the table is allocated based
on the device's PASID capability:

 - PASID-capable device: the GCR3 table is allocated once in
   amd_iommu_probe_device() and kept for the lifetime of the device. It
   is freed only in amd_iommu_release_device(), after the DTE has been
   cleared.

 - Non-PASID device with a v2 page-table domain: the table is allocated
   on demand in attach_device() and freed in detach_device() when the
   domain is detached.

With allocation handled per the above, attach_device() only programs
GCR3[0] (via set_default_gcr3_entry()) for a v2 domain. detach_device()
clears GCR3[0] (via clear_default_gcr3_entry()) for a v2 domain and, for a
non-PASID device, frees the table there. set_dte_entry() installs the GCR3
table in the DTE only for an SVA-capable domain.

Rename the helpers accordingly: setup_gcr3_table() becomes
alloc_gcr3_table(), and init_gcr3_table()/destroy_gcr3_table() are
replaced by the narrower set_default_gcr3_entry()/clear_default_gcr3_entry().

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 109 +++++++++++++++++++++-----------------
 1 file changed, 59 insertions(+), 50 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index e2a22ef3a1dd..d2f31a29a704 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1959,11 +1959,14 @@ static int get_gcr3_levels(int pasids)
 	return levels ? (DIV_ROUND_UP(levels, 9) - 1) : levels;
 }
 
-static int setup_gcr3_table(struct gcr3_tbl_info *gcr3_info,
-			    struct amd_iommu *iommu, int pasids)
+static int alloc_gcr3_table(struct iommu_dev_data *dev_data,
+			    struct amd_iommu *iommu)
 {
+	struct gcr3_tbl_info *gcr3_info = &dev_data->gcr3_info;
+	int pasids = dev_data->max_pasids > 0 ? dev_data->max_pasids : 1;
 	int levels = get_gcr3_levels(pasids);
-	int nid = iommu ? dev_to_node(&iommu->dev->dev) : NUMA_NO_NODE;
+	int nid = iommu && iommu->dev ? dev_to_node(&iommu->dev->dev) :
+					NUMA_NO_NODE;
 	int domid;
 
 	if (gcr3_info->gcr3_tbl)
@@ -1981,6 +1984,7 @@ static int setup_gcr3_table(struct gcr3_tbl_info *gcr3_info,
 	gcr3_info->gcr3_tbl = iommu_alloc_pages_node_sz(nid, GFP_ATOMIC, SZ_4K);
 	if (gcr3_info->gcr3_tbl == NULL) {
 		amd_iommu_pdom_id_free(domid);
+		gcr3_info->domid = 0;
 		return -ENOMEM;
 	}
 
@@ -2172,7 +2176,12 @@ static void set_dte_entry(struct amd_iommu *iommu,
 	amd_iommu_make_clear_dte(dev_data, &new);
 
 	old_domid = READ_ONCE(dte->data[1]) & DTE_DOMID_MASK;
-	if (gcr3_info->gcr3_tbl)
+	/*
+	 * Update GCR3 related info if device is attached to PASID
+	 * capable domain
+	 */
+	if (pdom_is_sva_capable(domain) && gcr3_info->gcr3_tbl &&
+	    !(dev_data->perfopt && pdom_is_in_pt_mode(domain)))
 		set_dte_gcr3_table(dev_data, &new);
 	else if (domain->domain.type == IOMMU_DOMAIN_IDENTITY)
 		set_dte_passthrough(dev_data, domain, &new);
@@ -2216,58 +2225,27 @@ static void dev_update_dte(struct iommu_dev_data *dev_data, bool set)
 		clear_dte_entry(iommu, dev_data);
 }
 
-/*
- * If domain is SVA capable then initialize GCR3 table. Also if domain is
- * in v2 page table mode then update GCR3[0].
- */
-static int init_gcr3_table(struct iommu_dev_data *dev_data,
-			   struct protection_domain *pdom)
+/* Program GCR3[0], the RID page table. Only a v2 domain has one. */
+static int set_default_gcr3_entry(struct iommu_dev_data *dev_data,
+				  struct protection_domain *pdom)
 {
-	struct amd_iommu *iommu = get_amd_iommu_from_dev_data(dev_data);
-	int max_pasids = dev_data->max_pasids;
 	struct pt_iommu_x86_64_hw_info pt_info;
-	int ret = 0;
-
-	 /*
-	  * If domain is in pt mode then setup GCR3 table only if device
-	  * is PASID capable
-	  */
-	if (pdom_is_in_pt_mode(pdom) && !pdev_pasid_supported(dev_data))
-		return ret;
 
-	/*
-	 * By default, setup GCR3 table to support MAX PASIDs
-	 * supported by the device/IOMMU.
-	 */
-	ret = setup_gcr3_table(&dev_data->gcr3_info, iommu,
-			       max_pasids > 0 ?  max_pasids : 1);
-	if (ret)
-		return ret;
-
-	/* Setup GCR3[0] only if domain is setup with v2 page table mode */
 	if (!pdom_is_v2_pgtbl_mode(pdom))
-		return ret;
+		return 0;
 
 	pt_iommu_x86_64_hw_info(&pdom->amdv2, &pt_info);
-	ret = update_gcr3(dev_data, 0, __sme_set(pt_info.gcr3_pt), true);
-	if (ret)
-		free_gcr3_table(&dev_data->gcr3_info);
-
-	return ret;
+	return update_gcr3(dev_data, 0, __sme_set(pt_info.gcr3_pt), true);
 }
 
-static void destroy_gcr3_table(struct iommu_dev_data *dev_data,
-			       struct protection_domain *pdom)
+static void clear_default_gcr3_entry(struct iommu_dev_data *dev_data)
 {
 	struct gcr3_tbl_info *gcr3_info = &dev_data->gcr3_info;
 
-	if (pdom_is_v2_pgtbl_mode(pdom))
-		update_gcr3(dev_data, 0, 0, false);
-
-	if (gcr3_info->gcr3_tbl == NULL || gcr3_info->pasid_cnt)
+	if (gcr3_info->gcr3_tbl == NULL)
 		return;
 
-	free_gcr3_table(gcr3_info);
+	update_gcr3(dev_data, 0, 0, false);
 }
 
 static int pdom_attach_iommu(struct amd_iommu *iommu,
@@ -2358,9 +2336,18 @@ static int attach_device(struct device *dev,
 	if (dev_data->perfopt && pdom_is_in_pt_mode(domain))
 		goto skip_caps;
 
-	/* Setup GCR3 table */
-	if (pdom_is_sva_capable(domain)) {
-		ret = init_gcr3_table(dev_data, domain);
+	/*
+	 * A PASID-capable device already owns a table from probe. A paging
+	 * domain with v2 page table without PASID allocates one here.
+	 */
+	if (pdom_is_v2_pgtbl_mode(domain)) {
+		ret = alloc_gcr3_table(dev_data, iommu);
+		if (ret) {
+			pdom_detach_iommu(iommu, domain);
+			goto out;
+		}
+
+		ret = set_default_gcr3_entry(dev_data, domain);
 		if (ret) {
 			pdom_detach_iommu(iommu, domain);
 			goto out;
@@ -2440,9 +2427,17 @@ static void detach_device(struct device *dev)
 	list_del(&dev_data->list);
 	spin_unlock_irqrestore(&domain->lock, flags);
 
-	/* Clear GCR3 table */
-	if (pdom_is_sva_capable(domain))
-		destroy_gcr3_table(dev_data, domain);
+	/*
+	 * GCR3[0] belongs to the paging domain w/ v2 page table.
+	 * A device without PASID has no other entries, so the
+	 * table is freed with that domain.
+	 */
+	if (pdom_is_v2_pgtbl_mode(domain)) {
+		clear_default_gcr3_entry(dev_data);
+
+		if (!pdev_pasid_supported(dev_data))
+			free_gcr3_table(&dev_data->gcr3_info);
+	}
 
 	/* Update data structures */
 	dev_data->domain = NULL;
@@ -2537,6 +2532,17 @@ static struct iommu_device *amd_iommu_probe_device(struct device *dev)
 		return ERR_PTR(-ENODEV);
 	}
 
+	/*
+	 * PASID-capable devices own a GCR3 table for the life of the device.
+	 * A paging domain with v2 page table without PASID allocates one
+	 * later, from attach_device().
+	 */
+	if (pdev_pasid_supported(dev_data)) {
+		ret = alloc_gcr3_table(dev_data, iommu);
+		if (ret)
+			return ERR_PTR(ret);
+	}
+
 	return iommu_dev;
 }
 
@@ -2552,7 +2558,10 @@ static void amd_iommu_release_device(struct device *dev)
 	if (dev_data->domain)
 		return;
 
-	destroy_gcr3_table(dev_data, NULL);
+	WARN_ON(dev_data->gcr3_info.pasid_cnt);
+
+	if (dev_data->gcr3_info.gcr3_tbl)
+		free_gcr3_table(&dev_data->gcr3_info);
 }
 
 static struct iommu_group *amd_iommu_device_group(struct device *dev)
-- 
2.31.1

