Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378663;
	b=NhREZHesnEibp3XDcutV+ctbDcK3N4yMbyGQCugGdtZjT5NHZzFjx/wx2yG2maPRDbSj
	 WFycyvkHJxooUFXVmiK1c+Pat/QI/OYby3sYfPwDYrB3Mq1uMlxrFzeRYtE22oezgGc43
	 eEnvQTJ/iSnC9AvPKY6X4ov/MH0o5GkHXp4ypuhEMv5u1+aBXGJtht/j42nSEbNbXrgwH
	 A6l8/lJtClP0rVKaOFhsyNm6lt7XyGva9JoWCwxBpMhcFiowgYuY2hfhEFSU3dPM+Q3CJ
	 /rJ19yYK4ahdFwu9Kar7g4hQS0jMuePjVGW+es1OuBDijqH/WJAxmG9Qec10JdL1fLw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378663;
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
	bh=+WVNcR9UNeFt3LEZWGk4LlrQf+IPvHk2NMxbTo9gAbE=;
	b=1L2a6HSd35CBSZY3zOdkMbWL7rGqxqqTr/N4KQ7gdNtdDcbHzpnwdhOeLC8GkKCReqVQ
	 JYYi1wnrcl/1chjZ9d2BYqn0ugYli1K8+xYjivya28Jf5f2BgQsIN7m5pxZAGXrSVQaJq
	 zUzduIqIoOj1lzuVPReJPERVJ01wjY1tnqhOcvlSyqywpZzUq2tyMKs7UrXaZMGZ6Ggom
	 py8jJpKhtCFjdeQWZ1U3DTtn/iNV47Lq+sYqLmTX85CS6eAfDczEFjIjIFoFGIejckhuH
	 r5cyFpOfR6k+t5f3DJxjWZq0m2h+yg3PqijGG7ayGLoGX99mtYnaM161+DJZVEjTukg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yJRejoge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.69
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010069.outbound.protection.outlook.com [52.101.201.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F46E606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:04:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F46E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=yJRejoge
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uEr+XraIJSb9nfwOUM6LYP6OIrfkC7KpBuDu2oyiteyFhamowP97fhVaw/+G8SzvLYhlNjXelL5+qPCcm3HGzAi2ueHEyViBgHcfIVQZ7Jr9ShNM6BPcS1pKTDDfQINr05ON0NR6uhRB3+Ui647WTujahVc8i5TzHnh+scemSM+r3Y1S4CaXv9csk9bvXwUA7R5GTcM/MjyZdVB2HVstviGeH6ZJqIkVGLDx2ruNGGG63ilW5ejpphBFPF1+XdGVxqhCd0ZbLX8k6eQSiSnEmbsGozjx6aEQn+FDt3U9afPgMOsaYruSx4sszyQEtj0RXlDNnnSPcaV5TndAIhg8zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+WVNcR9UNeFt3LEZWGk4LlrQf+IPvHk2NMxbTo9gAbE=;
 b=oW1I8mThIYQptJnHCkCgm5ePBN6G+tTaHitI67Oe4DnKBdK6avcdqTHLWgB2wGqou3Ns81//gtLr6lUoJRohHGIC6CKAEORK2X/PM/DP0XWcmW3BQIU7Cg+V4UBs584N8OHzU26FkUJMX5XYtcH64MCqNA/QqvFgk79zJT/EfNqdiH/VNlMy6sUSMdkKQQsUrUZbFgCg2SFOPN8k2z/nO0ZOb9Zj7jyF/0adJJTzapd9/blru6vsfnH2Q/pNLDqGhbkN5pIXeiJYbWODkG9ygEcexns2w7Uq8xl3SYcKcaac4l9EouTRxHyDvwBfi/NgYKQ6+PPto73T8ecFzPTt6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+WVNcR9UNeFt3LEZWGk4LlrQf+IPvHk2NMxbTo9gAbE=;
 b=yJRejogebmxb0HDVOaqhVrSaMQkkRCMkiwlaZcwQYaQiHYSeDaRf5lV18v55IKYWq6EOlUm3doRusaZvIycBeLf1s/TJ09CsNDXp2kTCkcXulGieqznDOJLKLVcfCdaOOgA89H2VnGFuNZ1BOoqd/gD+ZeZ8VWUQG6sQeGN9NG8=
Received: from SJ0PR03CA0294.namprd03.prod.outlook.com (2603:10b6:a03:39e::29)
 by IA1PR12MB9521.namprd12.prod.outlook.com (2603:10b6:208:593::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:04:17 +0000
Received: from SJ5PEPF000001CC.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::b) by SJ0PR03CA0294.outlook.office365.com
 (2603:10b6:a03:39e::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:04:17 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CC.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:04:17 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:04:15 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 27/38] iommu/amd: Derive the PPR completion GN bit from the request
Date: Fri, 4 Dec 2026 09:56:25 +0000
Message-ID: <20261204095636.335222-28-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CC:EE_|IA1PR12MB9521:EE_
X-MS-Office365-Filtering-Correlation-Id: 25948616-af95-4106-a87a-08df51edf51c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|10067099003|11063799006|56012099006|261022105027099003|261026140227099003|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261026121527099003|261028144727099003|22082099003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info:
	VAyX2ax/PTwrqsv3j/vHt6I6EyN0c/d0ZbQCz7YVpZiuHi5OkyMY1NfTTrpneqQEQ8AVb+lDQoHtVhxvHUKV+pnOemSvU5l+gYj4en3B0EKeA5wVd/7Paml/MUC4t8BFuMVw+p+dzxDy40QznjkJ/BYreWH440eE9qvjuWQvgZTf6D/8jQ41ecrsgLwM8E14W495eNm+IvLilns3i7sctMRWF9+1lhq6+Fez+iXp9cG6k1Ud3fnOyeGWOElPi6ZEt8g0c0ZB4TXpEjQ7XiW0iZ5ximXW9Frvom5D+H9DH+AwAN29oyW1PfWxy5W5ozVYfXveFDC+QzmcKa6WJEAhvrKICDZZazphP9JhhGeeQRxP1XIyV29tCLwVLYzES1+orK+g5xpjBLSUT+TXrYMsJ6/EZgb3LjrHpbTBIJ2GrOmmsDGsW1NLkVOlS3NZsR8/mabzs8ytfrYxg8WLE5+lcbyIGfLHRA50Yc8h2EKAf/JVPzlpoV4P0nYfRwHwxqOSGJklkY7IveI+/gF7lUqfyzeS80B2q/ehTgAt4bWFIqBPgjpjakyojIGQKOPtWSTqV+Ub5NubZT1XwG9Mapot9vnE6Qczw55flQwOePQqem9WsnYkutz7i1HN+kzf+z+gerJUXHEbtJ4AtcvNbxIPBSqAmo05UEZN+j3eh0T8EKUM/LiT6yWMRHG8GVa1wXb159unkU3DzjKt3bFkFY1xkw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(10067099003)(11063799006)(56012099006)(261022105027099003)(261026140227099003)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261026121527099003)(261028144727099003)(22082099003)(18002099003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	G+ho2bCpl8Fxi6I/dMPgL7ODH0H2VSy+Sssl6p9JWt5jRg3WzhzGzw+uOZIHC0enFZhnKLtQ3B5dmNw4BWHHdn7S5gxFoNO6zzGfCqr80/Egzc1DZ04XKVKQShrZnWPy7DJkm/V9vNfSHo/Eb0wNV9kf5ybfQKLiLsc4FFTDz8MepyipOgw1wdoSOGJhsgQbZnjz1EYRzbPIgK+2PlErqe4Gka+tr6FWc27GJ/7g6na6FS6/QQZJqEpfaGugegogosdN7LF7R2KiGkBrNlfHVIoUVkGCQhbsYlU94X0T9HLOl1Sm8kP6ZSDRN7uDlncnx6pZTdT4QWpjh1d501BgkImec13hJRjdM1Wcaq9y6Tfhfa53L++0HAcg91VgFpAZgqvXD6AON55e2Zbn7MuLKZ3qp6c8QYgJbrxOsf1lU151HxHE0P9DhP5Fev8/LMql
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:04:17.0499
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 25948616-af95-4106-a87a-08df51edf51c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9521

Current amd_iommu_complete_ppr() derived GN bit from page table
mode. It also missed IOMMU passthrough mode which also supports
PASID.

Pass GN in from the caller instead: amd_iommu_report_ppr_err() uses
EVENT_FLAG_PPR_GN, the abort path copies PPR_FLAG_GN from the log entry,
and amd_iommu_page_response() reads it back from
IOMMU_FAULT_PAGE_REQUEST_PASID_VALID recorded when the fault was reported.
Fold __amd_iommu_complete_ppr() into amd_iommu_complete_ppr() now that
every caller supplies gn.

Fixes: c94252cd5bbc ("iommu/amd: Fix GN bit setting in COMPLETE_PPR_REQUEST command")
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/amd_iommu.h |  3 ++-
 drivers/iommu/amd/iommu.c     | 19 +++----------------
 drivers/iommu/amd/ppr.c       | 14 ++++++++++----
 3 files changed, 15 insertions(+), 21 deletions(-)

diff --git a/drivers/iommu/amd/amd_iommu.h b/drivers/iommu/amd/amd_iommu.h
index 315ec397333b..44aebf1e6aee 100644
--- a/drivers/iommu/amd/amd_iommu.h
+++ b/drivers/iommu/amd/amd_iommu.h
@@ -83,7 +83,8 @@ int __init amd_iommu_alloc_ppr_log(struct amd_iommu *iommu);
 void __init amd_iommu_free_ppr_log(struct amd_iommu *iommu);
 void amd_iommu_enable_ppr_log(struct amd_iommu *iommu);
 void amd_iommu_poll_ppr_log(struct amd_iommu *iommu);
-int amd_iommu_complete_ppr(struct device *dev, u32 pasid, int status, int tag);
+int amd_iommu_complete_ppr(struct device *dev, u32 pasid, int status, int tag,
+			   bool gn);
 
 /*
  * This function flushes all internal caches of
diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 5a5cb12869a9..a6ed81c9725e 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -90,9 +90,6 @@ static void clone_aliases(struct amd_iommu *iommu, struct device *dev);
 
 static int iommu_completion_wait(struct amd_iommu *iommu);
 
-static int __amd_iommu_complete_ppr(struct device *dev, u32 pasid,
-				    int status, int tag, bool gn);
-
 /****************************************************************************
  *
  * Helper functions
@@ -907,7 +904,7 @@ static void amd_iommu_report_ppr_err(struct amd_iommu *iommu, volatile u32 *even
 
 	gn = (flags & EVENT_FLAG_PPR_GN);
 
-	__amd_iommu_complete_ppr(&pdev->dev, pasid, IOMMU_PAGE_RESP_FAILURE, tag, gn);
+	amd_iommu_complete_ppr(&pdev->dev, pasid, IOMMU_PAGE_RESP_FAILURE, tag, gn);
 	pci_dev_put(pdev);
 }
 
@@ -1870,8 +1867,8 @@ static void dev_flush_pasid_all(struct iommu_dev_data *dev_data,
 	amd_iommu_dev_flush_pasid_pages(dev_data, pasid, 0, U64_MAX);
 }
 
-static int __amd_iommu_complete_ppr(struct device *dev, u32 pasid,
-				    int status, int tag, bool gn)
+int amd_iommu_complete_ppr(struct device *dev, u32 pasid, int status,
+			   int tag, bool gn)
 {
 	struct iommu_dev_data *dev_data;
 	struct amd_iommu *iommu;
@@ -1885,16 +1882,6 @@ static int __amd_iommu_complete_ppr(struct device *dev, u32 pasid,
 	return iommu_queue_command(iommu, &cmd);
 }
 
-int amd_iommu_complete_ppr(struct device *dev, u32 pasid, int status, int tag)
-{
-	struct iommu_dev_data *dev_data = dev_iommu_priv_get(dev);
-	bool gn;
-
-	gn = pdom_is_v2_pgtbl_mode(dev_data->domain);
-
-	return __amd_iommu_complete_ppr(dev, pasid, status, tag, gn);
-}
-
 /****************************************************************************
  *
  * The next functions belong to the domain allocation. A domain is
diff --git a/drivers/iommu/amd/ppr.c b/drivers/iommu/amd/ppr.c
index 2039a9dd71ac..1181dc31795f 100644
--- a/drivers/iommu/amd/ppr.c
+++ b/drivers/iommu/amd/ppr.c
@@ -144,8 +144,11 @@ static void iommu_call_iopf_notifier(struct amd_iommu *iommu, u64 *raw)
 		goto out;
 	}
 
-	event.fault.prm.flags |= IOMMU_FAULT_PAGE_RESPONSE_NEEDS_PASID;
-	event.fault.prm.flags |= IOMMU_FAULT_PAGE_REQUEST_PASID_VALID;
+	/* PPR_FLAG_GN means this request carries a valid PASID. */
+	if (PPR_FLAGS(raw[0]) & PPR_FLAG_GN) {
+		event.fault.prm.flags |= IOMMU_FAULT_PAGE_RESPONSE_NEEDS_PASID;
+		event.fault.prm.flags |= IOMMU_FAULT_PAGE_REQUEST_PASID_VALID;
+	}
 	if (PPR_TAG_LAST_PAGE(raw[0]))
 		event.fault.prm.flags |= IOMMU_FAULT_PAGE_REQUEST_LAST_PAGE;
 
@@ -157,7 +160,8 @@ static void iommu_call_iopf_notifier(struct amd_iommu *iommu, u64 *raw)
 out:
 	/* Nobody cared, abort */
 	amd_iommu_complete_ppr(&pdev->dev, PPR_PASID(raw[0]),
-			       IOMMU_PAGE_RESP_FAILURE, PPR_TAG(raw[0]));
+			       IOMMU_PAGE_RESP_FAILURE, PPR_TAG(raw[0]),
+			       PPR_FLAGS(raw[0]) & PPR_FLAG_GN);
 	pci_dev_put(pdev);
 }
 
@@ -241,7 +245,9 @@ void amd_iommu_iopf_uninit(struct amd_iommu *iommu)
 void amd_iommu_page_response(struct device *dev, struct iopf_fault *evt,
 			     struct iommu_page_response *resp)
 {
-	amd_iommu_complete_ppr(dev, resp->pasid, resp->code, resp->grpid);
+	bool gn = evt->fault.prm.flags & IOMMU_FAULT_PAGE_REQUEST_PASID_VALID;
+
+	amd_iommu_complete_ppr(dev, resp->pasid, resp->code, resp->grpid, gn);
 }
 
 int amd_iommu_iopf_add_device(struct amd_iommu *iommu,
-- 
2.31.1

