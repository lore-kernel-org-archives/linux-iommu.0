Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.63
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378478;
	b=Jzr+5F3zoxDPjtwNwuVRp28bmu7Wi1Q92MTEUan1CqwT8+Z122zdreqRBDBppwpQY3lu
	 lcfc7rzGTH8F44DMXaWb3OMdFdViDStfdcTxb+Vf5AVye6S5dlVTSWBvrreMwDiLELKIg
	 4wdenbiCncjJgCzihUK5ZOdKo7FQFzPC6nYNOJsGPsjR/k70+3d6Zd1cw1Veg7tVzVXtu
	 NPaZkCj5X2dKISXZacXaPSHwRXXpwsVx8sqdvhyjA9WuAwKrUuti7i1HWsuU6XaVvduwV
	 ph7eTztqHb+IISXnEq3Mu050k+w7EK1OMTQ1GxBOklX5G7qdrC+sb0FYJa5mni34Onw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378478;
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
	bh=+oBNikfDESy9fcnKuYlT7XE56ZJWxnn4+uTtJUzJGkA=;
	b=LOLa7srWoiPkK/k1lxJmRT1OFMgMLwYdUg2CWUCwlQ5cZb/Duk9t3X/FLxIW/ikM3L+s
	 0vHOgHxhzolVqX/qHKKXNLSXbdjc8OSec5jvyZEQoAGFcgj1RHo+rHwk69ntVooXoTdfF
	 iNCbJlvo/qGWOnkBKitHD5TK6c5G3JvaQP6cmH5xXwJjCAOpcOo+8baTBECSjLkF6SaJM
	 HjD4q0YcW2V6B9LLKQab71aWGyDvr49Gru7dkspncQzbg37bTNxaN3Rjw0d+xLXdWXSZv
	 +gCHvv77/VZQdGwXMbTQYXcJ3d2PeXMn7YjQujIDAMh4rBLe28O9PJgBTHVTmKWjgEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="j4U/yktn";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.63
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013063.outbound.protection.outlook.com [40.93.196.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9408606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9408606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=j4U/yktn
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Tns12X91uLdtIjI1TWC8nAdXUx72jQxdX1nN4qiWWbglQLSg+g5Yy6xR1UfZMi7sMCqUF0YeCkp1e6QGikWT8fj/Ubh2ynkzFqSGq0MCT9otqmZzKgZwiZDo3KHaFvgVKNjZsPgW20lxkt2dtojUUCyFbHA03JekY2y2WLSW7K6/YfCEUdkrEOHrXLNH2LD+oa7+EqwjRiCd8WuREMnQyvBLNkwjcPdHiPiIMM5WQJFic4JowiEghujwml7j/xdyKpDmNfnrpXYSCWB2YXbY54HnaVzH8X5ZihzWJKQrFxzuhFxri7dVE8j+Agg2hNABG+9BkkPOrdgRmZ8vtFaHqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+oBNikfDESy9fcnKuYlT7XE56ZJWxnn4+uTtJUzJGkA=;
 b=ydk3wq250utzzcVUsIK+00BKoNT/CO8W7g2GBIU0IfPl9FVod/LCghfXF0Wpo9+IrCjewT3JdBezpVL5f+Dye4mDLn3iSFNpoDcHYAmFV6wedCuLDhWfe+wBMRH5gu696pDWfbdLwOeOL0sWC0NO6dt5UNsSAdrYpCFzmoAa4A/U7SaD8omxir9GFqzOSqKTxRGTwLL/QvJnO6VUgkNHEWLOn7rLHUqm37etVeim7vmFtRomLnOJtxxaMiKhnXPgPLfcVL8dwZNMDruPBGfHs0vctURWGgJI0JMnKT/Ww2DylMEPAlGCVxXKoYLPYQa5pJnJwgw/6ucBPdHmFzr+3A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+oBNikfDESy9fcnKuYlT7XE56ZJWxnn4+uTtJUzJGkA=;
 b=j4U/yktn5ecVeH6/YIUJUNFCVEmjIAfP0TI6n56HaG80fUWq0bg2qv9mdnx8dF23NyPAjFY2Id0AwDFYTl8s1Ud1k0w8XBH/LBllM6hS0yppo43N6QbqDKvJrTnZJUUCWE1nB8JbWQDtTfw3R9KD/nt1JSLqNTWULjFmENbLiTI=
Received: from CH0PR03CA0051.namprd03.prod.outlook.com (2603:10b6:610:b3::26)
 by MN0PR12MB6031.namprd12.prod.outlook.com (2603:10b6:208:3cd::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:01:08 +0000
Received: from CH2PEPF00016D4D.namprd02.prod.outlook.com
 (2603:10b6:610:b3:cafe::ae) by CH0PR03CA0051.outlook.office365.com
 (2603:10b6:610:b3::26) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:01:08 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4D.mail.protection.outlook.com (10.167.244.122) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:01:08 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:01:06 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 17/38] iommu/amd: Hold the device mutex across a page-fault report
Date: Fri, 4 Dec 2026 09:56:15 +0000
Message-ID: <20261204095636.335222-18-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4D:EE_|MN0PR12MB6031:EE_
X-MS-Office365-Filtering-Correlation-Id: bb7c60c7-ac1b-4690-371b-08df51ed8480
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|23010399003|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261026121527099003|261022105027099003|261026140227099003|261022075727099003|261022113327099003|261009223027099003|11063799006|5023799004;
X-Microsoft-Antispam-Message-Info:
	VH6m9RkmOGZiZyCmn7pRge2BlS64eZq3AYx3+jZT/ux4jaisC/8q9DVyzhUaNHOdjys/aLvCukEo14Hgpr/RnLSAANgyxGKYit0djQD/zGaGzQhORcac5dMPMLrXaOXNxZSbVU5S0YufvTbpOdKe1PDRv1Q0OUO0xVU/0aCTCb28BtiCU+9pM4M+cITamDhPhHyt2ZCCcjVdn/6cYjCOKthALSOxez8P2VygIVNdBfSEaIk7iLW2aawtQBrPYiV5K2vCVP2Y9k9XBEU4qnTbJQJADswgklKoMp8lVGu/qXufFpZGXN3BfgDZKi2FdRLhE0frf5/VsiNvh9JYQ2Sx/KbVu9d9CyVwOhDI5s2Vi0d1mdIvQilfbmZ0TWQEXPnXfZI/ZDDrpVxgjy4uEgSTB6CnmJUp7fb8GdmZ7b6HRlAqaZbm2wr53eKcr580XKmvtj/ilgmarF0EAxXTxAFj3mBfN9ElMg8tIvo+QiVliDpx0lCuKJlVaXmOvHl+7TxZ4UJWTx+kL+OXt8IDDJpq2nrnvvsItu4p6+aMI79pt2yQ48e6sRlS8ce5Rg6D6eBMnS4d9U33OI35CfaUTDL6lA9kb3gmhlLYL2hGICTRdKNHO6SAG3162YTljb/QSId2niKXVua9h1AW+G5kzVUlkUq2bOyI17DfmBfaoZ0uqIY4cPOiiAYFdFOf3UG3NAbN
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261026121527099003)(261022105027099003)(261026140227099003)(261022075727099003)(261022113327099003)(261009223027099003)(11063799006)(5023799004);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lywutjktHAaVTib+zNt+jzqU+h8M7vtZuu5J137sm8IS2TAYyL6RFh8546g0rWCaBy2ecsyAjX+o2Pp+ANChOAgXQ7XqPsQqAf5lVquE40Q/Up37nzPh+o9RLJC0YQBf47MJ/2zTtzuZvvEuQTcGZzk7gAOL8js5v8237Luz43nT+EWNCUrLwaKGYzMBw/hb5LKQt0CK1kdQwLHNYKNzrq/a+FNzoykUPVJ0DEshvvONbu6NKEEUo9e314JRxNGq5RlEwan570fEyes10o+wXNk3N7K9syW2WELFfWw2T5Xohs3jg4q8Vynfcu7cwtdyjbSLYJSjybHYvtVEcW0CS8Xpqv6ug9KRoV/d8pehRQWaYqEDasHh7NZa6k5Q1Rls3yURGx5BkZRVOnxu+N4ZkbBMUiba3sNBMMUx6y56vO8mUI3OX8nS3g4CgRgpPCJS
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:01:08.1685
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb7c60c7-ac1b-4690-371b-08df51ed8480
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4D.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN0PR12MB6031

