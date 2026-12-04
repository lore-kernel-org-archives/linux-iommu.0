Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.60
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378316;
	b=p9CS/uYBR7otYz68UDQSZQY5I0o85PeoLUtyQJkTUyBASgIesEJ66FCqI7E+cAfmAnVk
	 5Dzf5inQbhfhSoHkcY9ZyljCghZnpsJKQvPR6A1Ba0nSTbKA4EsIliyCIaL5yEULl0DCq
	 vThjkL3CUd7jufXCAOlmaYOGMAqCspXm2mFSpu8AlwRwoySHc9RDSt11NBDGLKhL9zdsm
	 EgEDd7RyHXXyQ4FUdlnzBC1RiUGj8g/suPW6nspUm1ejVTKrQifSLXsom/kckgb72qenU
	 HSYuh61PnZr2tgaw1m1svJeUxE3z6y5RrKwk0uErGt6jRrvDNS7KcWHfrOFDb7wfq5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378316;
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
	bh=JX4OzhxL7LJxHB9Z0ivxwQUHk1M9FUc/Vo16JBvg18E=;
	b=SG4WECGKXbfFKEwrs/IN0wliFR40Jz0yHgFeqIMJ6fAxEPh7rcDEwMjh1dVgCeipK6ob
	 skisKqB0POzYGgAt0jGRKK3rgVS+YB2FuXo88CWizw7wwb5Q8pQVnOZGw/V4atBYLKwdX
	 lOsIS2IehZnAKTj3bbBCeOQHOo8490Y0DFPS/B/A4rPZ1xQyLyN3NVkIjh0fMYW5UMToT
	 bPvEbhnauh1tzHkLWPwGHs3IcWr21iI4AvriUATfPURYZVxWuMNxHgcSuztSyN7r/mFiy
	 7INto8wt0dKNH5OrtIf9CyhDPGeguRiGp2BoF4gh9w8X5NBC2e6pK6NPU5hLZF4Ccwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GQnfk35y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.196.60
