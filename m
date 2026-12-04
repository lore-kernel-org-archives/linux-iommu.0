Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378704;
	b=i47lS6s2jHR5VTR24NTzsbxp4U7RTbsQT0EKmqA0oecIXdTjvP1mBaPLzx9JN1vtBuxJ
	 vHTvKGBoD9oP9zSOik9yrxJqYsdOSTycxV01ITyHbLke24eu1xCGCKCH+7BXMvZjdfbJB
	 qq4Ps9HGSelQbOwNbGX7TO4QT+A1YH1mKb7Un+M1WB6J0zgfJim7gMRMttt8i6yWLHIiK
	 bTGsPE9S66Ikzy+XkF/lRcb6mrmXafmZ4DjE+3cF3i5OkT4p0AFlC60ZG+ACwStgeOzC/
	 9oT3ogyRNEqcN/ff+g6/5c+HWMZIjf3CTT/+3JRDeFOCDF5mPcW6xeDyh+90elDYPVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378704;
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
	bh=kYMDtQzTerWEy4NCYXgTRosbIfOuYVxXSRIpd7Fx1/o=;
	b=GMmokkFpq8PBJBM0hknevi6oo1EIUpS6cCnrqyJyTBAjHZWDz1Je8qNVEtcEkJ4hp6Mj
	 /PKyBOlY0P8sB5GDbUj65TLAISwjQRZGpOzhGsHbdMBUjqWs1OpbArjV93cRdmpSwNIOT
	 nD1UZeRS5kN5cF+Kdb8WjVRi2g857VUOuFfrh/4CRe0qoDlouI6o4V9od2kFz2g872VER
	 QsPGjn9rzHHT8CecxXFnBv/ksR7fmN5LFg/TQ6S2CcmfS0AvnJNgWiqtZAT4VvTnkWHHM
	 zafAJlUt6Jg28/sKyFdu710mYyNH65Ko5Seb8Yv/S8qICFNSJfk9uHzP6HCusGHYTWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e+DNkE9j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.0
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013000.outbound.protection.outlook.com [40.93.196.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB588606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:05:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB588606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=e+DNkE9j
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YR/qQtkT7vy4Fo7oYLLdrsOLEqZwqNN3DLBA/sX4S0c/3gzxDINXpWsG/7kjoCTepnmXYEw9arCsLvBRBSyRW76WHLEx8YpATYpQrWmfjD0wOfaSiUXBosO3u6bE91LkmEHS2PMLjfWh4AqLOeRCho75pGkeduddPD8nacoBBMuCXd2EkbpHWSlduwGF/30i6LIWcPLLXq3/MR6VmJP+2FQppR+KjzcJktMNYf80T19e37edgtZWcjbmljvye/szJR7hw5vRixmBw/xyvyi6TtEKELlRNWT1iQJBpgEfzUzUTT/Z1//b8S3+YFToVV5jygMUGpdVFajp8f5sCV86oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kYMDtQzTerWEy4NCYXgTRosbIfOuYVxXSRIpd7Fx1/o=;
 b=U5nvuPrgBKKx3AKLFXJNsCuloSm2KOu3qYJrUYcUNVQiKUyluz4nhVkNiKxAdjeDZ3KrQxabgESLu+66ImTDLJmNhUMoZqtHCcsGi/ZY74rxLinDvHFl96KT7Qqc3w8NWGfSGD4Y1B2q9mvBIh9xTWVVEJTp++uq9or2jiPyAkoECUrNWAM8nQqdCwNWn1QCvXZBTXgH1OHtdwoU8OJEL4hiwbnRhyGjW5aImfqdJ8XrQD15UWY76wXQ5sP29QpIvNIl9nszdDXlPKx8kyLSbgoDLzV7N1q5I+NGdjiWrpk3AQqrz7ucjqn1zokx32mDOUn97D5X45a11rd9uCpdVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kYMDtQzTerWEy4NCYXgTRosbIfOuYVxXSRIpd7Fx1/o=;
 b=e+DNkE9j0TEsYB+WUr7MpmcG0TbT1edaMsjj6pkmzqYeO4X5nMgg9K/jbsCvt7Q3utiKHkYxfmw4I6iBxHd+i4pgQHpf65CI3we5xWxOk2ecu2TS5gX3Zio7G8EUALVq8anbJRWRWIJpc1mwUBViFS/BZsiJQlvh0mSVGv3xVhI=
Received: from MW4PR04CA0094.namprd04.prod.outlook.com (2603:10b6:303:83::9)
 by CH3PR12MB8545.namprd12.prod.outlook.com (2603:10b6:610:163::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:04:59 +0000
Received: from SJ5PEPF000001CD.namprd05.prod.outlook.com
 (2603:10b6:303:83:cafe::1) by MW4PR04CA0094.outlook.office365.com
 (2603:10b6:303:83::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:04:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CD.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:04:59 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:04:58 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 30/38] iommu/amd: Keep the GCR3 table while PASIDs are attached
Date: Fri, 4 Dec 2026 09:56:28 +0000
Message-ID: <20261204095636.335222-31-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CD:EE_|CH3PR12MB8545:EE_
X-MS-Office365-Filtering-Correlation-Id: a45b8ba5-1e99-47eb-2c95-08df51ee0e63
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|261026121527099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	Hbl9noqB69IHIVN3CuY/LsNvCC2detqXWcE0vNn52jWIOckH6gGvJWz4W0NwkPjq7AEmPev3VQ5WUnEAw1c9tQzLsQpa5+0VBCgFnmiwmk8YXe6KrtnazZUG8ltpmPmCydWPnrwXlSRXGMbbOBia3Tf456yRA/nkAl3kVvsee4JOvBI5fhbcbN3+z8ckWbSDfN5o65axa+q0jNhLaixCE8lPV1VM+ZWU2t43HEX9sgOl4RKMwHbPwuYUkduDoHpCAYpJvfCsGPmmn3i/uZAZfgrfIBL7e9+VmgQlrGZh2v/Wqq/IfG9tExWvMEC3d3XnVdYxnrG7xKzP0mZXmqbnAyMkduNF5yVfBLDkHz90pdQfO6n/lMpnecwpIYAuDXFJ+jGU6Lsl4BVspftaQSJN3ov+Rv7uri6WJ4o9DkpVyPgVBQk5HEt0Pr7+VtJbjR8nIDCfMxnbZ2XGIMvNHU6fie98oINXWDFljqRHERswj4f/NAHxQ1fxCIa5+4S/SDPpno+D91Mrhm33Y67wZGR5o7LHYtkHueQWw/8sZfyIpVOzw7LmXjXZRJ2vTN3gT+MRxWD1cIXMvwOh+j+PxHgkIexiDYFZOde3W4/TZ/kDxKNyhuAl2FWaQyZ0o7+lV8snMNQH4ePdovhr0DWC2skgIYKIFxWXQyMpM98WMMxrNkw1pS5N4sdumbPx6LyGPw3bAo6kTpXKojjtkGgK8lHLHw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261026121527099003)(261009223027099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	CpruT25hCerOHLyCRkJaapnMOAQaEgleT50zi7wZp0S3nu12UaLVwgLLIxR91WUMpMntQh2fZlbGOZWGONV9oTCxl5qfJkD5VCdCkHvnK+B02oe4DpTI99fSDEu3ZCXcN38ubOBdoTc5AeCA12q5VDOwP0a8zhhvSUrGQRHumlOOyh2swx1BNmWk+FBusotiuQqG6MvH+NujvQNkoFMnDyspkxRhInza1EKZWTNHiexYIxSUjSJsMKqmFTYDMtIW0x0+sOq9SPbWkJzCL+K/0XX3z/Vfp30D+umiakM922610qHVNzdPdWhIwqqq06uSjjq3B51V8zIC+KcJ9RLc9KBv9dIzqzR5dcz6F7lQ9V4vFnWitBFLMzeq7yaXM7VAZHfOGYuH28z5ZME4eV/0uKGcf9qL0yeEcX6spJjhfw0P3nC5n9dAI5qu77pwCJ5Z
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:04:59.4653
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a45b8ba5-1e99-47eb-2c95-08df51ee0e63
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8545

pci_dev_reset_iommu_prepare() attaches the blocked domain before clearing
the device's PASIDs. detach_device() frees the GCR3 table during that
transition, so a later amd_iommu_clear_gcr3() dereferences a NULL root.

Do not free the GCR3 table while it still has attached PASIDs. The RID
GCR3[0] entry is still cleared before detach, and setup_gcr3_table()
reuses the retained table on re-attach. Free it from
amd_iommu_release_device() instead, after the blocked-domain attach has
cleared the DTE.

Fixes: c9e8701132e6 ("iommu/amd: Setup GCR3 table in advance if domain is SVA capable")
Cc: stable@vger.kernel.org
Reported-by: Santosh Shukla <santosh.shukla@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 9b82fe5c56b1..e2a22ef3a1dd 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1966,12 +1966,12 @@ static int setup_gcr3_table(struct gcr3_tbl_info *gcr3_info,
 	int nid = iommu ? dev_to_node(&iommu->dev->dev) : NUMA_NO_NODE;
 	int domid;
 
+	if (gcr3_info->gcr3_tbl)
+		return 0;
+
 	if (levels > amd_iommu_max_glx_val)
 		return -EINVAL;
 
-	if (gcr3_info->gcr3_tbl)
-		return -EBUSY;
-
 	/* Allocate per device domain ID */
 	domid = amd_iommu_pdom_id_alloc();
 	if (domid <= 0)
@@ -2264,7 +2264,7 @@ static void destroy_gcr3_table(struct iommu_dev_data *dev_data,
 	if (pdom_is_v2_pgtbl_mode(pdom))
 		update_gcr3(dev_data, 0, 0, false);
 
-	if (gcr3_info->gcr3_tbl == NULL)
+	if (gcr3_info->gcr3_tbl == NULL || gcr3_info->pasid_cnt)
 		return;
 
 	free_gcr3_table(gcr3_info);
@@ -2540,6 +2540,21 @@ static struct iommu_device *amd_iommu_probe_device(struct device *dev)
 	return iommu_dev;
 }
 
+static void amd_iommu_release_device(struct device *dev)
+{
+	struct iommu_dev_data *dev_data = dev_iommu_priv_get(dev);
+
+	/*
+	 * A device that requires direct mappings is released to the identity
+	 * domain, whose DTE can still point at the GCR3 table. Keep the table
+	 * in that case; a later probe reuses it.
+	 */
+	if (dev_data->domain)
+		return;
+
+	destroy_gcr3_table(dev_data, NULL);
+}
+
 static struct iommu_group *amd_iommu_device_group(struct device *dev)
 {
 	if (dev_is_pci(dev))
@@ -3244,6 +3259,7 @@ const struct iommu_ops amd_iommu_ops = {
 	.domain_alloc_paging_flags = amd_iommu_domain_alloc_paging_flags,
 	.domain_alloc_sva = amd_iommu_domain_alloc_sva,
 	.probe_device = amd_iommu_probe_device,
+	.release_device = amd_iommu_release_device,
 	.device_group = amd_iommu_device_group,
 	.get_resv_regions = amd_iommu_get_resv_regions,
 	.is_attach_deferred = amd_iommu_is_attach_deferred,
-- 
2.31.1

