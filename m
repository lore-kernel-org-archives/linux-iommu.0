Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.37
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378417;
	b=TSlYrt/Jp0FBRdZ/g4kQrrSoevJ3Vk6h0tzh6Oos4+5Gi6a0gMTMDes3Y1yjZuFFOofn
	 SZIalGrR+lrlvNBB3aZvFaezAb2C6SMr4ECXKY4YTpNbb9PDnilEcFfDAEOtuW7+3LzOB
	 FUNGo2cQgNI0JRhECHQs4zWvPLVBBU4CzZ7cVYYuKD9ECgFB3KFlpLUtw1hyGsxuOA6/j
	 J0QAiPN+Mvy5cshij6JofQ/We7waItej8NIq6dxre+fwVBZs4tbJD3FspY68J6MDASp6f
	 IbHFS1L01wPVv2P4fSGZ7zan+vLbrF5EDuqUgndaoAWqjIqycPdvDhOs9Pj2yVFonvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378417;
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
	bh=WI1YdOb6hu00ieHJPq0bW556eAWGpWNz9ziAliAym5A=;
	b=UEs+It3QV5nA79oxp7myPtqqj96pflLiZHYwZ0DjIkhsCyxw04pOeLsEU0Sr57XG17nC
	 7xNSquJOepqdhtbjFZEGvItuc7xeBMSBvcecO/Xy7HMR8JTJ9nkEqnP8hr47AdhdKkPhf
	 ftTo5A1g7O8ndLNnHytyp6nPRMXyi0/NWmtpTRRxb3GjZBYXkWIxy9xnH9t3T2FnV0neD
	 BWOe9h7bwV2QxRTno8zPlxBEI0HYARsoZBCmCwq6DauRCEKqBImVwXBc+c6JyNJUq8coG
	 /ITHGr102LRqUcJrFLLkG4GpMV32bgor9j5eBnzIEL/D8C2beKkhCY1/hNecLO0S59Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F4TehxY0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.37
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010037.outbound.protection.outlook.com [52.101.201.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BBA2606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BBA2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=F4TehxY0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y3S31TPLzN1mNtweANTtIWOnAh7vkSnT8uG0QenHzzA5btNoyzTAuMRf0j7AzzPwKeSjFWCWCiFeZzVRszx10ZPRVnLxaX009C9XkvDtll+0vkoZykexV19lI6Egqm1rFjngUGUriS8VpBaxv19XFFpsQ+Qou1/d0urmnRGrKcS4A5253gsohM5JF0HkzYV/lpyqndRE7KUD7sLACOaLoJQWpog/5DI1xUew8/1w0W3V2D4d+P8xvEUOWmDFJKpbg9HvRgbsutFLKb3G1r+R/y2xazBoH8WmOb1Dgcf7lsj7zXIpeDebKnJHMB79jSiiWlA3ts6rsI6MrVxsu+X/Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WI1YdOb6hu00ieHJPq0bW556eAWGpWNz9ziAliAym5A=;
 b=NDezFvs3WbVzxx2zlGeFTgwkbxbcnO5Qi+4TiVr7qk2WCUWm/zizWPCWY94A+tn6S42uHe/JXAJS6hTrIV6krqd1OWOAvhY3j/aICIyefD+KM5llcTZlkQke5Zb72xwF4JBowWKVlyxxa6YBWtbd6jo1cNvAXBdjc62rnXzZOjdckvmN5M0DVShTlFXqbwlVL3Pw9Row2bNrKvh0qrta31rrRCHD9KZz+7q2yQRwUl1PMPkhNB+EpnrP/oOeD68K5Mz8QsQHV/d78CpXihT98EWrcZzRcxBzkJwy21W8wt6U1NbPP358NJTDbj62B5WFBhxfoM7U+6vpeKJAYXvdbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WI1YdOb6hu00ieHJPq0bW556eAWGpWNz9ziAliAym5A=;
 b=F4TehxY0IoyCubzDFVovEwslcbl6+4lNzLMChp4/rdk5bIegbNU1I0JCfC37in0rdMb9k6ZihMP+OH/Z8YNDDSnp6K1X1y7ZzGEA7nCE4lgnrHgEh0bgetV92DU84lWMh3DB3o7d650aS9DgxlA58ZUrTQ/wU2SpVMYQ9eyFUIQ=
Received: from CH0PR03CA0282.namprd03.prod.outlook.com (2603:10b6:610:e6::17)
 by DS0PR12MB8501.namprd12.prod.outlook.com (2603:10b6:8:15d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:00:10 +0000
Received: from CH2PEPF00016D47.namprd02.prod.outlook.com
 (2603:10b6:610:e6:cafe::2e) by CH0PR03CA0282.outlook.office365.com
 (2603:10b6:610:e6::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:00:10 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D47.mail.protection.outlook.com (10.167.244.116) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:00:10 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:00:09 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 14/38] iommu/amd: Identify a DTE entry by its DeviceID
Date: Fri, 4 Dec 2026 09:56:12 +0000
Message-ID: <20261204095636.335222-15-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D47:EE_|DS0PR12MB8501:EE_
X-MS-Office365-Filtering-Correlation-Id: a17a0e31-c007-4266-dce9-08df51ed6248
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|23010399003|376014|1800799024|11063799006|5023799004|6133799003|261009223027099003|22082099003|10067099003|56012099006|261026121527099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261021123027099003|261022105027099003|261022075727099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	f6ZXmAG0F3iLKvgn/A2jcgBDWwbhPWf6HJBrRmqe1b9SIikebgNZ8CqL+yIe3misliFp1QZkhF4P+/A2yJgaes9IY9Y1eaaqvM/bydkPgw3mhjdS56HlmC6vK7NwhWSyMKDA498wUOuOHnPLShGLxSxQjEov8jVb6gAXD+pfgsYLIj5j6mFh+BnuOPRzelK3o01FI8JD1X2h/eh8Bb59F36Xk4uTe14LHxecDbEdE4ATgEVUSbj5YbHZj7HxyCS3iPFDP+dtgXjWWmR9KdOrhORmG1Kf29ip76SN2tuNZq2W0KgkrvVBdpIcA2gfUFubAogSzUsmAO9xNwpdq8doyEPpWJPnX9IAhu8kImWE/MPfRWc9n79j+DbG4HOckjL94fr0cw0j/pFBVg4M03QJH9VNzs2cX2cNeolZfm30vkFjW/L8MXhVDtc4liXltMlIN/lAIGru/HasodyYCHmKRUDCWNY3oT1GrQ+SHXn9hItgnW/DSij7g1oq9B440jClXYsujcj8xwHpIklnyAzoI+gFCNtzDBOJ36jHnKaJnonidjvDN2ify9kZ7fBjlLqqfitw8iCmBO4lf6bTtHRQI+avQcy5jQR2Jm0Z185wS1dxfIDGjlGGV/Icft50sVuVXJriibcYbDvTlzT2lnLOO5gmye9oG51YmVANjLOs7QPe/xnua3BH6GU9CsWTG5/2NjFt3O+umMPZL8wUTT8mbg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(23010399003)(376014)(1800799024)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261022075727099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	19FAHxVzQ6xMoSTvLSQ/7qIB8njBdqth/vO9TufWUqieUG/dzSP4n0xcAd1GxZoi6iR7dWoUQM/cnVgUYAGxMm+T81noebZ/DrQf/m8CyxGCA+30/4U4lfVR5/J4LOBqhWMZZ1VX9NJDDkCyo4BZ2avRc4MfjsYae22811xjNCyv/lb5UTbW9plJCEn6n7rmLrR1CfwuyJ1F4klJSUuI11ZDQpUhNTlHEive+9PbxcHH0rRrEiPkm+I1Uv8/zWtPPxHw8W4fw/yPu3wjJEGd2uqP4VY+dpCodvsBWmTwzJTJfHSrdxDqORwqqA9bBO4SxMjStatb7ergU9mTTH7VDKFAsn22jmx2GKeWG63DqJ6BAZGtCApPoB7rxb87N4sYpC5rhSKZK6ntGzm54PXzqZBY6x2ZdF7wI2NG5TAUbC8oc+zD20MeuydyXIRb6HUz
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:00:10.7625
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: a17a0e31-c007-4266-dce9-08df51ed6248
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D47.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8501

The DTE accessors update_dte256() and get_dte256() take a struct
iommu_dev_data pointer purely to read ->devid when indexing into the
device table. Now that the DTE lock lives in the per-PCI-segment
structure rather than in iommu_dev_data, nothing in these helpers
needs the dev_data object itself.

A DTE entry is fundamentally identified by its DeviceID, so pass
the DeviceID directly instead of an iommu_dev_data. This removes the
artificial requirement for callers to construct or look up a dev_data
object just to program or read a DTE slot. ex, dump_dte_entry()
no longer has to call find_dev_data() before dumping an entry.

Cc: Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 31 +++++++++++++++----------------
 1 file changed, 15 insertions(+), 16 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index ce2e36dbc962..4c88c4aa2d24 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -145,12 +145,12 @@ static void write_dte_lower128(struct dev_table_entry *ptr, struct dev_table_ent
  * This function is used only by code, which updates DMA translation part of the DTE.
  * So, only consider control bits related to DMA when updating the entry.
  */
-static void update_dte256(struct amd_iommu *iommu, struct iommu_dev_data *dev_data,
+static void update_dte256(struct amd_iommu *iommu, u16 devid,
 			  struct dev_table_entry *new)
 {
 	unsigned long flags;
 	struct dev_table_entry *dev_table = get_dev_table(iommu);
-	struct dev_table_entry *ptr = &dev_table[dev_data->devid];
+	struct dev_table_entry *ptr = &dev_table[devid];
 
 	spin_lock_irqsave(&iommu->pci_seg->dte_lock, flags);
 
@@ -158,12 +158,12 @@ static void update_dte256(struct amd_iommu *iommu, struct iommu_dev_data *dev_da
 		/* Existing DTE is not valid. */
 		write_dte_upper128(ptr, new);
 		write_dte_lower128(ptr, new);
-		iommu_flush_dte_sync(iommu, dev_data->devid);
+		iommu_flush_dte_sync(iommu, devid);
 	} else if (!(new->data[0] & DTE_FLAG_V)) {
 		/* Existing DTE is valid. New DTE is not valid.  */
 		write_dte_lower128(ptr, new);
 		write_dte_upper128(ptr, new);
-		iommu_flush_dte_sync(iommu, dev_data->devid);
+		iommu_flush_dte_sync(iommu, devid);
 	} else if (!FIELD_GET(DTE_FLAG_GV, ptr->data[0])) {
 		/*
 		 * Both DTEs are valid.
@@ -171,7 +171,7 @@ static void update_dte256(struct amd_iommu *iommu, struct iommu_dev_data *dev_da
 		 */
 		write_dte_upper128(ptr, new);
 		write_dte_lower128(ptr, new);
-		iommu_flush_dte_sync(iommu, dev_data->devid);
+		iommu_flush_dte_sync(iommu, devid);
 	} else if (!FIELD_GET(DTE_FLAG_GV, new->data[0])) {
 		/*
 		 * Both DTEs are valid.
@@ -180,7 +180,7 @@ static void update_dte256(struct amd_iommu *iommu, struct iommu_dev_data *dev_da
 		 */
 		write_dte_lower128(ptr, new);
 		write_dte_upper128(ptr, new);
-		iommu_flush_dte_sync(iommu, dev_data->devid);
+		iommu_flush_dte_sync(iommu, devid);
 	} else if (FIELD_GET(DTE_GPT_LEVEL_MASK, ptr->data[2]) !=
 		   FIELD_GET(DTE_GPT_LEVEL_MASK, new->data[2])) {
 		/*
@@ -193,12 +193,12 @@ static void update_dte256(struct amd_iommu *iommu, struct iommu_dev_data *dev_da
 
 		/* First disable DTE */
 		write_dte_lower128(ptr, &clear);
-		iommu_flush_dte_sync(iommu, dev_data->devid);
+		iommu_flush_dte_sync(iommu, devid);
 
 		/* Then update DTE */
 		write_dte_upper128(ptr, new);
 		write_dte_lower128(ptr, new);
-		iommu_flush_dte_sync(iommu, dev_data->devid);
+		iommu_flush_dte_sync(iommu, devid);
 	} else {
 		/*
 		 * Both DTEs are valid and have guest page table,
@@ -215,20 +215,20 @@ void amd_iommu_update_dte(struct amd_iommu *iommu,
 			     struct iommu_dev_data *dev_data,
 			     struct dev_table_entry *new)
 {
-	update_dte256(iommu, dev_data, new);
+	update_dte256(iommu, dev_data->devid, new);
 	clone_aliases(iommu, dev_data->dev);
 	device_flush_dte(dev_data);
 	iommu_completion_wait(iommu);
 }
 
-static void get_dte256(struct amd_iommu *iommu, struct iommu_dev_data *dev_data,
-		      struct dev_table_entry *dte)
+static void get_dte256(struct amd_iommu *iommu, u16 devid,
+		       struct dev_table_entry *dte)
 {
 	unsigned long flags;
 	struct dev_table_entry *ptr;
 	struct dev_table_entry *dev_table = get_dev_table(iommu);
 
-	ptr = &dev_table[dev_data->devid];
+	ptr = &dev_table[devid];
 
 	spin_lock_irqsave(&iommu->pci_seg->dte_lock, flags);
 	dte->data128[0] = ptr->data128[0];
@@ -431,7 +431,7 @@ static int clone_alias(struct pci_dev *pdev_origin, u16 alias, void *data)
 		ret = -EINVAL;
 		goto out;
 	}
-	get_dte256(iommu, dev_data, &new);
+	get_dte256(iommu, dev_data->devid, &new);
 
 	/* Setup alias */
 	alias_data = find_dev_data(iommu, alias);
@@ -440,7 +440,7 @@ static int clone_alias(struct pci_dev *pdev_origin, u16 alias, void *data)
 		ret = -EINVAL;
 		goto out;
 	}
-	update_dte256(iommu, alias_data, &new);
+	update_dte256(iommu, alias_data->devid, &new);
 
 	amd_iommu_set_rlookup_table(iommu, alias);
 out:
@@ -749,9 +749,8 @@ static void dump_dte_entry(struct amd_iommu *iommu, u16 devid)
 {
 	int i;
 	struct dev_table_entry dte;
-	struct iommu_dev_data *dev_data = find_dev_data(iommu, devid);
 
-	get_dte256(iommu, dev_data, &dte);
+	get_dte256(iommu, devid, &dte);
 
 	for (i = 0; i < 4; ++i)
 		pr_err("DTE[%d]: %016llx\n", i, dte.data[i]);
-- 
2.31.1

