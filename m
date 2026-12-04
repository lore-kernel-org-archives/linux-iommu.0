Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378456;
	b=mAD+syWfLRfESNCSmwpe9Ma1lVVyZy8U8Dy4X54ZIYgu1UXr//OtKQFcTabUH7L+fW8v
	 KQcmnVTDwEyGqyp0D13SDP/swYrjZXVe8TAQ9Y4KI0KkvgNMZElD+Q1u8WGdjKiAPSpiZ
	 gMNF5G2lyMwFuDB56l3/5b8R1Im6Yl93wr62ahnlMuywaCjvLSc+gKFNGJz71/bBaPyz2
	 Bm32oXHmkhnqtFb6cutsmoRed7aJLuUS9cFT+g6EOO3IgcjPSkQz98TRujPOi/kNJ2fSk
	 ZR0B4Eh5nPfrl8niRb9hU5Ieh7m0/oyhRblVchYzWL+rVySKcMOJYnSallvkUYtNJSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378456;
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
	bh=EsrI8icKK4/RPw/+ffUWM8J+gaEXmqvqoiBl3TGX6jE=;
	b=a5WwnO+bRe8LR0QlpizGnkvQLDRk3lGNBRbbdCbsf6mR8G5kib4FSLuB5NHfzEcb2Ufi
	 yzkqN9k1pQJqUh/atKcugMuWzlE58Q0WHYdrZvR3V27LQ/YEsDYBB5douSAq4wpFtluza
	 yPqcD9mVmn13L8Gg9bzm6arQ+CJDKKtsMOR2wO5c23xoPYVpkuho7hwbd7i7YAy5c8W7P
	 RTUdmNyfiP1wBVRVsJMIFZsd0UsFxoOiaJscUQLq185JX5g/YLAAc4Hndm0QLb37OhfYm
	 d8i2lT//qKfFZKfvCMhFL21yyWi0Cz73HFbh6+zFqQLRCii+CxwRhMg/ciuXtmK7Tqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ymKTcRjN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.35
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012035.outbound.protection.outlook.com [40.93.195.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F8F1606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F8F1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ymKTcRjN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DhuUaT3iokqIMJqb7mRpjJa30mSIyDw2PXQ1LsmbDpvVQ5Q9jDwU+iOcy89FAnG5WnPhPdrC+CB1GcKQzT7vOKy0smfL12oG+BZ0SyCChT4jPNRTUftBXLvZ/ZVbY+jpz4bzY64WfVXixT6DLpTniErL+rYj23t03+Sg+LDZyQMNE/PlXzfe49gXxk1SJKwkx01eQoEt/UUtyt49KU01fU4Mn6WwFK7ltk3lrT7xabjLryHDwVilGxGfAZWNNj7ZsV2G9Lvy0o02hnwVSUw2Q+mXHaa67gyCk6H5mi4oFycfHxWQp0zG8+iycxtXCuzDOUV7vGjXkifcnnaZ8mRwhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EsrI8icKK4/RPw/+ffUWM8J+gaEXmqvqoiBl3TGX6jE=;
 b=pMh2lllmRvyNJp5lJpXTZgRKitYA06feLuiI3aryGsmqMJKsl/0yX/cmNWRCI25pGE+HzFFtcpBsyHk04SJNtZUxir+tX7WT/XnwGJegsiq1b0xH/eAx/E+s95CYyoOMHPGHpEBWsvYy921eJ7WE/enrwxDBQf79VvIQTCjJl/33t/b9ZhREnmr+FsjqhI3X1AHgOEu5r/0ODQbECiBlM1/0HzVIZGbHE0gRbRiRB5GJMwhITRrB99Bo9W+9okcWFw6QJmMuAJZf8fUnDQUMZgszdTXhrqucYaezdCyce2Gk0kS1CkkAJ4j+qcHPrvi+SOy7HHVjgUYDDqnqrYgnLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EsrI8icKK4/RPw/+ffUWM8J+gaEXmqvqoiBl3TGX6jE=;
 b=ymKTcRjNLElWhFgJVMP3IrtG++WJVrvF+NAKrJIAgG7O0MiLHhW6jAHpRRwkQoSkqngjW28DiOEJU4J/BO7IHrAROlDM/cOgntYTebEGRURQzm888QltrVqeiH6s28rAz9c6OmicjKcElDrCsWWAf5wRJ9VfhVoBC9bmw2zxVLk=
Received: from CH0P223CA0028.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::25)
 by SA1PR12MB9248.namprd12.prod.outlook.com (2603:10b6:806:3a3::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:00:49 +0000
Received: from CH2PEPF00016D48.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::af) by CH0P223CA0028.outlook.office365.com
 (2603:10b6:610:116::25) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:00:49 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D48.mail.protection.outlook.com (10.167.244.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:00:49 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:00:47 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 16/38] iommu/amd: Clear the event log entry after reporting an I/O page fault
