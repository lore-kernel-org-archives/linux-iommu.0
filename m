Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378818;
	b=EKu2BxIqcgMQfVF82ke6fGe1a2ORn4+rGoP94VjoWZOs0idDWAw7h9hT5aAeAyrQw5HP
	 RitIN0LtgOgi6KkSqzeDlLMv81fVWgiBuR5CQNkin+55aSYGUn2+U/wXhqiyfkR3rZI6N
	 D2N0nP4bH7jYYHWSwj+UBOZG/upgHQp+9ESXBXRJA7hjjpSkrlL1Ejc8zF555zU82DB3x
	 pIYXJNeg+HQCBx6NKfh/ifstuNWShUsY8mRX5Q0UStp6k+pxnsEGVsbnTmyOVxxxIWaLF
	 E2xe4W5aJC4Jxg3VxT5pjsD5eBXQdP1o4s0IarowF1DIVyjERWBREdrAPOSxwvtngTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378818;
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
	bh=Io4yKDcDgebbsr7gzvg5ULwGBy2GcwvIlNfvQNYRIlQ=;
	b=IzCAyt3L/D/SZTaSWXaOJqk6/Uf/6ESIx6IszHmloBaMwWYOSWchQxtkajaTrRYgYxvU
	 s6tnAW//s7QWuqRa64EL80Ac7n7/iqCS2RJLicDO0EnouLoyOD06nJPbD8gl8+D0niYK1
	 bf4Ze1cX+vag8bJsUb0iIftyoo9OlN7H240XgXxT5H111qxb4Oysxq3+9sFPpJCm2cq46
	 R5XCzntUnkXCMElf4E3/ENG9yI7SymIeBL1GN8vk2xZp1gdsjzsO5D5VBJB4Lse66BXdW
	 6mm5DoHSyh2rmOkHHnjey5Li47M0HiTtB1/LMF+VKkZG9Cnr3EQHfo/cqu/R6CicNhw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b="z+cPY/2u";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.38
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012038.outbound.protection.outlook.com [40.107.200.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CE6606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CE6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=z+cPY/2u
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hD1cf7A+SL4Gwu6FjG/nMCpM0qcWo+xs0WdJZpql/ozOOXHEBFUuGaWzCWNqg4mQHwMEp3qBJCTGmiSL0OBiITpqGx/okdGXXZdNtRZ02M4zbs9pM8YVKfEORVyfr//f8vxiZXUUQv1SyGW1kKdQUgEM+/Qj342PaHyN1e4mdOkofYtN/KH3WaysVrA7lUvML6WbBwIXR//lJAT1atQKZJV4bnEqnKxX1ArIXjjN1JUMPfWOgLodXdsjzm2MeUh9gP2wtzEYYJEEZnhcKi0QSe58YDkVLI4ym9GJpjMIJNRDAHYQ0HqJOTtvCcBP3T84QEHPGhktAJw04iH3uEa10A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Io4yKDcDgebbsr7gzvg5ULwGBy2GcwvIlNfvQNYRIlQ=;
 b=A6vvxcqtDqHxmK5OrmnIBKGZq+SlA1TBQOO3bD2LjWAimCN13CcQXtUBtaRR0Z9kVsiZs1NPEQJHUkWZraZHB4Ru0PckPfAhvn3vxHS8THOxGbeaxbfgkhuXuGpgZGjTjJU6x432TFywIr0vo9R3OeNh7yu1kD+oAIJYt5Z3rcRSjyPjWc6wyFFKV0RMYfps1MXhE7PDihRLkOd16ixJgi6hKlkNWBvJtmeUd7JqJ37H8mTshWwo/i74XEsmoXPTe4ESKIGNq5+tBMNVaDG6IJ3XfGQCapFPgN52fwg4xCwxm82ZCsWbGhQctwsPwKuMLAmx32PRhqQ67iH8sDb9rA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Io4yKDcDgebbsr7gzvg5ULwGBy2GcwvIlNfvQNYRIlQ=;
 b=z+cPY/2u1xvTa63yIuWFxRMvtAwiDiySGpDT8fk4zFdhrYxJ57zzzicCMspdJcInXu31HoD56mz6nDHqLqHSn0dA83n7JRE2pry4hPFfhZiYS34Kd+i6w5F0ZaJRPC4nrLAFOv4WISXfzdnKweOpCg8HUL9XA5wmVzmvef5ey9g=
Received: from MW4PR04CA0143.namprd04.prod.outlook.com (2603:10b6:303:84::28)
 by SJ5PPFEB07C8E34.namprd12.prod.outlook.com (2603:10b6:a0f:fc02::9a8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Fri, 4 Dec
 2026 10:06:53 +0000
Received: from SJ5PEPF000001D5.namprd05.prod.outlook.com
 (2603:10b6:303:84:cafe::ae) by MW4PR04CA0143.outlook.office365.com
 (2603:10b6:303:84::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:06:52 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001D5.mail.protection.outlook.com (10.167.242.57) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:06:52 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:06:50 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 38/38] iommu/amd: Explicitly disable GAPPI
Date: Fri, 4 Dec 2026 09:56:36 +0000
Message-ID: <20261204095636.335222-39-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D5:EE_|SJ5PPFEB07C8E34:EE_
X-MS-Office365-Filtering-Correlation-Id: bf117bb0-e719-41d9-05b4-08df51ee51aa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|376014|1800799024|23010399003|82310400026|56012099006|261022105027099003|261028144727099003|261021121427099003|261021135927099003|11063799006|10067099003|261026140227099003|18002099003|6133799003|261022075727099003|22082099003|261102123227099003|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	ddn63Cp5ZvFr9sQnzd5pPkzGnR5Oqm2JJ5WjsTbMJwpK9WFHNe+3FOmYOPqG84i/HI9qJ2D49pUyns5KAq9dIVLAh3bxOvDwf9c+WUA2xHBQLlL2wtjNe9O0zTbraC3U+KawntLY7CC97sp9BNbsUKx3mrsbWA+gqSeNeHO6qr2Ggx6uJPoK68xIiE2i3O4J4iu5CVLQ273Dj0FoR97i+alFjndxxMsW0y+5UawfYVFHbhA7uXJv9HbN4jc9MjIyWhx8MutNrIrftCSlvi3aK+Ma/TUoI7C08cMoa517LfIj7FY/3aL1hVjxJX7gc1xTlYCfHh4G5NnoS1MKUDN+lJhyKQ6yxuP+kijKH6zWvSsj0KdtrTBMjZMDbVdaPWabvisVUpdCKO2dmAOOz50hcBpCUFP9dkkGkYRs9BxXLpuAGLIsXrZHTHmvV46ETXWksCHDpKfbR9PRK9dEHvWmtu2IRdrgPVdfCa1mj7zbOuJVdsX6b3GA2LBLML/Dbh+kRTtgMru2xK6ifhWKnnIvhlNroIn6+9V6Gx+YFNqO6WmJu+DQ7a+0PNEjQgX+mvDzjXCJeAHMVN55x+oebi6OrEfq/4HIegZfpywfEy5Fv5Ea7JQIL23yuGTwyVkJqn8C7AHejLiphg2H4kXgi2PxwXw8zybA7V59s8eDXf2WmHHCh6hr50FJxp/piRD+VjOJACPlXgu1YtZSLZ8TK6NKgg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(376014)(1800799024)(23010399003)(82310400026)(56012099006)(261022105027099003)(261028144727099003)(261021121427099003)(261021135927099003)(11063799006)(10067099003)(261026140227099003)(18002099003)(6133799003)(261022075727099003)(22082099003)(261102123227099003)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	dYFbr/VyYX6jJLwmvoX42I3OMGJPoVsFYpxD/jBOGV9hBI/WiK6xgQZnCTnpYISj7hadKt+f9QxMwWAy3UY+f0l4OVpUXgtYCsfG/9dqp+deQliZv5nunzNcahnjEOAtfzHuRA2XjuMF2vG+1O72S6iewaPQua4gso27RUQ88XbSpZEEr1mIXQrFWKnW4QjwphjspaL3nfodWCJWFOieXekmFld/VuiYAIWaC/sFpz28Q+YGS1PeTORnYX1CKunRjt2uVu+THzVyXQ4qJZbIh1f2ZC1zic5cwZgrRMTOvl5uzv2+8/6iKs6KEvXU5lSJXCS04tz4UmdoAVnDd4sThGJJynC+PKywxQdpzMy4fj3mMNhnGutfZmp71nGXrY1LJ5DyS5bPqrPh3xaW1XCFjpPxomQeYUs7rLRO0ISb8gy2d3DNOPSzI48Vnat0sQCc
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:06:52.3061
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bf117bb0-e719-41d9-05b4-08df51ee51aa
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D5.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPFEB07C8E34

From: "Naveen N Rao (AMD)" <naveen@kernel.org>

Since commit b03500f03ea0 ("KVM: SVM: Generate GA log IRQs only if the
associated vCPUs is blocking"), running a VM with AVIC enabled and a
passed-through (VFIO) device can result in unexpected host interrupts
with kernel log messages such as:
  No irq handler for 99.39

Or worse, the host hangs, or panics with:
  Kernel panic - not syncing: Unexpected external interrupt 0x80

AMD IOMMU supports GAPPI mode (Guest APIC Physical Processor Interrupt)
wherein device interrupts for vCPUs that are not running can result in
host interrupts. More specifically, if IRTE[IsRun]=0 and
IRTE[GALogIntr]=0, and if GAPPI mode is enabled, IOMMU sends a host
interrupt to IRTE[destination] with vector number derived from the low
byte of IRTE[GATag] (which KVM populates with the vCPU index).

Prior to the above commit, KVM never cleared IRTE[GALogIntr] and so
device interrupts for non-running vCPUs always resulted in a GALog
entry, with an optional GALog interrupt to the host. Since the above
commit, KVM clears IRTE[GALogIntr] if the vCPU is scheduled out without
blocking, which can trigger GAPPI interrupts if GAPPI mode is enabled.

GAPPI mode is controlled by GAPPIEn in the IOMMU Control register with a
reset value of 0 and Linux never sets it. So, GAPPI mode is not enabled
by default. However, enabling SEV-SNP in the BIOS sets GAPPIEn to 1
resulting in GAPPI mode being enabled on boot.

Fix this by disabling GAPPI mode in iommu_disable(). Disabling GAPPI
mode in kdump path is left for the series that enables GAPPI, since
GAPPI is never otherwise left enabled by Linux kernel today.

Fixes: b03500f03ea0 ("KVM: SVM: Generate GA log IRQs only if the associated vCPUs is blocking")
Cc: stable@vger.kernel.org
Signed-off-by: Naveen N Rao (AMD) <naveen@kernel.org>
Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/amd_iommu_types.h | 1 +
 drivers/iommu/amd/init.c            | 3 +++
 2 files changed, 4 insertions(+)

diff --git a/drivers/iommu/amd/amd_iommu_types.h b/drivers/iommu/amd/amd_iommu_types.h
index 26c75b5289e8..30408756021a 100644
--- a/drivers/iommu/amd/amd_iommu_types.h
+++ b/drivers/iommu/amd/amd_iommu_types.h
@@ -180,6 +180,7 @@
 #define CONTROL_EPH_EN		45
 #define CONTROL_XT_EN		50
 #define CONTROL_INTCAPXT_EN	51
+#define CONTROL_GAPPI_EN	55
 #define CONTROL_GCR3TRPMODE	58
 #define CONTROL_IRTCACHEDIS	59
 #define CONTROL_SNPAVIC_EN	61
diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
index f8953a2bc1eb..84495fe8110a 100644
--- a/drivers/iommu/amd/init.c
+++ b/drivers/iommu/amd/init.c
@@ -483,6 +483,9 @@ static void iommu_disable(struct amd_iommu *iommu)
 	iommu_feature_disable(iommu, CONTROL_GALOG_EN);
 	iommu_feature_disable(iommu, CONTROL_GAINT_EN);
 
+	/* Disable IOMMU GAPPI */
+	iommu_feature_disable(iommu, CONTROL_GAPPI_EN);
+
 	/* Disable IOMMU PPR logging */
 	iommu_feature_disable(iommu, CONTROL_PPRLOG_EN);
 	iommu_feature_disable(iommu, CONTROL_PPRINT_EN);
-- 
2.31.1

