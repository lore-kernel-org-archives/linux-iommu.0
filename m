Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796417479;
	b=V2b0WaaZDyWE1BU0YU8wMcprGhwiF3ikuFRBR+fLKSAzuA3NFXQbkdt1Cj8QnnJPsOfw
	 lAaoOwc16Wf1PE9MNnKqcgpwGclG6mBOD3VDSPFKu+/vutpGzV41BKeYV6edEzRSuuMBC
	 xK3Oy6WB4RWP6H/G8DszC0F/ixzO7RfwRY2bfEiFX2JgTnFWaRzb1YDZLjGci7KhZAgti
	 ypt0lJpsv2TYFJWynsOywhX+BNUfb6YJ4M9FTcztGHMxOJOs5v783J19IuZadoXqrkR3L
	 plbv/lz0yXh0UqoY/nOWQqE8Lcf27StPshDROw3jXUIdwNKAbhxaAM3iZPwYNtQD6LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417479;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-ID:X-B4-Tracking:X-Change-ID:To:CC:X-Mailer:X-Originating-IP:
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
	bh=ay9rQOgBYutdX8gw1U9CHT7f4tub4/T1UfG3UI9pG0E=;
	b=Ojrw4BrS4LYOCWPCSZzA0hGsww/MZ68m7Pqs6YBk7uaCxXY1XpiMOqkKdXo/tDpl0b7k
	 uw2LMVwIyEWBiz1xgXf7+wRDLHaaEIghlvOjwH43QCIJerD+7WPaELoYyJw9wD8YalC9y
	 8EA+TJ85mjAfWQczKlnvGLfS3m5klCVB8Kn2Ay/QVKct2pq/BL84D10wkjqQQ+btJoW+V
	 VjSEJI0Gq5SravowZ+WsAeyQbNLLNaze6o03sC/T9wtYvtLU7EieifER/7ieijPZEluRv
	 aWWcapugZ9Y24dLZ4WZOm0v/UTPvlLkSrizH+6GXMNYeGxQxa4n1qQMpcpIrQdhT5lA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ge8RQzVJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.15
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013015.outbound.protection.outlook.com [40.93.196.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73420606A32F
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 20:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73420606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ge8RQzVJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mepYkUYKMLgtORoDjjuuniOtN2ABrSfWM+Neooc83BkZAC6mB5nNpYApikgEFVAFw6y+f4JUwlDQTCP8wo4K32ChnF7fj5DcxxzDxs/L1dXeG/BxU+7LXD2CQOwqXQQ0nRSic5XLe7NGWwR0ttK08ActXh7KVxvc32wUx3RHPdP7cVXeRy6te4ghIePmP8d6joqQ+Q0Zo5pS2H4Qb0R14M9DokqotOu39CvvsNGh+y2kgG43TV+w+15GOYA9+WZccRzXx31KGIWtVFLpgCq7zcs5j/jOaMrG+MR/DtOZu6e3nAtRwaEKe0rvHaShwsG2hxFRxEPMD93MeKAgDuLaJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ay9rQOgBYutdX8gw1U9CHT7f4tub4/T1UfG3UI9pG0E=;
 b=hqvoOVITAQAk1vJlRKZ/6msPE41wbHdvMe0X5oaVqMbXDmxe8RA3YQXzxtVaAO+V5cwbAXInzPsgqDD4JM7bHfMybOPyZHIwJ34KhfoG374wzLrg/95IHJXVmFV7QdLSpXYXd6HNLCcFGbZUap/zGdfJQmhi+/xsrsj63N+7x8sU95Iq+ul0UNVjehAr2ntNp2LN0I3s5srM12mvCoUdz91aHDKyK7HHcr9F7Iy72yajBMaqlOQ+O+P6xX7qqC9DPtAWrjfmLG+rEBRRvk86/ONEbw7QoxEUQNtPWUVDM7ErWm+36XewLpukGE6UTDVjXX10/Fpray/2u6iyKZDiUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=ay9rQOgBYutdX8gw1U9CHT7f4tub4/T1UfG3UI9pG0E=;
 b=ge8RQzVJ8BYRMWtmNow3isRK3Ft8vjBSXXMANIXfJLwFuVeLhGZFj1veNZpxYuI1SwY/Ecd8EksTMh4cxSd7dM4tqlwZqdce9Eb2vSQdAwhn/2FM/eatBxLCImCCvZnh0SBGwoTQNYC5yzjCLWDTlyL5XW3NBSc856l/4DotkhU=
Received: from CH0PR03CA0301.namprd03.prod.outlook.com (2603:10b6:610:118::11)
 by SAAPR12MB676730.namprd12.prod.outlook.com (2603:10b6:802:301::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 20:51:14 +0000
Received: from CH01EPF000BE94F.namprd02.prod.outlook.com
 (2603:10b6:610:118:cafe::49) by CH0PR03CA0301.outlook.office365.com
 (2603:10b6:610:118::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 20:51:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH01EPF000BE94F.mail.protection.outlook.com (10.167.244.199) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 20:51:13 +0000
Received: from [127.0.1.1] (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 14:51:12 -0600
From: Mario Limonciello <mario.limonciello@amd.com>
Date: Fri, 4 Dec 2026 14:51:01 -0600
Subject: [PATCH] iommu/amd: Don't force identity mode for dGPUs with a ROM
 BAR
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-ID: <20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com>
X-B4-Tracking: v=1; b=H4sIALQnE2sC/yXMQQ6CMBBA0auQWTtJW4EFVzEu2jLKkJQ2M5aYE
 O5u1eVb/H+AkjApTN0BQjsr563BXjqIi9+ehDw3gzNutM70qLWQJIucU6roS0XJCc1M8doHF4b
 BQ2uL0IPfv+/t/rfWsFJ8fWdwnh8Hn16beQAAAA==
X-Change-ID: 20261204-superm1-iommu-apu-rom-0dec34b2b55a
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Vasant Hegde
	<vasant.hegde@amd.com>, Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
CC: <iommu@lists.linux.dev>, Alex Deucher <alexander.deucher@amd.com>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, "Mario
 Limonciello" <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0
X-ClientProxiedBy: satlexmb08.amd.com (10.181.42.217) To satlexmb07.amd.com
 (10.181.42.216)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH01EPF000BE94F:EE_|SAAPR12MB676730:EE_
X-MS-Office365-Filtering-Correlation-Id: 82e758ac-4360-434b-d57d-08df5248558e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|376014|82310400026|23010399003|18002099003|56012099006|261026140227099003|261028144727099003|261102123227099003|261021121427099003|10067099003|261026121527099003|261022105027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	R5PHJrXsQ3M0UV4GEGHYLU+m1KaRFiFOqK0OQn60cy5JNLuZQNl/kTtG5/qO7iYBuT22LZxk8T5NomPCK+J75Wq7Nv1kjLrZH0NfqFDnjUebwrLRNp06P4P9hZYL9LJ3A78UQ2j6bcK2GBagY1VwJSeDJ3Y7HndrLuiDQcrKyFUH9/GfmS/JzmKnWONOF1nwL1K6wEREfwMPOgaYDkO2o7avyFWVPLFw6Qi1fUn+hSCLCGDAVVAZGjIIIRaQKdXi82lb3fNgdITeUYlV+G6Rzwwc68CDZ2XuU00l/ZiIEsWzSHeguWgOLyUWLiFHPn5ntSA2ypbe3QtKdmWmw1ot+/GTc7m99phLnMG/ehbSKxxQfCfv9/StFwonRsk6zf/MzLcXAq4oUk8COB3LdNffWoljPvGRhSkgdvI9oaUzGh/mUS+YXiR+M+qDiV15uccoE/xAChq3YOszXq0QSy8kDXrArcuGXqELZCfQqlA9vJP5OyeZaKdLBW673WmrLfC0TS7XkOE9le//P1jPqLhrt/fgCni1ja6LXgvCc2xlcqzIAvue20K4cJD4YzFdYiLTZJOmh4GUs65ZXxzzbiGaolxYRIgd8i2Se6f3kPHKcmwGPtpUzKEwlnrzj8Cqw+p9XxwFrCNZt0UL7iGzLbQMiEdv2Kb0HULout2wNxL051yvjXFJAwdh2c5tM/iBnXdOrQelwrsHR33NR9Wp2c8VcQ==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(376014)(82310400026)(23010399003)(18002099003)(56012099006)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(10067099003)(261026121527099003)(261022105027099003)(261009223027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	Lqj+K4+wtac+HF2bbkqQn2tDFcW391K4vHOoEGvTvmwrpone5TMnBjor4hRHXrrviHAGNY5fdmYny4D73IKOn990IdBCBaucU4z+WnNOVUndLxbDyNVE8fsWut2lH/+vKgOE2gOTZ0SufJvDQ7mOlDbz8vFHsjT+XggZeGSXe20iUJoMBVW9d2TNkpUOu0HSQJKuOipy5L3EYA+UQpG0JVcK/ziNZUtI9tbgC0464cgfWuDCv0H0/hjjnhrcjxA+K4JipNUAyGfL3eitQA6Q+ClLjA0QGixtOaxY0fcvTxc/jSzggG90cUNjl1PFe33dUE9d8X6NFn8u1G3s421n0RR1u/Ljs+79SizINqKDkry87OVXMJ2GQZbi3rVJY7n2BGeWLA89UPa9MGG4ifrJlH/OctQdKqeewCKdmK52eHuabtZdLR8xsFgeZhMMAk3D
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:51:13.5882
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 82e758ac-4360-434b-d57d-08df5248558e
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH01EPF000BE94F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAAPR12MB676730

Commit bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected GPUs
only") identifies the GPU in an APU by checking that its upstream bridge
is not an AMD GPU switch. Older discrete GPUs lack the integrated switch
and connect directly to a root port, so they are misidentified as APUs
and forced into identity mode.

APUs don't implement an expansion ROM BAR (the VBIOS is provided through
ACPI VFCT), while discrete GPUs do. Skip the identity quirk for GPUs
that have a ROM BAR.

On x86 pci_fixup_video() replaces the ROM resource of the boot VGA
device with the legacy shadow at 0xC0000, so the resource can't be
trusted in that case; size the ROM BAR directly instead.

Fixes: bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected GPUs only")
Reported-by: Krzysztof Wilczyński <kwilczynski@kernel.org>
Signed-off-by: Mario Limonciello <mario.limonciello@amd.com>
---
 drivers/iommu/amd/iommu.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index 0f04013f590d4..d3d281170a50a 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -3205,6 +3205,29 @@ static bool amd_iommu_is_attach_deferred(struct device *dev)
 	return dev_data->defer_attach;
 }
 
+/*
+ * APUs never implement an expansion ROM BAR, but discrete GPUs do.
+ *
+ * The ROM resource of the boot VGA device may have been replaced with the
+ * legacy shadow copy at 0xC0000 by pci_fixup_video(), so size the BAR
+ * directly in that case.
+ */
+static bool gpu_has_rom_bar(struct pci_dev *pdev)
+{
+	struct resource *res = pci_resource_n(pdev, PCI_ROM_RESOURCE);
+	u32 orig, sz;
+
+	if (!(res->flags & IORESOURCE_ROM_SHADOW))
+		return pci_resource_len(pdev, PCI_ROM_RESOURCE) != 0;
+
+	pci_read_config_dword(pdev, pdev->rom_base_reg, &orig);
+	pci_write_config_dword(pdev, pdev->rom_base_reg, PCI_ROM_ADDRESS_MASK);
+	pci_read_config_dword(pdev, pdev->rom_base_reg, &sz);
+	pci_write_config_dword(pdev, pdev->rom_base_reg, orig);
+
+	return (sz & PCI_ROM_ADDRESS_MASK) != 0;
+}
+
 static bool quirks_force_identity_mapping(struct pci_dev *pdev)
 {
 	struct pci_dev *bridge;
@@ -3223,6 +3246,10 @@ static bool quirks_force_identity_mapping(struct pci_dev *pdev)
 	if (bridge && bridge->vendor == PCI_VENDOR_ID_ATI)
 		return false;
 
+	/* Older dGPUs lack the integrated switch, but have a ROM */
+	if (gpu_has_rom_bar(pdev))
+		return false;
+
 	/* It is the GPU in an APU, force identity domain */
 	return true;
 }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261204-superm1-iommu-apu-rom-0dec34b2b55a

Best regards,
--  
Mario Limonciello <mario.limonciello@amd.com>