Date: Fri, 4 Dec 2026 09:56:14 +0000
Message-ID: <20261204095636.335222-17-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D48:EE_|SA1PR12MB9248:EE_
X-MS-Office365-Filtering-Correlation-Id: 8229b828-2e86-4e78-3661-08df51ed7960
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|36860700016|1800799024|376014|11063799006|261009223027099003|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261026121527099003|56012099006|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	g+wyjZYh0/1G92IV3c/bvkSJCMGtYnvzaomhgGci9uxFJrh7lwU61vK+bDl9s8nKvesAp6uRk5u1y8oVrPt9gcndNlQi6WMH+teamUSK/pupcsgJ5gZywp95jKdVDteh38atlUm9bT7FYB+TiyaCpMtvBiyJNjYGVA+LzZ2hoyVQSUUH1G+4gIxNOYYb6XpYiNCsaYyMBJD2XcR4sOzvuTOJz/kL7kHab0qIx+mH9asDigKNht9bUzYJuC2JEjyAyRdJae8nx8lywyif7x8Agfj3ZHOKSjIUK7seAKSXwh/hLdaGH37DJJtK/g7IMWb2Ds2HH6+uVY2NIXGuxXe418rWZXpjwMY4Pph3Ug+5j2e4iGNWB/ym2XkKSmeV7eB4t7MRL411H8ynB0EH29v2iPMPr788tY8DiDX1alh8KIfy/Q7HO7ajNN4U7Qm4LOe76gdPP1A1mq+MeTsn0vCt9TddM74MAZla52y4mVL+IuXTl7C7n65hhF7aRkldKdwHk1t4AARMF1kbbuF5qfIH3FBFHwLMcj4w96uCz6OYPiQVOBqUYbr+tGp6EpDksxFHeKik1rOzpDhuU0JAYszfCFXsTUv3VTqu0QtjdRc8lCHbkgs8AJfVBRQhO42Fg1lrdDioY/ET7GUACOsrq8B/+FBvKYtXiTkzu/OliyeSe/DMl+1SAASHFPM8uzV0F0Xhs5x9cy9o7DhqZQwFxIYaUQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(36860700016)(1800799024)(376014)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(56012099006)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FlH/cvT/XfQZvjtJy+71Dp900hVeGfDUYdJcKSUS1rqsNeT5FElnhObLsXy/CArDNP0truWvTb4gSUdjd1rKCSTLUqDZR4CWERAPrmmNzBfFwstsoSfIqswxlqwyZYuFyTOF1hOsFrEew+eXCORyUXEEr32i98o2hbKoy+wUT7cumtW/KX04OkJwtWZ8QrnutyzZkkjb3TVbcgDiCcklUgoIbhDdkc+/3y0RYa1wTTyevp7Q/KbHVSUmcLavMhopaxxxMKhgKPUBkuWCO0BinsvcgDdAeVgkV9r8lYBRkPrCXtqNu1OfgsRSrQsHlZaJtRHXsXXDPsO3yMoBQPZGl9mLSo5eZjQq/nCJmndpLT2ZATelw+3Om9lnaoGnnXpUNhN98kWeDNvCbMdTgMfqLgsNvg1JDp5DW3Ugt+eRQb+cKORArf/PwVVcv8RPzb80
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:00:49.4795
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 8229b828-2e86-4e78-3661-08df51ed7960
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D48.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB9248

The I/O page fault path returned early after reporting the fault,
skipping the code that zeroes the slot. Make sure slot is cleared before
returning.

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 3bf211107528..49bb0c23868d 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -932,7 +932,7 @@ static void iommu_print_event(struct amd_iommu *iommu, void *__evt)
 
 	if (type == EVENT_TYPE_IO_FAULT) {
 		amd_iommu_report_page_fault(iommu, devid, pasid, address, flags);
-		return;
+		goto out;
 	}
 
 	switch (type) {
@@ -986,6 +986,7 @@ static void iommu_print_event(struct amd_iommu *iommu, void *__evt)
 			event[0], event[1], event[2], event[3]);
 	}
 
+out:
 	/*
 	 * To detect the hardware errata 732 we need to clear the
 	 * entry back to zero. This issue does not exist on SNP
-- 
2.31.1

