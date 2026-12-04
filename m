Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.58
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378591;
	b=CWoPzW2GuP/mjXqcp5mAfAAmZNNHlTqi0TMEi3nQmx44CoE8f4EFA+OYtoguIg97cQIv
	 FVEn03Xv8Obpr9wEPtQloQRXfO4Pw61V8E9RHJpuK6iyjZx3Tg6D3cYqkAGrdRzevUzFc
	 EGmYc6pvW2OlXgcbL8EKx0VSdb1QK+oa787V2fYqY1Dd9Gd9Qc6h2xwYjFxait9u5+00s
	 Yvgh/5TnLotWgCRJM4CsgnpySaatB0rYvn1/+2M8ZCQJQNKuaaFnjmKPL5pRBQCN6/Yml
	 ZrjiVYuczKDXVKhrJPGNrOGejQUL0WPgsnPdK4cqnpUKWOcqtMp0W4WfrqF7v4wAT5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378591;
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
	bh=ZpoF+/cc5yY7KqWoA2fLuhACxaQtCuctiqfIJpslzGU=;
	b=mb70rNMglnHDlJ7/SF9UO9juxJIwbMBkmQlRkYLvCkIFgZWzKZWsw9LujUpUbBZlmMMg
	 EQOBu074LrcrmbCm6jSDVnwDq1rndDKepokmo//6C/08SPvR5p2mw3NbXsnNw5YPmfjLk
	 iAd1Yow43Fxj0XhIliuzpaWEM77MyU1RhD2wkHyPcFuAQOW0fLH9yGHaHFWkyvFzGBQ1k
	 oEtb3VFredcRRg4jaOxj0GxnsdXRTtFGJ4MxJvIcZIFxUTMzslbzt1awX8nmY8gg4zT2m
	 E/TEygEwEFj4PWXdXmhPCusiU3kc+bH/yoeG1bHBn29AyGjXHhlp/umgfekQEu3t31w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ohc1V3pA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.58
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012058.outbound.protection.outlook.com [52.101.43.58])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651A4606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 651A4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Ohc1V3pA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oo39mgAHKkmelE8pJ8genvkBF6p6GRF+iVozaRjmJrbczKENA4NSM81fzjexXBeXf1WCBP4ka6oTiHx/HvmDZeVlyCQJcDlgXYRReTnX2/uLfJjf+X983AChFhy4MTOj3HqJpS/bTx3dcnJKIfz/ZyOuegGO0kpZvaNl84NeppXKf+Vo92fJvvnjaDEeCg4flnRF0PcB7v0ZxbbYaybIkRVPtFoKVMXxTu3FTZFmUIyDfK45jAe3BD/s58nNDG4THS8jivxk94NIwB5LzHMXwhKgMz2TiZSIYU8074KPO/vQJytAqrZuUm5V5VyVWHOEbHMTNNRZ2qxT1Iufjmb7Ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZpoF+/cc5yY7KqWoA2fLuhACxaQtCuctiqfIJpslzGU=;
 b=XWO19n0JPCCM/Fb2jOxh5GntQJqxVTIEMqb2X9oVxU3dczauK1+i8eB35UAl7a54jHhO+YTPjeybDzyBes0jvDit0bNSPwLPUj+pprA67VwA8Hw9yjNQ6a68nI6ALyjBSvah3oW3tkSVz/QDYXv/dKlubK50cjtu1FM7oQ8NwdcngGDLH2c3uZzUUPmNXxdBfNgbmM1hahvRDzFplbUYJpPtVFAtliM7hNuyFXrxF0hxn59TYIkHAGdMfkNkuM4LKNpRLB87VNVY+ft6+uxS0wQ3Z++iyqEHEmyhLIgvJAHIFoOKQBWZSLyuRGwHjC6PLr/MS29HZAAWXSjNzLIhQA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ZpoF+/cc5yY7KqWoA2fLuhACxaQtCuctiqfIJpslzGU=;
 b=Ohc1V3pAiLptfC5JfM1+HxXB2FiaqVyKPlm4jebpa2s/w3Jcp+pQgjSrAwsx3+RhwG5Y0tzdjgjrVLPLem0drphM34CbQLPG+EeTuFk3tfVebcr4janKMnItJdWXG2CEinwqbSnbj8Sm8UN8YEp7qYPDUpdYLmaWF5XxJFtqqDQ=