amd_iommu_report_page_fault() read dev_data->domain outside any lock and
then dereferenced it in report_iommu_fault(). detach_device() clears that
pointer under dev_data->mutex and the domain is freed only after detach
returns. Nothing prevented a concurrent detach from freeing the domain
between the read and the report, leading to a potential use-after-free.

The fault runs in the threaded IRQ handler, which can sleep, so the same
mutex can cover both the lookup and the report. Hold dev_data->mutex
across reading dev_data->domain and calling report_iommu_fault(), so the
domain cannot be detached and freed while it is in use.

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 49bb0c23868d..b35001199d58 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -836,8 +836,21 @@ static void amd_iommu_report_page_fault(struct amd_iommu *iommu,
 		 * prevent logging it.
 		 */
 		if (IS_IOMMU_MEM_TRANSACTION(flags)) {
+			struct protection_domain *domain;
+			int handled = -ENODEV;
+
+			mutex_lock(&dev_data->mutex);
+			domain = dev_data->domain;
+			if (domain)
+				handled = report_iommu_fault(&domain->domain,
+							     &pdev->dev, address,
+							     IS_WRITE_REQUEST(flags) ?
+							     IOMMU_FAULT_WRITE :
+							     IOMMU_FAULT_READ);
+			mutex_unlock(&dev_data->mutex);
+
 			/* Device not attached to domain properly */
-			if (dev_data->domain == NULL) {
+			if (!domain) {
 				pr_err_ratelimited("Event logged [Device not attached to domain properly]\n");
 				pr_err_ratelimited("  device=%04x:%02x:%02x.%x domain=0x%04x\n",
 						   iommu->pci_seg->id, PCI_BUS_NUM(devid), PCI_SLOT(devid),
@@ -845,11 +858,7 @@ static void amd_iommu_report_page_fault(struct amd_iommu *iommu,
 				goto out;
 			}
 
-			if (!report_iommu_fault(&dev_data->domain->domain,
-						&pdev->dev, address,
-						IS_WRITE_REQUEST(flags) ?
-							IOMMU_FAULT_WRITE :
-							IOMMU_FAULT_READ))
+			if (!handled)
 				goto out;
 		}
 
-- 
2.31.1

