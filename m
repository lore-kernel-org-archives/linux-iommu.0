Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378291;
	b=szU6SwrTm7py/2a/pe16Xq6Io+4Mh3aZRLp69exNJSpnOpH7LQMWLvaASZYbnDJ58haI
	 dFNvTIzEjV00ghnQ6ecDE6ZsTYfHcQpPKsC2hfOQkiHRaOquyVfEys+K7w3tsXguuvr+M
	 E3HA/TypHV3OoUqtXaQl5twXqOknX+oyqK6x9rVCavOJvqNRvTcpgOkVfn7Y8GyzvDN4D
	 NCnj98GabtdC87mdArgm1WqFWuNcl0350tws7QOjFMWrpb7/KmpzlwciVjNWhioR7kHy2
	 9vh71CKJuj3jqXFSqewkJX1DVJ6gxqKYqoojD75cs2+uLuxMAyRXWk6COZEAaS5V2Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378291;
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
	bh=0Np6KqFRIHV1agEhdvXaiR7exoOgNF1D52Ao4YBGe6A=;
	b=fSlLFb4fUiVyhKuUqgMhpSTvycf1NyZAJ5XGNHXKzlP6dO3oIyN7vb/o6r4Ksxc8dRMT
	 c2twUXgCplw2xCwD8gI7pivpw/CMpAzdpla5/xcI2YJNOipMNWwBWqK5qItiSS5j9E8aT
	 lkteQ/mbs/PjP/7hJWbqm1xi9xWpr4S/g36UnxhKU6t/W7tWO8U3umMS5RhAKOTvPWlAq
	 ZB+n9xtEJlOVWNQEDseB+bfM9Ev3rpMnIiATIUQOg7MaLqJ2mL8BA/CAwJi4aKbJEGBbu
	 rvpyh1qrEpTk754ATMjCbeOwcvmM/Lo99zEoz2YXa/9yKE/iLzhvfRvbpRp4QoGyfZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="V/O++hpW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.43
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013043.outbound.protection.outlook.com [40.93.196.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7C7606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD7C7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=V/O++hpW
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QCrrk7xY4A4L2iTyQHZJdILwCdt/YNi6tdT0AZMrn+Hm2y4snvj94FI5v9npVEBb0Q7Lsus0rlMJLe6tP/oRy/gGhRkSLZ8/V7Vz8lHhbaRcDyWbv+O7GND2xwXNow9x3nm/YfMj22azp4JuXQVIOvbWvnw6L3Ox1GoJWQ+qfrPmXznBuEqSruvtp/wjx7n40yX+TAOLFBgPkXh1jZKE0jPeI8FHmFCIjFEoTl/qDmf50CKq8pWAZGWDKeIODvL8rZ7gsFRR9eifA+9CsawdDvhHOB0O3fxHdQGPm10EeE1G3bL5Q44s+JlqdeFIYvNYFSlUcgibvvNEXSW/cP+0Nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Np6KqFRIHV1agEhdvXaiR7exoOgNF1D52Ao4YBGe6A=;
 b=HIZq3B6HpcgzEpJ9wWj8LFk8qqwTwqP7ZbRMnaVybELPIxqwxEJXWe/08hkaGSkSCwdYWWd3hsYl9KXufqrEh0Hsnus80jBVjUA9fdncEWHTIVKb5erpBDLg8mp2eDdV/C86W5aF/CzxJoTvsGGAH4fw7v20EWJATdojCaMaZ1h+9BkrSQY25BEoad2Zwv5AgX1aInVyqewC5W9h1bxEcvBy9MvzqV1fxxf5osBmgJttHgToNHAUfRd5bWFJmPt2kpsrXLa03+Zh6avPEyPBzfquIABF/W7jrIqZk7noZO78jNBANOeQzDkLciLjHE0UXicRTInkbafsG7z8TJr+hA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0Np6KqFRIHV1agEhdvXaiR7exoOgNF1D52Ao4YBGe6A=;
 b=V/O++hpWX90QsI5XqDM+WGh6tRV9Y8EeGpGYiU1Jo3niRu/f+YqDV6CMz5AUAZkgE+9rcD9TjzTSr4NF3uInK7y91QfmD0MHuUuVeYh1g22/vgBtFMHr/siRzPBZnzXCmORfL2gim49Lv644J5ZrQ3RW9rx8p50MWZ8ju/2L3CU=
Received: from CH0P223CA0028.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::25)
 by DM4PR12MB6446.namprd12.prod.outlook.com (2603:10b6:8:be::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Fri, 4 Dec 2026 09:58:05 +0000
Received: from CH2PEPF00016D48.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::6c) by CH0P223CA0028.outlook.office365.com
 (2603:10b6:610:116::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:58:05 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D48.mail.protection.outlook.com (10.167.244.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:58:04 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 03:58:02 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 05/38] iommu/amd: RCU-protect iommu_ga_log_notifier
Date: Fri, 4 Dec 2026 09:56:03 +0000
Message-ID: <20261204095636.335222-6-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D48:EE_|DM4PR12MB6446:EE_
X-MS-Office365-Filtering-Correlation-Id: f3c52535-e539-4ea0-d04c-08df51ed1750
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|1800799024|376014|36860700016|23010399003|18002099003|22082099003|11063799006|56012099006|261022075727099003|261026121527099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	Iy4ZN4aH7d0TQlCI/NwDAtZ/ljT0KC3jjMbSOCaPVnfbfxg9pybmJU7AwL0ayyRhPcbFBvj/ZFbysAIqjuNQXIVTO45aNyzu0HYazdKOyRHRBMeFsFOy19hvPR/vKMdC1cTdFavFp6YE3z8FlD+FJx4d3SLIMfdW/bLQhEgLs54ZdRfEQP7IlhYR4J8VDl3bBglzIeofY+J6wXoAF9aaTpO9AfYkdkoyptLspF39hV2bflXeF4zJB4jfZEzixCIBSX6fKA6Kse+Z1Tuv4HUTBBJHuB6pciXljGEcEHEYiO2Xu0Kk3JDiznMtqEj+Zalt/vyXOWSCTh1z10nN7FebzRb7vEJ1aPWcLeaEAfiQNjb582q+p7SV5fWb/z17mBiGh/K4mlYN06bLqovWZ8bYvHA0/WBYIIROpe2TZY09g8ruCKUOVtSsRMvGYIS7gYswuxhb0q4acpXxJVmnUPHR9FlYSqeDI66g8EZAGxR1uff5n8rplurDAkBNLEaxy3KHz15wjCkN46g0y8E7i/i75XxN/ofKgw8WrDXd3D1PqD7tbNANT+feuVx4DqZaZVomUHEUTrd7KRLQQfWYvw3OEM/+bKLziccJKg4yuIIvdsAahcYfHpEIHThLkqpuCl8GmIBAGgXF1tjD12gV+tSKo99ezzXiFmYILBGYY+RpLYCyeeZDxZ6NE0Jb/0RKiUsfDCW7OA+SO5H+HPhP4Khjlg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(1800799024)(376014)(36860700016)(23010399003)(18002099003)(22082099003)(11063799006)(56012099006)(261022075727099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Qa3CxryKQJYcTqFiaVtqVZIs8Cf+y7gEf1yI/y0aPcKXhddkRBIBWNeQA/pUoz3BjkqAWX5VIycQwFWRQ0KiaSjc9rG3uEiExzM5DjIIHmrvtkmNFDOaylOblymqgsp0ufHSk9u3wzkq6XMmlcmYwCNAyOp4WQf0J33CXERzz/reU6jeJ2T3unCQtsAwFUweM7JulV4hSabVA8i3gsDMmdIWdv/Okk7kAlRqSwsX2xM0zxKpojh23z8lFGdpjZCE/0hMzH83ZaETSgJI5avOqL4pTQ8TMzudimgN2MhOUU0ri7wycGA2ZxEigni8pPE731sZxgCdKGOVfP3dnsNPrL6FrORl0sLB7sTxp8Qxk4BNhJUPcKJMlkX789a7ZT2G07mYYpFsxsob6evrcB+5LAWv9GFSdM6lDQPYbpA9KZSwxQ8QgEkGHkLGcXv0e9xc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:58:04.9644
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: f3c52535-e539-4ea0-d04c-08df51ed1750
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D48.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR12MB6446

From: Li RongQing <lirongqing@baidu.com>

iommu_poll_ga_log() accesses iommu_ga_log_notifier without an RCU
read-side critical section, so synchronize_rcu() in the unregister
path does not wait for an in-flight notifier callback.

Use rcu_assign_pointer() when updating the notifier and
rcu_dereference() under rcu_read_lock() when invoking it. Load the
pointer once so the NULL check and the call observe the same value.

Signed-off-by: Li RongQing <lirongqing@baidu.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 3b087c777121..6f1f27053703 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -1035,11 +1035,11 @@ static void iommu_poll_events(struct amd_iommu *iommu)
 }
 
 #ifdef CONFIG_IRQ_REMAP
-static int (*iommu_ga_log_notifier)(u32);
+static int (__rcu *iommu_ga_log_notifier)(u32 ga_tag);
 
 int amd_iommu_register_ga_log_notifier(int (*notifier)(u32))
 {
-	iommu_ga_log_notifier = notifier;
+	rcu_assign_pointer(iommu_ga_log_notifier, notifier);
 
 	/*
 	 * Ensure all in-flight IRQ handlers run to completion before returning
@@ -1075,17 +1075,21 @@ static void iommu_poll_ga_log(struct amd_iommu *iommu)
 
 		/* Handle GA entry */
 		switch (GA_REQ_TYPE(log_entry)) {
-		case GA_GUEST_NR:
-			if (!iommu_ga_log_notifier)
-				break;
-
-			pr_debug("%s: devid=%#x, ga_tag=%#x\n",
-				 __func__, GA_DEVID(log_entry),
-				 GA_TAG(log_entry));
-
-			if (iommu_ga_log_notifier(GA_TAG(log_entry)) != 0)
-				pr_err("GA log notifier failed.\n");
+		case GA_GUEST_NR: {
+			int (*notifier)(u32 ga_tag);
+
+			rcu_read_lock();
+			notifier = rcu_dereference(iommu_ga_log_notifier);
+			if (notifier) {
+				pr_debug("%s: devid=%#x, ga_tag=%#x\n",
+					 __func__, GA_DEVID(log_entry),
+					 GA_TAG(log_entry));
+				if (notifier(GA_TAG(log_entry)))
+					pr_err("GA log notifier failed.\n");
+			}
+			rcu_read_unlock();
 			break;
+		}
 		default:
 			break;
 		}
-- 
2.31.1

