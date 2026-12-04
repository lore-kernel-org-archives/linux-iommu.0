Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378733;
	b=kJ4toEZMYDbfyf4MdK29P9hPeARzm01qt7XIRERpkghR73UeDT4EdmBO+CQYKzixyFzn
	 VvIkxR1JKjcIV14WaNXBE/3xUAYCPVF5Jfg8PZoDFAvO2WoRMfZ1lwDYe1qwRl0QwJ4GE
	 hlrbXyUKExr2FpG0zZR3eqHcCEAhWn6wzExM3QVY1cKfwPrxu2cHlc2QtuQZtdKbmVvID
	 jvEzfKvoRUXHr+6/MCT77GepUirn9peSIzMhF4LHo3k/O6aYduIhAyWbv+Bz4xg5w6ssE
	 41Gvyad/FSDxp/2QODB+AFVxB6noqYqNfh8kv5mfVXzbJnRzQmVpERBwU/QzOBnlt9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378733;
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
	bh=9Cd4cEZsWwykS7P9VjAgV7YXNhAPFV73LKry7pOKaH8=;
	b=rtHhDvecufHYf55+Nfa4ApBrCcGlbYsjXX0BgMJ7uNB4hrA/1x+MHSO/K4481YezGPOF
	 6GtlW9dEHPU4iOOJMfISQpvhJ04MbgsBkdUH25ZjyFqT17Jfg9Bf20T6dAtOkf8gZqTXI
	 Iqg63i5JUP+vtftdOvqPFk4CmGdscEDr4aGUm9EPrijAOYp5sHV01PN4UIJmY9ANrnvyT
	 f92oT+WWTdBPA1ZoctXQVptUKLeo4r9/oZ9IVinMP8rJsM/J7e8+qdjvYfcxBtquN/prR
	 hXx5SGF7YGWybKjiInUAG4aTHLM1YFYRMbCORwInjZAyB2s5o0XzQ5y56D6aHteU+ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iGidz9L2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.64
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012064.outbound.protection.outlook.com [52.101.43.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DB3606A681
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DB3606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iGidz9L2
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oWrecWOcqV4yInI5yoA50XHba8NF0yJgLyNwFTBjicZ70Ez7blgAjGo7UnLqiS5nZtQ+MiNrUdyfsOaMP+cE8KjCubMwK4rtZZcS0rzdNseSYZ8Gbm1YLUMOYOjwW7cPftZeOWMf8lkrqi8Wuw1AZzqS+kWGy6+9ksn2CtE4jS34dB2B0qjoptvDEzLitE9bdQ2HecBDcigLxLSrIVJm3uarSaJ/6NVuEcFXu2PUQvo0inHNnPzv6aJpkPPhtErlrX3Q5bsmTnH5QPDNAy9cC8LPzF6LnKJ0cpe9aKmOG6KhtLkMAElAeOBnPk6GaklvryGdEgb8eP4kAfoN3VEA/g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9Cd4cEZsWwykS7P9VjAgV7YXNhAPFV73LKry7pOKaH8=;
 b=S4ZtK9WdlDq4m8E9+BUMXRgts61olTwaFxD3QVV6YLq3O+6CRGMRCxhw6z1caFEz7SVxV00SrPjQanKgiOCmAzVjm1HSm22s7dTw1e1C5P+GHMIyNx7mzybTGlRh7o4ljAJqJCGkSfI5VH8/L0HU5b4y25+GyQRd3YO2YSWg0hEieQ/sAEIhvJvtNe8vrxMMr5uScJ3URYHofv6ACkUH+UsuM6smYa+YwVO9e0DnT4oiSb9QqDEgJ8VI8coVkW+OZHcV5qKzPRv3N2SQuWMUrItxyfydfnlt/cnxcktdsrZfgaMNiHFM5WaAbNNnUGPXOe9OVWHl4bXueQtpqknduw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9Cd4cEZsWwykS7P9VjAgV7YXNhAPFV73LKry7pOKaH8=;
 b=iGidz9L2fkgNFNaOTTRzE7tMZlSVaCfE96Y45i6WZgpHQziM0XZ7DfbAXt0M8tzYCmqDyjrlE9iUoBYA37FPIy0CMICMsEPZpn9RqV92uhAs1Oq4ZXVxzQDDwb3uXU6LR294Fi6XyS7Wys48VnOER8pzSb3sDcDTZoFbN76RPBk=
Received: from MW4PR04CA0094.namprd04.prod.outlook.com (2603:10b6:303:83::9)
 by MN2PR12MB4208.namprd12.prod.outlook.com (2603:10b6:208:1d0::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:05:28 +0000
Received: from SJ5PEPF000001CD.namprd05.prod.outlook.com
 (2603:10b6:303:83:cafe::13) by MW4PR04CA0094.outlook.office365.com
 (2603:10b6:303:83::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:05:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CD.mail.protection.outlook.com (10.167.242.42) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:05:27 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:05:26 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 32/38] iommu/amd: Complete an aborted PPR group only on its last page
Date: Fri, 4 Dec 2026 09:56:30 +0000
Message-ID: <20261204095636.335222-33-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CD:EE_|MN2PR12MB4208:EE_
X-MS-Office365-Filtering-Correlation-Id: 9347ec79-44e2-4cf0-2126-08df51ee1f2c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|1800799024|36860700016|82310400026|22082099003|18002099003|261022105027099003|10067099003|56012099006|261026140227099003|261021123027099003|261021121427099003|261028144727099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	cSOgCE7t5FnsTmjyhaTaKVWYHrchsbBMt6MnNsftGZaixFDxFul3KM6ug9mReyX1OGb5wHrkbNV9Ky8kMap4DV5A9T7m+eK4pH8U5VPddhQ+KT3pDesz2kTi6k+A0fJ5QfHnUdocYXEMzdozJqA873YOSH8m5qF89u9Hnax/CNCxJkGrkYcc0kwzTDEM9Uf9JxVvLKtIOQ5IUUWsALh74+Yss4NVlLhHNQT2z4v0CsNATGo8DZumoV0MHhQ6PYZNT80qb5qc+Cg8z7abv/zAOqnx0nZ+OjkGOJwvAroBL9CM4ziQLwBZBGULOwNbR9OKLlR/kD9+f9NPJ0iT0j9BdfstJkFk+l2eeHZnRJKSr873/m2ZJHSd0usTsW18rNHaG3FW35+R2rWMXxStvelTDS718Tue0l1mHQLF5hHiryE5cFECchMgoiWF0KzpKN0drD7C6nQfR6aKJGWwd3zJJYDiIzemAr3IeXOzhnYFJGsyOPV+NBzNHHuKFCJ97evGx8+7g5LuCl3L1gzPP0TCih4Nkrp+Z+W0pu49m9/P/lBvcsgq4KTypLjpWQyLcpRcOdVbjpk7wbmTr+kWas2wDsgW1fNXC+5fVK/9WwVg1lL4OyMCdgGtDlJ/hwFxgTCyrYUI+ghhBA1sICpmXq/l9T8oYYdORG00hG99n6ls6YCUswkHfYcVYTcZ09y6c8LtUMXQ4dpIIpEL+RAHUlG/zQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(23010399003)(1800799024)(36860700016)(82310400026)(22082099003)(18002099003)(261022105027099003)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ekkAQlGdb7uHqb8prXviqSgoIqorUckXoVG9zO8G0k01rhBbuLrLXODc9h83fJzw3y3AaAjOURbvKi23j5c1sq9id2QRH0BWyIMdWtursBh4KtcPolhvgIb0TVZEMV7CopZYpbpR5mrgC92y/18YYOT3pTXsNM+pIWIu3JlEM3Xc0gL1NsSl5crGzisDK0CczjSIBvTr1dAV3i8gMoY13ndU1r1qZaM1z+9LalpTNi9tKGCjmOa81W2xRHGXGupfO41dsupj1tWg2YroaQ9tFq10kx/3hIVZjUsNRBBsYjdSHpgOCBWVHSvR+SVniW3IGAmXNSxhByHm+4gNwzTiQu8kgjibVkc0i4yWHEXlFEq149PyxWqiMDl/ne4kMRRpSyIil8swZTl587XY5oFCQbwO1EFXWorlFaIKyuYzF7Tg262iCtCULBi5dKO/YzWx
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:05:27.6303
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9347ec79-44e2-4cf0-2126-08df51ee1f2c
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CD.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4208

iommu_call_iopf_notifier() sends COMPLETE_PPR for every rejected request.
A group of several pages then gets several responses for one group index.
A response for an earlier page can complete a newer group that reused the
index.

Respond only when the request is the last page of its group. A request
that is not the last page needs no acknowledgement.

Fixes: 978d626b8f1a ("iommu/amd: Add IO page fault notifier handler")
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/ppr.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/iommu/amd/ppr.c b/drivers/iommu/amd/ppr.c
index 7d660a81df3a..20ad2e46b240 100644
--- a/drivers/iommu/amd/ppr.c
+++ b/drivers/iommu/amd/ppr.c
@@ -174,10 +174,17 @@ static void iommu_call_iopf_notifier(struct amd_iommu *iommu, u64 *raw)
 	return;
 
 out:
-	/* Nobody cared, abort */
-	amd_iommu_complete_ppr(iommu, devid, PPR_PASID(raw[0]),
-			       IOMMU_PAGE_RESP_FAILURE, PPR_TAG(raw[0]),
-			       PPR_FLAGS(raw[0]) & PPR_FLAG_GN);
+	/*
+	 * A page-request group is completed once. Responding to a page
+	 * that is not the last one sends another completion for the same
+	 * group index, which can complete a newer group that reused it.
+	 */
+	if (PPR_TAG_LAST_PAGE(raw[0])) {
+		amd_iommu_complete_ppr(iommu, devid, PPR_PASID(raw[0]),
+				       IOMMU_PAGE_RESP_FAILURE,
+				       PPR_TAG(raw[0]),
+				       PPR_FLAGS(raw[0]) & PPR_FLAG_GN);
+	}
 	pci_dev_put(pdev);
 }
 
-- 
2.31.1