Received: from MW4PR04CA0376.namprd04.prod.outlook.com (2603:10b6:303:81::21)
 by SJ2PR12MB8925.namprd12.prod.outlook.com (2603:10b6:a03:542::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:03:07 +0000
Received: from SJ5PEPF000001CB.namprd05.prod.outlook.com
 (2603:10b6:303:81:cafe::70) by MW4PR04CA0376.outlook.office365.com
 (2603:10b6:303:81::21) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:03:06 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CB.mail.protection.outlook.com (10.167.242.40) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:03:06 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:03:05 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 22/38] iommu/amd: Allocate the completion sequence after queueing commands
Date: Fri, 4 Dec 2026 09:56:20 +0000
Message-ID: <20261204095636.335222-23-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CB:EE_|SJ2PR12MB8925:EE_
X-MS-Office365-Filtering-Correlation-Id: 49867fc8-4b8d-4ca0-03cb-08df51edcb28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261102123227099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	izdh6CULAHg2jUG2ZvhberGfg9mO4PgwOkRFLu/UpfRw5EYytjhi+87TJ8Oogkkt2D9MGQKd3sI4PbWU1Oy/M7xJewMovlFhGTcczkuTeZDUjL9xtumTXbolv9HelVTheSQO928OeMhpBdLt2HNk6BHPyAv6Rx8ZT0b723DWl57ObqUALgGPpPOyX6yP4t9hX7jExgB4S4iu34fnaTIbPikynbp+Pw3G4KsAQUx/PyQvDAPe7480PWWh+pw3KRG0DgyM9y29XnqUnjTzm8NrSTNT1JNRMT7NvIQjdU2CxA7fmaPi8rhqyuFOAYLOLNiDGhqSn60LBykJupZA0Tj2Zkte/ZbVa9BAa2gB+wiMeNc/ET4fRT2r6qCvc2CDAz03EhDkrQz0qT2ZDPfNaxfVEQUQHLAsE3e+OprCSKB8FDvr7vhh8qnpWlq6qATnXxn9WWISAw7gEchpuQUTtty21PnwSBmKIZsN6M79pP1I7DfyasnUcRRGinfsAKfeDnL1u7GSCfoE9IsqAUa0A4lnxjbbmnTouaBcAqYvPSI8Ll0dOU5JcVMh94tWrfmzktE+NCh3dTBCAwfoMuQ1+lLSFMEF2fBgmvrbgrEZvjxWijlpDZwttIF2VHrFlMVkyAtVBVXgH/MXYnrpeqOUKhXsGtUM59ktOinXtZsV2GhBoZ+TdWsR9+0QcJxZKMqw3ZHUTqTJdJ6ExcNKitkHdVpxMA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	AmsDN7uS+erLnEKv2rkWuOszx6DD+1LlxJsuiXxd1XL80bDeh0AUpVVnSB9UAdsa7de1DVRTSGej9t//N+0zyZHmDZTreVgxPhe3Lyh4BRXZk/tswONfWpe88mneNbKUgb4KRj3qTsVF6TGkPNfHuJNAGm/gXwDrLvKjOrWgwri2pW5c60GDsR8VGigTfDq14w2zLstxbCGTV+UGmgqzKA9QcrL2Gzv0HmTBKpj2WAv2JUnY0UGRKbMqgKo/zBq8BGSQNiK7BtCgjsj/6R1PPM5Qx4b0T1D38htHcWid9gK/EsOzJMrSms7ldupyles4Qfi2vQZj1CiIwGcWoa4k3Jnhiu4PTFRlheF51yDa4+uR58VbqBEtBb+1A+nXH1S3o8HN6a1TCniFECyiXDbun4FCYZFoWZ5TYbt0o8e5ffHE9T0hYicP0/tm/xN2qtga
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:03:06.6697
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 49867fc8-4b8d-4ca0-03cb-08df51edcb28
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8925

iommu_flush_irt_and_complete() reserves a completion-wait sequence number
(via get_cmdsem_val()) before queueing the invalidate_irt commands. If one
of those commands fails to queue, it returns early without ever queueing
the completion wait that would store that sequence number.

Currently this is harmless, since iommu_completion_wait() is only called
after some command has been queued. But allocating a sequence number and
not using it may cause problems in the future.

