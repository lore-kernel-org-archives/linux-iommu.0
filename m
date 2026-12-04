Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378622;
	b=v7DwIHpGMmGoUzo/trdL4pauMCHpM5p9SZs1sxhB+rgiB9nTTgrRtWyJtpW1IsWZur71
	 SmMfEpX+Kx6yvAuL7Wpx2fAjc5ji4xcjVuf66PJtQqRBdTSbmWvh/lvt9Wd/kDeOBhaVV
	 E/cl4x8+2rzu4PN5k2ah3rlIoiHbU81JRDnhNySrr31O3P1IYz6BncRz4ZhH5KxJ5V2/Y
	 39MCj4ZIEchlHhZyKvq4uwxcvw1+eBhJFaP/r1TN8wuEpeWP/BPH0EfIMdUWio2dDYZvc
	 AufeMdOVvt+rEY9IEpz7Ev9Us2NKsorJnYo27XMGUKyzxa4e1aexQUike2gphtIY/Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378622;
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
	bh=5obe5iOu7Hl+IZKi+IoTjzOKD2qjFQPAL8hva+pGGbE=;
	b=OOV+ouT+gS7bO92o5j2MogZ+iEzghFh7anJHSxeubh50qYU2zzslLFAac4b0MAOlQW4J
	 R71kW2ffgyfje4OEvAvjgDSRNOu6gEUNxLy3qm9lITSlNy/+n88dxypxelCfECJ4PN3Gb
	 ciC/cNtkDtoC6ZaVbS93hS9CkX+c8YTr1OyWn6XgqHkK0bFDDVfT7xS/U3u0inKVjXJSa
	 5VgaA+upV9Ts5/u/KDEOqUg3lcakBbDwrRBU0brx5BP4zgNDfqzFK5GpuqxpeD6u4lzQC
	 31ItDn5PyJMVIWnFfkoOi25ss2zbmizTSj59tItXebnIhz696/rw9bkPUDC7Ria+MjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="MXg43/1Z";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.8
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010008.outbound.protection.outlook.com [52.101.193.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2971606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2971606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=MXg43/1Z
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KPBFjBa6aGDe24tqMlIAqmBzQ9NZOy4SBa0WZ/Kt5Bm6rShghNX8FNgNdGX2KrcxPudEbYR9DJuPC63TvSI69QB/E2bQxkn6xCCr1zUkPPhxPeCT7q3glXz1o5MIOM6LVRXuT5gbgGcMou7MLI3HziTOzMdRb7PD8JZ68fEZkyJbnkwXSiAIdOCNq8BFRJ+3dgivYagPtnpiBkDcdt2ot/ef+xFA26q+o4pTH0npkIj64qUzm/ohbT9OYXXsWc2FC56sCnjbaYTNQ9WsH1oF+QcMP34EHtECKO62NeI8g/nYfxyzwgejuvezrkfcSo1fX3TeKWhOfnlqAZTP0GMOXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5obe5iOu7Hl+IZKi+IoTjzOKD2qjFQPAL8hva+pGGbE=;
 b=h1QwaaHgxiPgAtj20MQut5jieNf+HWt2us0YLDDhHcLcUqvvKQtoiduoW+3q+zsy95csQi/F6bQPBy024e303Zy6KBwMQc1KnaD2x+Rc6YgIB640MaT3RYpHwJJAu617QDDobrIhIzs6qD4NN2ZcWUOhQRJistBk2rFeVm4UAoKOq6KjRfyCWK3erLAlb/D8F2tN0BmyAqj5VkYx3UYL0lthIRUVxcT5uITmGXtlYrMO90e2RrlqP2kIsoRdBajH3Mf7fljCJG6p/ULraqPPuVB6xkH59upnnL3ZNeVZWCEn2uVTcEncpjUEkGt2kQ9nTYBlDGqZIkJQnWZABg9TCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=5obe5iOu7Hl+IZKi+IoTjzOKD2qjFQPAL8hva+pGGbE=;
 b=MXg43/1ZQ2cB5RlC/hu71B1OaHXBFu/xrnyxLfugoUcHepIvtqkscga2caZoFbRzvPQoKxjByDmB1/rn8inB8PDspvI9MBzh5RWbi6lssRlvKaPkkAwojb9kLCLozYrkU63GOmKqiM7+vx1kbFYx1zscakCyDNDOPXu2QF/PEqQ=
Received: from MW4PR03CA0004.namprd03.prod.outlook.com (2603:10b6:303:8f::9)
 by SJ0PR12MB6965.namprd12.prod.outlook.com (2603:10b6:a03:448::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 10:03:35 +0000
Received: from SJ5PEPF000001C8.namprd05.prod.outlook.com
 (2603:10b6:303:8f:cafe::b) by MW4PR03CA0004.outlook.office365.com
 (2603:10b6:303:8f::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:03:34 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001C8.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:03:34 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:03:33 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 24/38] iommu/amd: Update device attach state only after a successful attach
Date: Fri, 4 Dec 2026 09:56:22 +0000
Message-ID: <20261204095636.335222-25-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001C8:EE_|SJ0PR12MB6965:EE_
X-MS-Office365-Filtering-Correlation-Id: d82594a2-5ca7-433f-4c53-08df51eddbe4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|18002099003|22082099003|56012099006|10067099003|261028144727099003|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info:
	0bzcld+5QeUnLg8eEremNezUBGJmLIpX4eeXLCpkz2YO/hGTd0ro5dESXnBi68OhqVsMAI5OJhi5FnXNvJYkDyAcDMtfhxRdiaVYsnGO5r3UyJW2RCSPDTozhnTYfPv1YRINNMG9byEC+LrGDlZdSYfJ4RPtEp0RdHM4k7UFsfu9FAOwgJMKXaR5ekI6enCGB6cCTOyl6hMaYQGLAI94J0BKp5Ylcn06CA7Ac1VICQgnSjXBUcOQzL0qfdYaY++8UdnVIsV571qhR2CubY9YYsR/BBdcnHTsVn2rRooiczAF5UvkrxlU+7LUJzJM2T5KHVLvTJ3MLK7gI8sM/kk/S2EyZjHb3vFpSocU9mRRmE7dnXG7mD0c3A4jk7AcXLUUmIbT92AdWJlOT5OPzqmP0iILjLnmkpR80zebPUehNYqOBseCuJkpyms09xX2hnTNYQgjZgVTeuiNVpkI3D5Qrw9jOBUAfLumlbuVdfg6na3VDadn2A5LJSd5nG1WigWPcOCexwA0A3MfsYQ+FTQ1P8CFaQ8d944BSuc74Z5qkN7Or9yajUy1n8DX+mQ8LOqgXf0sDqYDbRB0PdklGW9PPylHYTuVoyv4/76adU+lilJA6I27auGzUYuED3pzZtADxS967gHdwEEK9OKh7Qs2Li22YHL/Y0SK//eiwFW7uLVlAt7lsgUW/Z9ZrPhL9LlB9PSrJSE6Ig/P5rHlLHUOKw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	P30Rvzm7yR+UR7KlLUqpuq//NorX+3++LwC4JUi/rH/FzVp17vlvLq6RJI+c9lvrOpSyat+3psbzFq4JX/TYyqCq7tb7iUFyv5gGIFzHzNglDjYw54coG9SCd0ZNyAvKE4HWXhKE1rm52J1RVSE897VQ2LugZtatSzciNvIX697L+h312mzvou739RBvZKhN4RhQWRLYoXmYhxYH4UzGdqUsGCBWOF510yUWxnGQkk/CUX+iObwULKrJHy5QxrmrdKBsdXkKi5oslXXCquXpPdniTTbZ0YC6LxcTXVKueUuWX3Ke4yDokdLRYK7cbRulUyP4JQAZpAUexgb8erA5VA32IQL7M/oJPjpK7c45nq71qr5/uoqTce/o9y0qcYJma8d+J0BxsgXuLHA6ofyo+Sh773crvQamqXUKd7KfHCFYrOkm/Dl4Gb/dUS3jWVgc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:03:34.7177
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d82594a2-5ca7-433f-4c53-08df51eddbe4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001C8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6965

amd_iommu_attach_device() clears dev_data->defer_attach before it has
validated or attempted anything, and recomputes dev_data->use_vapic
from the new domain after attach_device() returns, whether or not the
attach succeeded.

When the attach fails, the new domain is not installed. Clearing
defer_attach then drops the deferred attach for a device that was
never attached to the new domain, and use_vapic ends up describing a
domain the device is not using.

Clear defer_attach and update use_vapic only once attach_device()
succeeds. An early failure, such as the dirty tracking check or
set_device_perfopt(), now leaves both fields untouched.

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index ed4661accc97..5d34964169f8 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -3034,8 +3034,6 @@ static int amd_iommu_attach_device(struct iommu_domain *dom, struct device *dev,
 	if (dev_data->domain == domain)
 		return 0;
 
-	dev_data->defer_attach = false;
-
 	/*
 	 * Restrict to devices with compatible IOMMU hardware support
 	 * when enforcement of dirty tracking is enabled.
@@ -3053,6 +3051,10 @@ static int amd_iommu_attach_device(struct iommu_domain *dom, struct device *dev,
 		detach_device(dev);
 
 	ret = attach_device(dev, domain);
+	if (ret)
+		return ret;
+
+	dev_data->defer_attach = false;
 
 #ifdef CONFIG_IRQ_REMAP
 	if (AMD_IOMMU_GUEST_IR_VAPIC(amd_iommu_guest_ir)) {
@@ -3063,7 +3065,7 @@ static int amd_iommu_attach_device(struct iommu_domain *dom, struct device *dev,
 	}
 #endif
 
-	return ret;
+	return 0;
 }
 
 static bool amd_iommu_capable(struct device *dev, enum iommu_cap cap)
-- 
2.31.1

