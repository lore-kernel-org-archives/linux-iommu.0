Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378358;
	b=zTV7JBEeYi4ExPCN72fYRQ6iIdVufM/uy4zPP9uW6vKd5DPuQWDt3i5NiGYqROXodr2z
	 IAFfX9R9MWuJV1BWd3vluay20Xx4JCgaGJJVnUqI5TEzYSV/XEzAYSsgVC07mno3Anb1M
	 a7Lpv5aOD5kQqbouf7zchsl7wM6DA7cZ1lWe17VazYw+73c4KT9HiUuua3LBsajbzyfq0
	 Cy6M8LnteKtWwhS/RqaMXOQsxPOXbrmkRyxL4dIDLPzTLATIIXSOfWhwcDsl8HHxrAF2V
	 BSQDUY1ZLBFM8O5petChYP/VnoKHCLsqHRcsyKlb5WhRhsXPJWJztCPWLo3XLgnABLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378358;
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
	bh=moEq21R7TPqypyMgTGWG3sSqXOMP1ZfAgQai+koJDAk=;
	b=TI0vT1KmfEljHQazISFIfXLC2SkX7cXBIc+4cJnyUK5TiHnXe5+A5cRwbssCfMxrC2x/
	 7IZy6Fvr115BNrIJhv5eaL99O4T7J3IU+E7s8CRC1BZc04eJTJoxZUivGSGl1CX0pihJ6
	 0dNePwei0UcUmXKvS1Bb9IoIpLAvu57RFYiXnZ3pTqOV7KJai4LKum5uLvv0k8YCd7wFu
	 TenDzXqYVc4jsYBOvY92/Q92QVEr+pSKsLHjNwvv0nVDgK9+OJui5UPL9IAtWXE+SR9Mn
	 QtAWC/TGvSu7HSEfInQFbi895PBZiHEOXP2hnIiDOJAygJi+RpPtseQALEcMTV7Lbng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W+R1m5aj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.3
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013003.outbound.protection.outlook.com [40.107.201.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B443606A32C
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:59:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B443606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W+R1m5aj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eybdO2jworMInpO4EbkyGvnmGlo4NRWb6iyHG1OKuI/eGfdAyYRkI/z+dSQjBUomjfAtp4/vE7CsOlXD+9naglHGv/nFTtf9UxcOIGB9TYAljD1t4JiiC5yX7f2NMlqr58oXKvzodqs9O6aFnRHzPARSZkkopwVkd47d1Y1Z3sgBdA0ywAyB8Iwz6uBc/5adth/Gw8Gb4o7sMuRJm1Y/DhLBCRDog6o0AWWeXErg1aarcKEnf6mArGiUcafu3TtJm6wqkICQsmTQw+hWbzuZV6lLWrudcC0JgLo/dzGDK+7K/ivSPTDiYWp2CGpLAEmYeKrwQNMSpWQJi3FcEHcqig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=moEq21R7TPqypyMgTGWG3sSqXOMP1ZfAgQai+koJDAk=;
 b=afirdp0UNS1xvDs1KyxrSYrUV+1LnWxQrrA3Fw7btOmnir0vBok6U55Lv2LApzRjQ/OxlNmNOch4xyQ6ehh3GED6HkYRT6llQBL2JfNUSPj83m6NBPd4mZ1T4FQJx2gwQLuaiXJ08C1584Z1eBoOauq7POVRE2pXKgmWYI14MOc03+IbTViAyreTZ26KgH4/UECtExlVBFkGLNrGAelv9z87f3yGfSoVWBg2/je3TTWYMXe8YXTNeMUCfgRndB2Kn5A/objUxAT6VrkXd7kxhiwa2EXAbXCV5uP9BNa7P93xmRZb+R3QQpRGGcCaPOzhCJzpI4+AMy5KI5GW3oasMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=moEq21R7TPqypyMgTGWG3sSqXOMP1ZfAgQai+koJDAk=;
 b=W+R1m5ajlygPwnatmLhow4n7KEK4iNyUgU2Qu79Z+fjO+Xp1Pmxx97dM2VVx5/6LlRehTxZY0+5utzlz3ve+yKdTHYXfMpRQfuLg/efZpozItSmMgex+BMuVHa8/gnT8AMrlHdnFlgZHsnqWpW9QeFc9RaIfargeRtLPjfFQ9Ag=
Received: from CH0PR04CA0090.namprd04.prod.outlook.com (2603:10b6:610:74::35)
 by CHBPR12MB319464.namprd12.prod.outlook.com (2603:10b6:610:409::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:59:14 +0000
Received: from CH2PEPF00016D4A.namprd02.prod.outlook.com
 (2603:10b6:610:74:cafe::23) by CH0PR04CA0090.outlook.office365.com
 (2603:10b6:610:74::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:59:14 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4A.mail.protection.outlook.com (10.167.244.119) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:59:14 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 03:59:12 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 10/38] iommu/amd: Unregister the IOMMUs before disabling them on init failure
Date: Fri, 4 Dec 2026 09:56:08 +0000
Message-ID: <20261204095636.335222-11-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4A:EE_|CHBPR12MB319464:EE_
X-MS-Office365-Filtering-Correlation-Id: c855ca5f-78ef-4cc4-c113-08df51ed40b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|36860700016|1800799024|376014|23010399003|11063799006|261009223027099003|3023799007|18002099003|22082099003|56012099006|10067099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	dHRpl1ZT2Ot3sO9Jtw0CXPleO5tvjfBQPzAfCcTscQr6KccQXtKzRNWPSzJjCUu060gs56uwzX4qtrXTSI+ypR97L1Uzb82FCHGHJ2E2jE7vqyOkDxDhE2TppgsgiYCxZAltJcBe+Y6GD0FAeOo4U48KeqRo8Lx+RDCHHIvPcVDkjPKAIYvg/nhhWQVlY3YwccUzwgfi6jS524it5OtwwHKOb+QmpqWht/Bex9iy0kSMknDTrQz+ipPonQSbixXMQ1QwCSvfEiwJ1izIFzYL6UL/LYGOFIBlY21fHYivHwCYbXHNZgte0eBnqNf4+QWREyO3cMDe47HrUcMoH2r9F+LChkzRky0fKbXKmDlJaxg+AOMgRIXqs/JP88JtXvqCmbdkb3z+V5LScbvCN6v76ZGDxJYAEKOM9IsXdS4uPMtk4fFwBWEQYewnAOhzhbSIseLIAQ9KtJpAEaB4zXJf/Ucjip6NVn3BYy8B3mQe9ITjY5/EXBcxDZxc6nXzcKcHNIHZgSo2ino3Nvb52ix88LEYWvAb2+lCl53auFubhN6rMi5X4+0UOzmcXMWNtfAuSjsI1xB8HvRQf4MwhHlNwqnvXuMLhNAxjwcVwAYJDl+ZADhQ0H8Hb6u0vmNLSAchcL/Xq44mE5TjQSzPUhwZEZXzUPbgKvhoMy+2gdSOjqhQNqG1B3wmFkqvkYUL25ZXMhMSesGDZXEEAD1StGZgJQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(36860700016)(1800799024)(376014)(23010399003)(11063799006)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261026140227099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	o0ASsCttY9WwZ5S8+7Ggl/z34RpVrzP7dOKQraCCiKkS3vohKSHcMvvuGCVR47LtWoYayrpYHWSh3R3LckChol6WO5NBFSSRo3LAskn4paGApqKTuYWIYb/rE3IMsHNvw1bKfAzojdT/Tn4bgJtaxhe7FoLbvAxGgAbjNMWmMQbX9EiBx/Gym2LJBDeviboqp4ClcIqmlARtiOwMbtOsr1/ZSvEHA4dMBw/p6cow0LMrLUFUktI8mLIn5x3Y42K3CvuCjEDM+0rWvx57aJHXU5gAzDxlEldAgveXhjEjOUFnsJYt44D9aAJh3LAjrIRYlbh9UDbgALFofKA8+LXLjjl5GpHFMGNthH6MhAtT/G8FxJYLLzXCdRLphYMIalctJJtNGAS4l5AooKwekZxZWO+Uv6OlqEQUlQ2PCUboJNBuwamzRkI+vlgCtofyy1UG
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:59:14.4052
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c855ca5f-78ef-4cc4-c113-08df51ed40b0
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4A.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB319464

The init failure path disabled the IOMMUs and then called
free_iommu_resources(), which unregisters each IOMMU. Unregistering
releases the devices behind it and clearing a DTE queues an
INVALIDATE_DEVTAB_ENTRY followed by a COMPLETION_WAIT. The command
processor was already off, so every one of those waits spins for
LOOP_TIMEOUT and reports:

Sample log:
  AMD-Vi: IOMMU 0000:70:00.2: Completion-Wait loop timed out
  AMD-Vi: CMD Buffer head=56 tail=58

Unregister the IOMMUs first, while they still process commands, then
disable the hardware and free the resources.

Reviewed-by: Dheeraj Kumar Srivastava <dheerajkumar.srivastava@amd.com>
Tested-by: Dheeraj Kumar Srivastava <dheerajkumar.srivastava@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/init.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index e92bd59ca2a5..1ab254391365 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -1852,9 +1852,19 @@ static void __init free_pci_segments(void)
 	}
 }
 
-static void __init free_sysfs(struct amd_iommu *iommu)
+/*
+ * Unregistering an IOMMU releases the devices behind it and clearing a
+ * DTE queues an invalidation and waits for it to complete. The IOMMUs
+ * must still accept commands.
+ */
+static void __init unregister_iommus(void)
 {
-	if (iommu->iommu.dev) {
+	struct amd_iommu *iommu;
+
+	for_each_iommu(iommu) {
+		if (!iommu->iommu.dev)
+			continue;
+
 		iommu_device_unregister(&iommu->iommu);
 		iommu_device_sysfs_remove(&iommu->iommu);
 	}
@@ -1862,7 +1872,6 @@ static void __init free_sysfs(struct amd_iommu *iommu)
 
 static void __init free_iommu_one(struct amd_iommu *iommu)
 {
-	free_sysfs(iommu);
 	free_iommu_buffers(iommu);
 	amd_iommu_free_ppr_log(iommu);
 	free_ga_log(iommu);
@@ -3693,6 +3702,7 @@ static int __init state_next(void)
 	if (ret) {
 		free_dma_resources();
 		if (!irq_remapping_enabled) {
+			unregister_iommus();
 			disable_iommus();
 			free_iommu_resources();
 		} else {
-- 
2.31.1