Reserve and queue the completion wait only after the invalidate_irt
commands are queued. Move the locked sequence allocation and queueing into
a new __iommu_completion_wait() helper, called from both
iommu_completion_wait() and iommu_flush_irt_and_complete(). The caller
holds iommu->lock; the semaphore wait stays outside the lock.

Cc: Ankit Soni <Ankit.Soni@amd.com>
Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 50 ++++++++++++++++++---------------------
 1 file changed, 23 insertions(+), 27 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index cdbbf7cf18c6..e67f7e2ed39e 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1453,24 +1453,11 @@ static int iommu_queue_command(struct amd_iommu *iommu, struct iommu_cmd *cmd)
 	return iommu_queue_command_sync(iommu, cmd, true);
 }
 
-static u64 get_cmdsem_val(struct amd_iommu *iommu)
-{
-	lockdep_assert_held(&iommu->lock);
-	return ++iommu->cmd_sem_val;
-}
-
-/*
- * This function queues a completion wait command into the command
- * buffer of an IOMMU
- */
-static int iommu_completion_wait(struct amd_iommu *iommu)
+static int __iommu_completion_wait(struct amd_iommu *iommu, u64 *data)
 {
 	struct iommu_cmd cmd;
-	unsigned long flags;
-	int ret;
-	u64 data;
 
-	raw_spin_lock_irqsave(&iommu->lock, flags);
+	lockdep_assert_held(&iommu->lock);
 
 	if (!iommu->need_sync) {
 		/*
@@ -1482,15 +1469,28 @@ static int iommu_completion_wait(struct amd_iommu *iommu)
 		 * command queued before this call (possibly on another CPU)
 		 * is guaranteed to have completed before returning.
 		 */
-		data = iommu->cmd_sem_val;
-		raw_spin_unlock_irqrestore(&iommu->lock, flags);
-		return wait_on_sem(iommu, data);
+		*data = iommu->cmd_sem_val;
+		return 0;
 	}
 
-	data = get_cmdsem_val(iommu);
-	build_completion_wait(&cmd, iommu, data);
+	*data = ++iommu->cmd_sem_val;
+	build_completion_wait(&cmd, iommu, *data);
+
+	return __iommu_queue_command_sync(iommu, &cmd, false);
+}
+
+/*
+ * This function queues a completion wait command into the command
+ * buffer of an IOMMU
+ */
+static int iommu_completion_wait(struct amd_iommu *iommu)
+{
+	unsigned long flags;
+	int ret;
+	u64 data;
 
-	ret = __iommu_queue_command_sync(iommu, &cmd, false);
+	raw_spin_lock_irqsave(&iommu->lock, flags);
+	ret = __iommu_completion_wait(iommu, &data);
 	raw_spin_unlock_irqrestore(&iommu->lock, flags);
 
 	if (ret)
@@ -3305,7 +3305,6 @@ static void iommu_flush_irt_and_complete(struct amd_iommu *iommu, u16 devid,
 	int ret;
 	u64 data;
 	unsigned long flags;
-	struct iommu_cmd cmd;
 	struct pci_dev *pdev = NULL;
 
 	if (iommu->irtcachedis_enabled)
@@ -3318,9 +3317,6 @@ static void iommu_flush_irt_and_complete(struct amd_iommu *iommu, u16 devid,
 		pdev = to_pci_dev(dev_data->dev);
 
 	raw_spin_lock_irqsave(&iommu->lock, flags);
-	data = get_cmdsem_val(iommu);
-	build_completion_wait(&cmd, iommu, data);
-
 	if (pdev)
 		ret = pci_for_each_dma_alias(pdev, iommu_flush_dev_irt, iommu);
 	else
@@ -3328,11 +3324,11 @@ static void iommu_flush_irt_and_complete(struct amd_iommu *iommu, u16 devid,
 	if (ret)
 		goto out_err;
 
-	ret = __iommu_queue_command_sync(iommu, &cmd, false);
+	ret = __iommu_completion_wait(iommu, &data);
 	if (ret)
 		goto out_err;
-	raw_spin_unlock_irqrestore(&iommu->lock, flags);
 
+	raw_spin_unlock_irqrestore(&iommu->lock, flags);
 	wait_on_sem(iommu, data);
 	return;
 
-- 
2.31.1