Received: from SA9PR02CU001.outbound.protection.outlook.com (mail-southcentralusazon11013060.outbound.protection.outlook.com [40.93.196.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5AA606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 09:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5AA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=GQnfk35y
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=si/xEfuY+EU2IICp2OA6D4Na0EwQPl9EmY3VOPoJ2GQiBZTBE8pHHd05ccAZePVr8j8W6Tu2OB+XGioRy+e5jQdfyFgjZsIWso3kZHI3QjcaKGKUg9G3/8G3P7u+oa21micTuzpE2mHORDpU/XPjCCKKuioKVExSQisy67/UM5eHzrO0t+ZAfO48PGc/V0yK4Nf+QNjjQsjyNeP6WlSMgQ4aWPaMVR/6p8ev5pjwOYasoRvvm9KPEw3EOligesTJe4shyK64iccC7Fl64x2pZS0Q+LFkX/tE0Zf9vxXAJkcSi/TArFJrrgeCiTjxIZw/yQiHcdNOIE/tHsusH+eNCA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JX4OzhxL7LJxHB9Z0ivxwQUHk1M9FUc/Vo16JBvg18E=;
 b=np9fk9l+H9hnObUn8YV1OgwJzzm+yvt7JJqU4YMEl4Z2zovi60C4DZTlcda2KgJaoDm3rZ8+UtvRA2q2p9OB6QYOaoUC6+oMwpzG993Uf7+U3rHZXpqX/k0ZDgNfPIrEulRX9qFCJk1wqJx0HXTka66qLA0VjDKLV15WWyLZGtS8GaV4v6mos0gmW61xVIlwtQ8aA7tRIIJNlp2eyqrfyKDnb7xMeBCNogjLo+v6UnJ6WhOjv7wGaPPjK7Pk8UaPbldXgkchal2teGcwWcawo6N31a8pSxXatp9ty7b05w3J246kEVptwIhNax9FkCz2gglNNvtCPa56yZYTTlRHSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=JX4OzhxL7LJxHB9Z0ivxwQUHk1M9FUc/Vo16JBvg18E=;
 b=GQnfk35yorksozvSfh8p3sD3FR0bg/MkZkslt5dnHz8geLrS1LRtPb1vNuDSPFAR3eJuZoyyBCehqwL8DE6cIRUeO/TKw4H1Qigi9qK5EfsiAqwUPdg2I5FS0m1aBenHSUEpBiRFlVISCcGIk6VP2PcRE8ABg1UbSIO2+WUOl7A=
Received: from CH0P223CA0004.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::14)
 by IA4PR12MB996427.namprd12.prod.outlook.com (2603:10b6:207:12a::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 09:58:32 +0000
Received: from CH2PEPF00016D48.namprd02.prod.outlook.com
 (2603:10b6:610:116:cafe::43) by CH0P223CA0004.outlook.office365.com
 (2603:10b6:610:116::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 09:58:31 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 CH2PEPF00016D48.mail.protection.outlook.com (10.167.244.117) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 09:58:31 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 03:58:30 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 07/38] iommu/amd: Skip the southbridge IOAPIC PCI class check in guests
Date: Fri, 4 Dec 2026 09:56:05 +0000
Message-ID: <20261204095636.335222-8-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: CH2PEPF00016D48:EE_|IA4PR12MB996427:EE_
X-MS-Office365-Filtering-Correlation-Id: 2ee6f6f2-d25d-4a9c-7ac1-08df51ed2764
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|376014|82310400026|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|261021121427099003|261009223027099003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info:
	BrLqLwoJemMBew6zCNaqbRxp9KhMQPjr9f3fJbEBVtHqqXvIGbMURm7G5pSKtwTC81GF/QZ2Dk/UKJWEj2NSq7pz/2P/piRxpQ3Xwyrk8QfBRCzkFaG7ach7lnrvNct8rpjsoQPcqTmGwvOWb+mOPIFAwMB7RXlGVQPZ5ho1cyN0K1bmJ4MGGkeYGl7mQO7rsuQjf0kSZI7y6prBy4p7KPhoKIeTUDugfEtmGJtoHvyBsVxRnmZ3gX/qqgMOrqdmoy3hUUeTN2HcAhHDyY5xW09UBhRh+LZDZNIoT1b1tFUR8F2D4QvLRgBeFWM5OnvINNH8wrVBjOXGotWR+Y+OgEF3Gi6TiXGDrmOb3cKQWHWhGmySs660J43y1D5vJzthE77b6Owv3h0OIgXVs7lbN4iwkon/pnDi6Ijz1Otjl2dLlvJeRzs5ue+d01lLkF5kExVcPcNv2pNs8nwadqG9hw1ZjCpeLM09Z3sCOwzYVKsb9twF9ujHnEDDuS0e+Qde+YCRFZeA6L2G0LfXQFyMDrMexjZ2bqYGcOWJMhAcWfIsNBs1vNtAGj/UsguSLmSpHz6PP85ZG2xLaNiY9X54Lgk9kL4bXi1nQqfsbvpOm5D409z4h6y/e+Du3z4h65bMChoXMdZUcCVmy3s6RQH0Wg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(376014)(82310400026)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(261021121427099003)(261009223027099003)(11063799006)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	loKGl58qHkHdrroid+/zUESe1kmiNdV7oD+NhMO/DTEpZ5q2DHwEAvvg2dDx6RE9J+YR9OsaPl5m1qQnng5UxQXVgJZQqwQO+2WLMMrytUS+qFMlUxvsuad0rgMzHrPJeHbNMEJ+KKkP6Hs59R375Rq7wDTSDMziyEwqastLwy5+ZRCRi0em3a6V448qJ1aX8JrsfnCU8JLFY87JHgwXb+dK4pllSQOCCBidhgfBslgB/D7yO7NGDXuzU89dtWG5Dc7BGuKGANh0ixW8z2TYSilYNMcPGulbmclfVHXev6bJkfM6ueXcXd8uYonAnCti+NBc7lJQuYWBUj+5kjOeIH8iHuQThjP+roSc3HPddEBOayqS5HjEkaWrm5AF67dzD/KZGG8X9sz2LyhckuNrjoFuNe3KmqCe8oBe7chRrasREKS/gmleiluigtLsB9QD
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 09:58:31.9350
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 2ee6f6f2-d25d-4a9c-7ac1-08df51ed2764
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF00016D48.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR12MB996427

From: Wei Wang <wei.w.wang@hotmail.com>

Linux 7.3 hangs during boot in a VMware ESXi 7.0U3 guest with the virtual
IOMMU enabled. IVRS reports 00:14.0 as the source ID for the southbridge
IOAPIC, but reading the PCI class at that address returns 0xffff. The PCI
class check therefore rejects a valid mapping, causing Linux to disable
interrupt remapping.

On bare metal, the PCI class provides a sanity check that the source ID
corresponds to a southbridge function. In a VM, the VMM typically supplies
both the IVRS mapping and the source ID used by the emulated IOAPIC. That
ID need not correspond to a guest-visible PCI function.

Skip the PCI class check when the CPU advertises a hypervisor. The driver
still requires a source-ID mapping for each IOAPIC. With the check skipped,
the guest boots with interrupt remapping enabled.

Fixes: 16f52863b2ec ("iommu/amd: Dynamically verify Southbridge IOAPIC via PCI config space")
Reported-by: Artem Anisimov <artem.anisimov.255@gmail.com>
Closes: https://lore.kernel.org/r/d5646630-9f56-4b29-b0e5-56f5052f9f75@gmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Wei Wang <wei.w.wang@hotmail.com>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/init.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index 1a72e35cdafd..2172d96e536d 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -3211,6 +3211,14 @@ static bool __init check_sb_ioapic(int devid)
 	u8 devfn = devid & 0xff;
 	u16 val;
 
+	/*
+	 * A virtual IOAPIC may use a source ID with no corresponding PCI
+	 * function. Skip the PCI class check in guests and accept the source
+	 * ID from IVRS.
+	 */
+	if (boot_cpu_has(X86_FEATURE_HYPERVISOR))
+		return true;
+
 	val = read_pci_config_16(bus, PCI_SLOT(devfn), PCI_FUNC(devfn),
 				 PCI_CLASS_DEVICE);
 
-- 
2.31.1

