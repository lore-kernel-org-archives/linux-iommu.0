Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378635;
	b=Z7YcSx9vSBdBrxp7II8wsm7j5cMpBGHH1YK9UZ2slDR2fjgV7pR9GM7l45ashFX/DGzx
	 kmonknD2UmOFGBiv4bMFDY3mieSkCWDzDRxl6vjF0q8CXbWbyKf9dGV8Pi4tE/x5LonUC
	 klKXj9RE8VNzjt+h80kYwNOpBdBUx6yjjhE8Y8BQtqhHYU6eSA8KGhlgaVAy2dL2vKeDY
	 afYIHNkYTj3L4U5kM/Q2MlzQZAZFVDM63Z7Iol1s8J3wj4h3ZqiHyD5FbmuCPLcimBbTd
	 9x0E30JY0V0K9i83QSK1iCU//11wqsqHb50+nuCdEAnXZmI/zpahvXN2w7hRWbw5rbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378635;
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
	bh=A+3B+/X/1dB8zKntYZq3WeqqIHXQrpjCQTU49fHKqYw=;
	b=2aTOhhckXT5woFb8WWKZan0lH2xxMAkLZ7qOo8ZnU+nO3Ah9IeoF0dhYEWgWuRcTo4K7
	 fXqPDjr7bNph0idghJQ1vKvMG6wpfKVeT7IUoh+xbJKrPY5qxZYMvsapviVjPcSuaSK72
	 taN0+xvpOdIhLOIO9MebzO6Dtn5DzcZ/PNu7uh6/EYuWkGJMTyeMZwKbrxnaWCNTd19n3
	 kP9c7ayr3NnclS7KtT852U70Rz9o/iTWHPqJRUGlSl4pAlm5vvttnGF7WB4jRpmyj3dxz
	 JbeSaFYD6gLjVLUtSOKOQSRK7/OneRIlh+zYV3Cp7q4ANfgvCPGE4Z633GgYv/XVa0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BHlx3but;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.17
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013017.outbound.protection.outlook.com [40.93.201.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45BE8606A333
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45BE8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BHlx3but
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R5SqItQQKjsdWq+AMa43y8ggm0vs8VJRq3g85w2g61ILPHJUiXhZ/AoWaKk91SkFiGgzBs7mMyRkBRhne9Ox3MLmgAlaQp4dhYOkx91/gA1+Q8rSvtjYyL/asHJYURflAPtvNbAnZ2xDjMDoMknE0Y0wrmuRuJ0vZ5N/DK+x7jFwGp9X6GeeDrU8leCG+1CwUVgXYcmr9rwlgLmqOEI3pbCBG97vwSSRK5BIWo6I86hPX51Jh0138E5gYClnaMI5J12BcKBvceEzL/IIMIQ8aNnub6x+E2FV5MtSaJ6LJV57DO5bomTd+tgG/UH0xwzZzR4G5LaQTRdQtfNbcRGKcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A+3B+/X/1dB8zKntYZq3WeqqIHXQrpjCQTU49fHKqYw=;
 b=j5PFzomT7cQd0beJzKyKUXdqTeIopi9oo4uaRb/OMQXn/OwxNKRhx2FeKk5NoW28S6OGlWy5EomgbZ3YDznlAEhw/lobc8MkZRBC2B4MHZeJmC90jcK7TLICZbLbPtxAv5hDZcVSoNhV4mYcl/G1xf3+1AgmD4pCQZOLy4xst+a5GAquV8VOoGYb9C7ePQ9xB7WwW4Fqm0ArAgIMQRGQNipWzS4jgefE1zslpTieqhDZknkKEDR0Z+6P3gZS+sMwqN4bKWJMHmwWzUfarU3XLuhUTpJa4CdlT6zeOnQ5SWsXFcJPDwJTlz8fmv/NfIG/oTva2vtbiM/6SM64SGEGPA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=A+3B+/X/1dB8zKntYZq3WeqqIHXQrpjCQTU49fHKqYw=;
 b=BHlx3butesGn5XTn+fozIKzQB/fcZf8jgK3xStXZgM4EHpzi8Tm8SJxue8JjR/uMyY2NL+YtHOUUcfTkyCisOqT5RxnI3ztZwLBVW+ebgLc9psRveh4iF8zRWBBKIFzZxSDsCauqPPI8TYsJN+r91iPPDjVpUse9iexAbzgIREg=
Received: from MW4PR04CA0107.namprd04.prod.outlook.com (2603:10b6:303:83::22)
 by SA3PR12MB8763.namprd12.prod.outlook.com (2603:10b6:806:312::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:03:49 +0000
Received: from SJ5PEPF000001CD.namprd05.prod.outlook.com
 (2603:10b6:303:83:cafe::16) by MW4PR04CA0107.outlook.office365.com
 (2603:10b6:303:83::22) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:03:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CD.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:03:49 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:03:47 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 25/38] iommu/amd: Write the DTE under the domain lock on attach and detach
Date: Fri, 4 Dec 2026 09:56:23 +0000
Message-ID: <20261204095636.335222-26-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CD:EE_|SA3PR12MB8763:EE_
X-MS-Office365-Filtering-Correlation-Id: 8715494d-cbeb-4474-fa26-08df51ede49f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|36860700016|1800799024|82310400026|376014|18002099003|22082099003|10067099003|261026140227099003|261102123227099003|261028144727099003|261021121427099003|56012099006|261021123027099003|261022105027099003|261026121527099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	2KFtXRGu7KCE5oJ3FgrzWQu/HdQedtw/r15HT5l5faydIIjITKp8Cdu0oak4a2XcSljEi6AXhc+cjlgK2urmDZU43cQlnEbsqJWZ+qfIE/ey+eYAumxdHaWjRBbYaDOJVsMpGw0E0pwpnWO6iVO8FikWAbQJPgzxHarO39JQdnGpBrciFdLG60q6pZrg02w1aDVensXnIqOfvrf+2oGge1qAA8ACSRnVdzg+Uw2homMXRl5wGRylYJB4si+EB3Ftmtdefu9LEBJ9bt+UOVAGpjjGxj2PKCfn+nUwu8XP2Qxtl6IDveqVXuGYc1DbpAP8Gl+Y4DP+djW2d8xT6nS8djuLEeyDbW3OFMnyXHbnKXWneuKEB7AqPDEIhDMl44h1sGK6AH1DvYNXihJcudiF64ZfDHftTNmnxGvSeykuzzd/+sybAKopJvsYVSTM36K9UMixMG3HoEabQ4o1lLFn0HX9ppJ+0ssR1YkRBi0OvQVl5wk+tVVCXB7+20kaoznpQzHJ4LpGyi6iAmzsYoZ+z1bkPuI2dHR9q8c5u0E/sJdPKx9NrCKEVo6fejiq96RNVcDMiJ9doTnuBFyKiz1YM31Xnr0F/1jb965CP6gcQgky1Bfnug22L9hLr8kDSmHyY93ndD0lduZe+OiBGQjBTBXKXOdUCU+xe1G7oWzfjd/lMCIBEvtHHI8/xD2sXkGRqE28tpSBth+0Ix0hO5vCtg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(36860700016)(1800799024)(82310400026)(376014)(18002099003)(22082099003)(10067099003)(261026140227099003)(261102123227099003)(261028144727099003)(261021121427099003)(56012099006)(261021123027099003)(261022105027099003)(261026121527099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	1edTDg7oj4TAmTAaYuBTT4oUKe+Ub8jZ2J6iOHr1wgxCgMlU2sJm+8TClWK2o20TQdmR0SvWgUf4bk2zE+qAP2rpTzPYXbyAfT1KZNZyjtpdIOwLtTb2fxk7v0PgTpkAC9xMyTAYkiNSfFiD68QuODZidJaEbqREccns04rBGqFbeoQmrOhe3RA/dYE+zmXhv8/0aY6kleiD7Wl5ZIKBKQH8XqF6ehx2G0u5ISBx2GcWe59EAugIkSlHT3YINKJ0V8dHkTBu0hqubekv9esL2PEGoi4qweAX5/aO5E9666QlNYa6WcDdBoEb1cRuv7q35qFZ8FCR0Z31V2X2S0m7PHbRh6mZz09cbo6dxWcsx25OtRiTcWD/s7uLes6gnt+Z/djbDPX1gt1pqtT2UsNN8dqgaqYjsWFGx5iXinsADnz5+PNb5GzLG9/efx/dhqE4
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:03:49.3437
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8715494d-cbeb-4474-fa26-08df51ede49f
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB8763

amd_iommu_change_top() and amd_iommu_set_dirty_tracking() rewrite the DTE
of every device on the domain's dev_list while holding the domain lock.
attach_device() adds the device to dev_list under that lock, but builds
and writes its DTE after dropping it.

On concurrent update it's possible that it may end up writing old top or
losing HAD bits.

detach_device() has the mirror problem: it clears the DTE before taking
the domain lock, so a concurrent change_top() can make the DTE valid
again before the device is removed from dev_list.

Hold the domain lock across both the dev_list update and the DTE write,
in both the attach and detach paths. This follows the existing
pdom->lock -> dte_lock -> iommu->lock ordering already used by
change_top().

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 5d34964169f8..a0b296013c80 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -2413,14 +2413,16 @@ static int attach_device(struct device *dev,
 	}
 
 skip_caps:
-	/* Update data structures */
-	dev_data->domain = domain;
+	/*
+	 * Build and write the DTE under the domain lock so a concurrent
+	 * change_top() or dirty tracking update cannot be overwritten with
+	 * stale values.
+	 */
 	spin_lock_irqsave(&domain->lock, flags);
+	dev_data->domain = domain;
 	list_add(&dev_data->list, &domain->dev_list);
-	spin_unlock_irqrestore(&domain->lock, flags);
-
-	/* Update device table */
 	dev_update_dte(dev_data, true);
+	spin_unlock_irqrestore(&domain->lock, flags);
 
 out:
 	mutex_unlock(&dev_data->mutex);
@@ -2458,11 +2460,12 @@ static void detach_device(struct device *dev)
 	if (dev_is_pci(dev))
 		pdev_disable_caps(to_pci_dev(dev));
 
+	spin_lock_irqsave(&domain->lock, flags);
+
 	/* Clear DTE and flush the entry */
 	dev_update_dte(dev_data, false);
 
 	/* Flush IOTLB and wait for the flushes to finish */
-	spin_lock_irqsave(&domain->lock, flags);
 	amd_iommu_domain_flush_all(domain);
 	list_del(&dev_data->list);
 	spin_unlock_irqrestore(&domain->lock, flags);
-- 
2.31.1

