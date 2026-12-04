Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378329;
	b=GM49myrYfy/e0psdh+5mAP+h0HQ9SoHLz9PQhcifadfGSDKcsiW2LYE34xpRLGepN/W1
	 MenaZa6XaPnSuY/65zbcvz1jp92c533QjRHpqL0VnxrUd00ydhN3SPLlDRA48JzOpwXog
	 +VDxZU1iIC6B8XmObXHLWQLKMVzXFvqhCnAwPRm0Jesn8Zp+mvmMA2xFBHR0XprB9vjco
	 2ecjUSNoaKQdm9qUjJ52QtHd+0qe0B/6s1ku+zQgSgsEMSib4XbRcEMdtQa8DPbwSI8HC
	 tGewzrdl0ivVXlO9YbdQIhds+ldzEMTintMmQeRwpeT+cUZF6MregWktbMWw3484oWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378329;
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
	bh=WEnMFKTfZE4CPOF7fM0TRGj5SezeX1PT32vtkOZVS+A=;
	b=UBcH4kylpU8OHW9Fw6TWRtj2iN0AM4Dgo2jQybSS4bV4gFD2wyn9WrPg8vGkTyapcHsr
	 KzuRsVwL7msvhWUQ4xHVZzIZ5DZRX/B5sTKOBNUQczF8mf+ZEaJ77zjtKAtAJp+ACObdK
	 ILV/YlibBfrW0GsGl269mUZ3Fp8vNYdvN0SgsKhHCOcM9XR42lVFbs0LYLvZ1Dkq7ZXt9
	 64tiRfRA4qOJzcaHwXbjYwZx7KSbF9nZi57J45zU1L4/0vgGghQY448gIORZBQlPQZ+/x
	 kAJ8kAjar8o7+vMKP37+26dDqpOmEn4mLYMTJUUweYotPB3UHfH5gMqjAoI52FijAPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IVVNQZND;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.26
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012026.outbound.protection.outlook.com [52.101.48.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7013B606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7013B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=IVVNQZND
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SCQaYwN6w4FYCTjmwMnXhL+vkZUB2LsJE75mDbRacigrfAdhGnU4u8xSnJj5GU1eAPQbOyNkdoVgn/JbURrkwQvHCyH7qxC5Xx7UGrQ8N/ltfPxaHmvEotKuEz3GqAUp9avI7vmduB5KDyWY2jSsAizN/vcCQNWV5rX4K6xbdkX9NGW5UGrCQ2flcyBV0xtXji0jaTTMeFG3hecc00izA1sp77J7cO+C1pDDwTrxAxofXaTk/dO/jpfLdFrheFoJYGfT9gq2m2LyQbz8e0q2obVqB0oAemRuEQlm8O+unlIAyA7H29kyTWxII82qhK3S2JdfdxVDYSmUcbajuZvJxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WEnMFKTfZE4CPOF7fM0TRGj5SezeX1PT32vtkOZVS+A=;
 b=m5eODmlDwJqpxzb/5NRPwwGZh3ZYDk5LnDbx4ld231q6i0VtUXKY6eKfttouH54NalEjozsJTGQRq9hWL5UNr+Vb+6yHKVTZXUH0BXNynWiz5u7c89hKHxC5KMNMU0mGs1uP4574xCaqvLmN8RMzuBzDMx1rf846eV+OE3cN7afurBishOF8DYHo4qx1pPHWSkrC14RnY1PNcG8QEiULtvrG8MpJtKhPVv9XSHTLBc1vSphPa1iq6c1yAtxfQES17YOXD4I+G6OG0N27ZkVI6i4ZGmpvEW9cJRspXwLfsUEvUqyciEhcndBjySK8s2nNZ6orme/YN4S4vkBMhcFZCQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WEnMFKTfZE4CPOF7fM0TRGj5SezeX1PT32vtkOZVS+A=;
 b=IVVNQZNDM8IJkVpQ8AX3xATPNks0/xdeNTAZ9jRMeJ+oHzarlbpkaU7hHudaFXAmE/pULsl6gDFWBb6zDvuQsIfdtYHUKa2S2ocNrT4gD0A5N1IoMBQxjXY4OJCRH5nMlOpvDFqVcl9CDxAt2W5EzzxafLGnDdUkWKexgw62n5M=
Received: from CH5PR02CA0022.namprd02.prod.outlook.com (2603:10b6:610:1ed::8)
 by CY8PPFCF459EC28.namprd12.prod.outlook.com (2603:10b6:93f:fff6::547) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 09:58:46 +0000
Received: from CH2PEPF00016D4C.namprd02.prod.outlook.com
 (2603:10b6:610:1ed:cafe::48) by CH5PR02CA0022.outlook.office365.com
 (2603:10b6:610:1ed::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:58:46 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D4C.mail.protection.outlook.com (10.167.244.121) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:58:46 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 03:58:44 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 08/38] iommu/amd: Continue the completion sequence in SNP kdump
Date: Fri, 4 Dec 2026 09:56:06 +0000
Message-ID: <20261204095636.335222-9-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D4C:EE_|CY8PPFCF459EC28:EE_
X-MS-Office365-Filtering-Correlation-Id: dfdfc45b-9bc4-47dc-95f3-08df51ed2fdd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|376014|36860700016|1800799024|23010399003|11063799006|6133799003|261009223027099003|3023799007|22082099003|18002099003|56012099006|10067099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	6q30zZopCKWdYAPleJyI75Mhclc9q5b/v8Nv8oT99DyiC4vcC7wqeynCfhQK2eJ9Kv3yk+2F7bMJwEqiq36oPHLmVbo92EZquRIvRebIAlw9Z4t+AdcsxYdPKXhTktR2mPxIQ5rWFfzllwb7p38VjVwLEfmanAQq4YDmVaLrsH0+CtVlAwE6M5QI/Mea56KPMkyExB/gl5jnwU6fL/aUyTcVlKCiFOk05UEBCp3ijZe5GL18WUSje1HURYBbgs6vJAYd97U25QCkWGeXrEC0JIFnNbxYfgCPh26ypB2cz4O79BGoX8LAYcrU1ZtQdduUXD7lUAR9+xxsoL8NYR1NMMtco+JWI4r7KuaTdIfUt5kaAZ1aJC7zvHZDwFJyp8TcSddgV0SsoPpWuGYNQQNL91nvaPyZQ4tY/HHe1vtL3RFxiWuLHGq9/tg+fojLToNwevw9U0QW0T6tVYl0ocWPqS4xZfEGdYJ0gBYFTpNvVwc5q6jvFFMhmdbgPHT9h5aCNVAd4QVuZ5IwKA2H9eZ8Nqcql+Y68g+vpLkt704i23uB25v8l+I0FZbFUSOuzDh9CJqULcFfSU1ZQUMV25gTAPi+Id7kNGrPKnJyHkMXLm7E5+SZUJMiSmcDJSvT5Bjrz87nsiWvVpqT0zS0qBtvVVPaRa8dkeHzt+JuEa5nFQoQh59/qPE0lz6FSal9FSMZtOoq6yrjudlWQfW30jSXfg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(376014)(36860700016)(1800799024)(23010399003)(11063799006)(6133799003)(261009223027099003)(3023799007)(22082099003)(18002099003)(56012099006)(10067099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ePCXDPQ+d6WSXIyLFuyKAp8ycqFYk7zvYIarjWfjlY60EJrb1+uz0JpHkYTcO2r3Qqm5XspGvFFvr6ZbigAydttDvZZeRLAgSA2efwQBvYFySbjrOWT/gzJECYTOfXxvM1y0TLQ4uSIf6FoVmXPKVnaKSUbMgAoTEdti5GnfoxQAeFLu0QIaDvEXDm6ePfOBhSZskPYtGkkqog0AyNHLqvyHTjjjyVUnVCQLyoJ3Jm8wotOIW+fw6MT1O9av0tVFdPEVN4dA0uH0qTZaht7xzbrs50fUaCTQknypoiDSooRGQiurUpnxJX3MJq2KUU3mx14GXx9I/LcoZ2fR7ipI7WwftlpVd8iJrMgd9dCchTZY9mumPDo83oCzaeVyQYKUM49ZOp8e8wAjr1WX3Tk7E+R5ehHyLD89rJTWakb+RSw1VGW1mXp7OHww96T+FqLE
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:58:46.1509
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: dfdfc45b-9bc4-47dc-95f3-08df51ed2fdd
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D4C.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PPFCF459EC28

SNP kdump remaps the previous kernel's completion-wait semaphore
because the completion-store registers are locked. That page already
holds the last sequence number the IOMMU stored, but cmd_sem_val
starts at zero.

wait_on_sem() returns once the stored value is at least the target.
Until the new counter catches up, every completion wait succeeds
before the IOMMU has executed the command. That includes the cache
flushes issued while the kdump kernel adopts the old device table.

When the old device table is reused, sample the semaphore after the
command buffer is disabled. A completion wait fetched before that
can still store a later sequence number. The old command buffer
holds at most 512 commands, so continue that far past the sampled
value.

Fixes: d2a0cac10597 ("iommu/amd: move wait_on_sem() out of spinlock")
Reported-by: Santosh Shukla <santosh.shukla@amd.com>
Cc: Ankit Soni <Ankit.Soni@amd.com>
Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/init.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 2172d96e536d..482d8b6a631a 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -3068,6 +3068,20 @@ static void early_enable_iommus(void)
 
 		for_each_iommu(iommu) {
 			iommu_disable_command_buffer(iommu);
+
+			/*
+			 * SNP reuses the previous kernel's completion
+			 * semaphore. wait_on_sem() returns once the stored
+			 * value is at least the target. A completion wait
+			 * fetched before CmdBufEn was cleared can still
+			 * store a later value, and the old command buffer
+			 * holds at most CMD_BUFFER_ENTRIES such commands.
+			 * Continue past that range. A new page reads as
+			 * zero, so this only skips those entries.
+			 */
+			iommu->cmd_sem_val = READ_ONCE(*iommu->cmd_sem) +
+					     CMD_BUFFER_ENTRIES;
+
 			iommu_disable_event_buffer(iommu);
 			iommu_disable_irtcachedis(iommu);
 			iommu_enable_command_buffer(iommu);
-- 
2.31.1

