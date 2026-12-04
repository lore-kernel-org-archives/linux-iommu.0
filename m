Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378647;
	b=qEkUVlFQL8Wa4k5P9UQ/WDd3FZVu+4CV9YvuW2boOUww5PpmvKbfaqpuoRHrY5GC0ROY
	 1J2hdcDiLricZFCMz1AMvREpjD49Cyi2HH++f089BZ/xRJgixbLbA2BFiFlQoModOPegh
	 K3h+GqzyFJE+3zeR6XV86F4I2Yd7T3e7hmNBjohY/VUsSR4wsEdsfXUlliMQQWG62O89w
	 DN5hPgKUIzP2h89w1FeuZ07AY1UpQWSxYTCX15q6/D67k+KmEmADYXBEAtCxplIYMQ9Zy
	 1ieGi7byrX+FggMgcxdjbqQ0Ag0AFk6YqxEgFjttJYoTRq8od3vuTpc2bM//wBwZrkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378647;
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
	bh=+VLd0i810523furrFYvfvijpxx+pqXKkKheYzsspT1k=;
	b=w+VbIACw8tBpAYIQ7cUA50zyt6nZdNqgvKDnMwILU0ie/N2t9tLb+dWPchBQiE2ppmPc
	 TuhKl0j9QG0xDPxwIRMHpgmDtVPlYAXvGoBGtvbgiLwT8T8jrU8DoED/6BzK23xDg2DtY
	 gZWb8WrW1yvKevH+BGtLdTxIq5D4s2GagFoBa3NdRrPMGV+KhiTg6Zs2Fj1uKR3EHE2od
	 s8DZpVWmxBSfq8sk+15uk+2xoY6aXdb7oFn0VYYbWVS+2rW0ZEsazqJwC1nVLLRTWknXb
	 H5Xze+ha4CAeljWFeZM3/lyrDoCVtlayX5Fg7bgpsIPZia9grYPspq0GCOTiHLdIBzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fiMVqWNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.41
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011041.outbound.protection.outlook.com [40.93.194.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C2B7606A32D
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C2B7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=fiMVqWNt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DIXzddwVfK6JM6pJ9dEA6y12Ucjnw/jjT8RiAu7rreCcgtuNMbL4XWzXqsK/tXPZ0tV4Y+gJkGVXpi7VnCf9rWPmGc44VuKTKr/a8KjFYyCegnbXj5EwwsnK/NjMjqd3FIRCZTcDW9xl/skYqZMAVyyz6AI3BB4ivxGjezL2aySSNqufeLdYF+x62gv3y+ObFWm3zVQuG3MPoMujsRtkrL3uRhpxgO+6gCoYLcNu+aRlxbBBFz9lYUcg/1yKGG917U4G2sKJo/NjxIQtKfJwBf14yX0BJGTTca5Zvb4hYY9pynqgwcXVTiOBAN5sD8iYkneyzVgD2ERNX+yZI8TnnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+VLd0i810523furrFYvfvijpxx+pqXKkKheYzsspT1k=;
 b=VvSairY78543V8Lzx0spaPTaCeDXqNxbAevbL6simcxrwWf7vyywHM1ajGB+budicWDkJLFvGFsMuwveKgnjz/Uegi4lesCuI9J85bsQjne3cJl5sxwpk3UhuixZoZb3JHXPcMIZ+6JxRzKkFsjh0hCm9i5ayJs8KQVO4T5ntMKwWIf2s7J6SkTvfDfG71vH4WuJWKCdJsMw6lRwjNzdoBFBoDS8i2puIP3EwXFg9JHDe0IOmylg+bG9fXEOiuRQ1AyUVvca/XPFv4qPb2LdQTYM1+s/V3kILRWWiBp4JRGFSlB0sstX9d60I18Po1SEx02Kv6rAqa2jcPxNs/SsUA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=+VLd0i810523furrFYvfvijpxx+pqXKkKheYzsspT1k=;
 b=fiMVqWNtY6CeoedJirAmJXHbwfuyJaJ9wyqB8NP75nw0M8adUH6m4R9/mdxfCBIThun+867F6IrxpvgfOA+fGO8AHo+mH7oMREBfr2tDwiW7tbTkkfoSNF//0vHyC+z43xgX9+rP/dl8GFkG1kPOmsvxLwacqBprS2TGSc4fSOM=
Received: from PH7PR13CA0013.namprd13.prod.outlook.com (2603:10b6:510:174::11)
 by IA1PR12MB6116.namprd12.prod.outlook.com (2603:10b6:208:3e8::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 10:04:03 +0000
Received: from SJ5PEPF000001CA.namprd05.prod.outlook.com
 (2603:10b6:510:174:cafe::a3) by PH7PR13CA0013.outlook.office365.com
 (2603:10b6:510:174::11) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.7 via Frontend Transport; Fri, 4
 Dec 2026 10:04:03 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001CA.mail.protection.outlook.com (10.167.242.39) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:04:02 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:04:01 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 26/38] iommu/amd: Disable PRI before ATS and PASID
Date: Fri, 4 Dec 2026 09:56:24 +0000
Message-ID: <20261204095636.335222-27-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001CA:EE_|IA1PR12MB6116:EE_
X-MS-Office365-Filtering-Correlation-Id: 4605dde8-d124-4325-19b5-08df51edecac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|376014|1800799024|36860700016|11063799006|6133799003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	Q3TmI8a4Rp4HNrtWjl0++3CaXuaepVdZr1xIv96Tr2u1pqa9+zSQ+2Pm6xY2to3v/t9bceUulzZ3nI6uNTuFTfQgXbw1uD85v2CTGRg5cLxyIw4H6gs4HWIRYW6mdMdLQDYQJW1DAz1/cOi4ufFWKQIz0jB2Q+fCKUIBhI0EhQSGdmGbG3Z/1teWoUncKsM18h+cWEYOe4hAXP46+AyhT/TmYJHW96bRSgy+CJYk+XWm0wl1Y0rZDMBaY/EcF9vxcVpg1J+QxmMwEoe0O/qED7NWYu84zd1Mor2/ibR8svoH2SsZ7wEsGYdcDfcOr0Y5UeCgr1Q1z1mq7AsKGjL1z/hhKiJmLgBcTOhVog/yfq/VcddtDFCzg6GVpVcrxuGo/ocvik2iqHzDyHPa5eMC/ou0awBv6A2nny68WdIMBTv27jyVqdbyO38Q50vvcYYAk1mo1M3s5AiZGoKLv2Rq5dco/4r+KEQ57GyinVNA5v1aGFt5LqHd7IJNWE6ngqAmpF0nBHY5tHNOzNBYeJ5KA2t4RttzqToqZYkhJklQlJcJkaISIcBEu49zI2g8LGq6zqYxOXW5oYo5KlK18NH6IoRwNG8/j/tI23OzYWPsrGYXjGPF9jI5iktAFBBXKECTFYsumuR9XFabalOhbLdI8pxSHsYIDGtSIKFz340U1h5c9fHN5ze0KA4ZctHu2ec9DTCIf+0ScnC8nesramN6EA==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(376014)(1800799024)(36860700016)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	v35Dpy+ekRuFaVGauYq6sOe54lC7RZgYYhj67CPHTM6wMgwJH3jDmqoddaZhustYm9lEKyfnHIVO1lMPK3JVIFY2Ii9XzqJ/P23peai35Zl2oB8k7/wtCAiPcunDFeU/K60EbybZOyZzSPnNog+RFbxK/56gdVIKCMKscpcOIBBL3HiUwaUmXa2EPnrgjnw/lWEKSrOmOnTnpyn6DbGgAwkwRP+4UyLw+YbjfFwiTOjkyMDYiJhK1+QEPwgSBAQoih+K2dSF98Ju6xRj1OG7yfk3RobB1ACfmp/n4c4Gpeoz4IAz+ZwFu4hr827OEHGaJu+nO7mSWWGYGclx+zBR2fbbojFIejtGLrbK4F2m8p7ys2UqKfGhkShwrd7Uo5CB7RgCGa810R8gNTsaqGsdv82nzlHj13XUKrx0+7z4ESyJvOgzjHAQwpzT0wH7a3dT
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:04:02.8698
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 4605dde8-d124-4325-19b5-08df51edecac
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001CA.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6116

pdev_enable_caps() enables the device capabilities in the order PASID,
ATS, then PRI, but pdev_disable_caps() tore them down as ATS, PASID, then
PRI -- not the reverse of enabling.

PRI sits on top of ATS: page requests are issued for failed ATS
translations, and with PASID enabled both the requests and (when pri_tlp
is set) the responses carry a PASID prefix. Disabling ATS and PASID first
left PRI enabled on a function that could no longer issue or accept such
transactions, while page requests might still be outstanding.

Disable the capabilities in the reverse order of enabling: PRI, then ATS,
then PASID. This also keeps ATS disabled before PASID, as required by the
PCIe specification.

Fixes: eda8c2860ab6 ("iommu/amd: Enable device ATS/PASID/PRI capabilities independently")
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/iommu.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
index a0b296013c80..5a5cb12869a9 100644
--- a/drivers/iommu/amd/iommu.c
+++ b/drivers/iommu/amd/iommu.c
@@ -656,9 +656,9 @@ static void pdev_enable_caps(struct pci_dev *pdev)
 
 static void pdev_disable_caps(struct pci_dev *pdev)
 {
+	pdev_disable_cap_pri(pdev);
 	pdev_disable_cap_ats(pdev);
 	pdev_disable_cap_pasid(pdev);
-	pdev_disable_cap_pri(pdev);
 }
 
 /*
-- 
2.31.1

