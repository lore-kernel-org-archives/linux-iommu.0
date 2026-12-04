Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378746;
	b=vobe3JO76R4oL9A8f9NQPcyXEMG52Q1a1rqx+q5S1nXrL3ANJCSh18I7BQoOtJjrM8Jc
	 BJzpX38UaZVYV1HCmAkIuro+EgZB9bak2sxK98d6Dvs9d1uM0AWjmwPafwg7p+W/bvSJE
	 yq7KFhkxq9ZbzCStTXSMp87nWdTLbH0JEicQ8zcUsxP48/iIY4QzmaHCmPtXR63XLrBAh
	 FL9GlPVPQGvbQK1pHrOVsftLqFJ9Ad/SC2ueRlnD/ukXlTAB8ZJw+k36fwDmehDst6pU3
	 voraQY51OS3NzW4AIzdL4SgwqqpbnXXslhr7/tMpruyzXEj5liEl6amvU72rnLndQ6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378746;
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
	bh=3sEcyYrDBfOwWJSUPmjqj/4QiQEKxUPpP61adJxFqYo=;
	b=cMfTs0NHn6dtESbU8MZMzNyLlpjSQ2gDIAv4R9ZSjXliXpnJBPl0mqDvvvtwQHSBGFah
	 fzbKtkKLzgHJiREwecETLoKYwAzOezoWebj7f+7FrWygE0/JqtkYGekXPqrpyIJxSbYA2
	 50jx3gGt1T5p4x9nviPRjSNDCxpWRG3IizQQ9P7esU5PcQ7nnbftW4RoTBq3btsxM6At6
	 rlmNMfg4eifpcNwtYaC0ROEF/Or2k2Nl1btMzBsY52Fr1OQZKwuDLycBJPMRktGFmkDzq
	 IYxBkk0b4Kc1VoMYY+QBjUC3hXnzM0rUNBhEVSVF6ioAev2b/9+xLopjGKC8NtRUZ0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xscmLazY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.43
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012043.outbound.protection.outlook.com [40.107.209.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ECA0606A332
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ECA0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=xscmLazY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LZlxUD3b4d72rO4ILBelM51J1dA0zEBsANlnxCod/X4kpbpFwv0IfyqBI24b97Jh+cnoqsacUEMMLI8UTFz5slZj7m2E+qyq0Wzy7oPPf2Js87KBfC/Syi0Gj/609a8/OGNLR9onX1hyWp3RAMAQKObD5aui1BiVbFyKPKe8oCgynL0MUnXWJCDmKaOOt5awbGCpHo3rSjlP/Ip6nR+CuU+fRNSU1cWypezz3yHBlmca/tB6MA0BCrYlMhwaxlb6cMQFQROPRZWcxbNuAajWqknKN5xng2g1SOdOfWoIlk39+NeF48DZnHKDftSj5XK3o5EOQRMz+snonETYuHrleA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3sEcyYrDBfOwWJSUPmjqj/4QiQEKxUPpP61adJxFqYo=;
 b=vNkh7dIXtQy4p+93zYYzYiX0E6DeGArBBVr+dDoA/CxBwY8v5MWCgcI2WrmfX7bzjIJrq0aUdzSxC1gWRga+oO0Kwbcd3QAzFb2IBKbwozRZ0Fwwass7sxBwQNGkOYuP63oSpjoAmt5X43pMgnv1jwVz+9hYR5iZdrziRlOjdU7AQ+f1VE/5ImgZwQwJSbwCWkZ0wAKtCmoh5xBeJgSy1qFOb0/HJFSUdKbCYXbC0/RXQARnSGYAR061mt3Nb83uOnUjKLm7zuleribwc2vjSy5Innf4Ymlb3MDr29uMhqNdIE5V/4ynlLXWiNGUKwU7AAJvPYKe4gEdfmBJQL8lgQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=3sEcyYrDBfOwWJSUPmjqj/4QiQEKxUPpP61adJxFqYo=;
 b=xscmLazYfF2pEGQHam5VHNua19C5a184akRvcxpjh/Dk9iTm+2xyWX1Q0v+z3yejTxAV96LXHtqxGQVAE98fDi0hpHEPKg7X/jSQeC3Oawsf/roXlIsSqf5uhrUDfEKYZX06bYla+6GbVNP9vWRfDU8X6oz+ElY+G1JESxEsC2I=
Received: from SJ0PR03CA0300.namprd03.prod.outlook.com (2603:10b6:a03:39e::35)
 by DS2PR12MB9685.namprd12.prod.outlook.com (2603:10b6:8:27a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:05:41 +0000
Received: from SJ5PEPF000001CC.namprd05.prod.outlook.com
 (2603:10b6:a03:39e:cafe::7b) by SJ0PR03CA0300.outlook.office365.com
 (2603:10b6:a03:39e::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:05:41 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CC.mail.protection.outlook.com (10.167.242.41) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:05:41 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:05:40 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 33/38] iommu/amd: Discard partial page requests when the PPR log overflows
Date: Fri, 4 Dec 2026 09:56:31 +0000
Message-ID: <20261204095636.335222-34-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CC:EE_|DS2PR12MB9685:EE_
X-MS-Office365-Filtering-Correlation-Id: fbe2981b-d9ba-48cb-2804-08df51ee279a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|23010399003|1800799024|36860700016|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261026140227099003|261022105027099003|261102123227099003|261021121427099003|261028144727099003;
X-Microsoft-Antispam-Message-Info:
	+lGFs858ojIgLtYz5qz54v/tsK+srALWHsjQXLfc1eK8LmmgT8iJyvGABExjM1E/W2K4+eMWG0iBi+18OvifMTsPfBEbj5ijzVNEZ81+dVHbMWeHRG3g/2QKXcxcXcXJ+XOW2wyNmyFioJbrESAGNS0yIa+HrwXZ9nFBjjVCSZDkZpAvjVrCi5+hlWdAeteZwWitXe5A9oYODRq/QsNi25Yi372aryFHOA7wLokUp5b3ssl22pw0bJCEnC97kD0Agl4ylUk8GTlWlYWUqfSFt7+Z5T8u2FaRjfUjM0MsfPhA166jteWqjTVYJIYIiJ2yfVMZXdC0ratQ6zEW4judhjGcSo8V4EcrRUeUT3Nr60yFBJzB/zDCBodG54U0997jl6I01WQNocgfbnz+JcwL6D0WgzoDm91XqpY281gr3HbGzEtzyqwMIYL8Hnb7Wgx9PGCosJTyxQuKDFlivqMj77/h8EJhhzMbrCKlTptsqkk2Us3JN5QR79LIGGLYBpnX5KeZdoHKfJO/UcsdaT39att/tQCi1rTXc/T18qphUqdIvTMlV6DsNqxZohYBHGB1N0frVztd+kj6WbUANjGwmrVxx0PrE4FBPIhj9iuvrr6sjkoysUKa9wMBqA/sVPOWe3SaHbQB1meMaFie0PP5lYVHWZkU7WgYavaMqJmE6KwGkiCXDxuh6pFUhxJoCw/KB7ezWGIM/KFgzEcFgcJFmg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(23010399003)(1800799024)(36860700016)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	derWn9t2l75nNAOkcqYlNUy3VQJOUShKwgWJeNsbkplTkWk8u2QixkKzL9k0tP2Bz2/hWLp/DGZwdx41m4st95LCIrOjHOmkxT7FvUmsTLxQxJqjwWPfUyI8mL5Q7ZFc3iHLHYm6gdRSe734yf+D8JryR6Xd5MG6y4ACBLV1UvdaE9mZjUsBq7w1DiMhXe/1nAESN+K1kbt38IQ2y20z8vYaWt6QpsK1MQj5D1Qm1BMfc1LCAvMJXVrFZtGwBCB4SJ11Jf8zz2UZajEisfJJcFcipupv4E5hY4Vbw8Ral+iifJeO5wsM3v1LUZjkRy+jmpIHPqOd30fg+FIKkwD+sKjCJdHVgVbi4ymJZ9GthQdKUMsUHzPMB5VkHLwadS2oRcDJbskzN4+wnSoY7J/O/6UctOORXi44NR1kfwDfSGA7FXhNuaBFZfPom+43nsSZ
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:05:41.7723
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: fbe2981b-d9ba-48cb-2804-08df51ee279a
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CC.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR12MB9685

An overflow drops requests that were not written into the log. The
IRQ thread consumes what is still there and then restarts the log.
A group whose last page was dropped stays on the device partial list.
The next group that reuses the index is merged with those requests,
and the partials remain until the device leaves the IOPF queue.

Discard the partials after the log has stopped and before it is
enabled again. The handler has already polled every entry that
survived.

Fixes: 978d626b8f1a ("iommu/amd: Add IO page fault notifier handler")
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/ppr.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/iommu/amd/ppr.c b/drivers/iommu/amd/ppr.c
index 20ad2e46b240..795e31735fea 100644
--- a/drivers/iommu/amd/ppr.c
+++ b/drivers/iommu/amd/ppr.c
@@ -59,6 +59,21 @@ void __init amd_iommu_free_ppr_log(struct amd_iommu *iommu)
  */
 void amd_iommu_restart_ppr_log(struct amd_iommu *iommu)
 {
+	u32 status;
+
+	/*
+	 * Overflow stops the log. The IRQ thread has already consumed
+	 * the entries that were written. A group whose last page was
+	 * dropped is still on the partial list; discard it before the
+	 * log restarts and another group reuses the index.
+	 */
+	status = readl(iommu->mmio_base + MMIO_STATUS_OFFSET);
+	if (status & MMIO_STATUS_PPR_RUN_MASK)
+		return;
+
+	if (iommu->iopf_queue)
+		iopf_queue_discard_partial(iommu->iopf_queue);
+
 	amd_iommu_restart_log(iommu, "PPR", CONTROL_PPRINT_EN,
 			      CONTROL_PPRLOG_EN, MMIO_STATUS_PPR_RUN_MASK,
 			      MMIO_STATUS_PPR_OVERFLOW_MASK);
-- 
2.31.1

