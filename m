Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110481;
	b=OmnvNraquaT0bV4tXM7XYpjtukAf73Lc9/crrZL+eOP15NSnKNk6+CnEuVnz2yWbGAwm
	 SY9KzFB/7gRomsXSn321I599oEjVfjFmxQrDf+bsdhVUl4cznsniaYKohrrhX6WcE0LE0
	 HWKA6DCAAevSvLK3njxF2Ie8Onkv6MVwW/jXHmVTvJdEeRMaJGMRraIkZZR2pKVxba8VK
	 bJ3NLiykDnw7MLiBvXGYscrDiDHVVyco+JxdQU66reBWSGldtucXfbHrWYzAH4QsjHq0D
	 Ve09pBApF6Dt1LL/XJILX4Qx9qjb/IOwMvm0NZLkPUw3rtK0LTCyHtWbSGXmwlx5Xkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110481;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-NV-OnPremToCloud:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=XToEMzQguAy0qVIjgFXCS6nAXGhRyiCH2z768ZQtI6E=;
	b=IO01va37xf3LFm1aQ5VXsb8+ZiPKPwBjtJB3wtNWTc9ES56dcf6um2QtYZ+VnYI3ZChF
	 7Td+FwOvYf8FL+EUe1ouN6KtbhXbDM/Chf7wXyt/462VvlG7OMbRHGVBfSfeYjKOq2jlA
	 Dol1b7SjxpC7Wor6aD2u5M36RKfQOsVDcMBBh6RbMOXNAkZtZBAB/RSo7Yd8RGvs07BCw
	 zfii9fpu8pAumNNRbhqnjAWbRmPF8jkIP0L3G1mBrtbbiYBbwWy27dBe6PxfF7w+qHRbB
	 7fr6F02mjZ8kzL7Tjq3lJvKMFsKAxEOzYjvqGNbiTLJc8HVWgeyn+8E5Wsy+kgaQ4/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MOcSqeIy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.25
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013025.outbound.protection.outlook.com [40.107.201.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0F9606A33D;
	Tue,  1 Dec 2026 07:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0F9606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=MOcSqeIy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rQD/B+1/AqedoYXb6RAlpRJ5cC6dn7o/jUe8enVfEvtILA9ov67iCkcS/OVq2u470Cvcuvq9bRZvwIRX5KQ3ZuToknKHvUgn8seJl9mTabeBTiP3+doYvfK4nPCYWVJF550t7s0IdYEkbdini9R91L55G9BTLj4aBhkLcPG7c+oOhMlB16jAlMRJ98GDJn6PP005OW+FjO6muu+WeT+jXHwAN9Pnvv4Hc4RPJVlKw2h3e8oX1xFCgbjlhbLRQ+Q7YXtHc5h9YuZgBaIsb/78seFoi4xilOulKFJhFfg01pyhJ0b48l73TEZAHa9LHPt1Nfia6/0L0zH6OMM1tGDSww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XToEMzQguAy0qVIjgFXCS6nAXGhRyiCH2z768ZQtI6E=;
 b=H0YT+Mz8eoCODq4h35bD7YlYpb7rczUkpV2aSEqSYj6uf4O/QwwCRRoI5U5GGb2gK09QgjkiTlfjWLa++PXKORrDEmXsOBcyvyZa/uaE91YjFxoW4xRb2oDn4wtOaEueK8t0bW7B0Kv+wPTNTJpf7wRJFQzZccceQf/jq+YZNW3YnX8O91PvZNq3chEYeJM7QzoywN2BK9nm6fP77BjsUdCwybKRuZ2KbVUBW94ssMFiY+8ea2KlJWW9a3cxtnDAZp2lc/9JqSYGAE6L+eIvNJBlfr9el940q6PVsMZnGax9GzQ2HMO3sHkFZxxo63To8OmQdUZyts40kbidLysKvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.161) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XToEMzQguAy0qVIjgFXCS6nAXGhRyiCH2z768ZQtI6E=;
 b=MOcSqeIyG+emUNkYrGgvFJB1TuRskbkwzobyCaqWaNcfSly54Sqtws+kgdxzlkC8aVyD6VKsKG5v9/5LOnMC4vYkKjVFC+4dDQKmq883vIUTWksJ1MwVigWJw7JV86RF70FAh+zYZShmIzvGOaALUt1wQR0WWkmYeFP22MW5CniLJue3QoVcBfb2n8IosgZ8Hy5k9W8Q/D6SE4+ZwUWvLgvkYOk3YumWw8mhOtF7+dE96DTY+zjhSfIwMIGkYKDiFLmQQKxGBpPqwwf9lgLACP+whBB1VrEqIuh4zTD9Cvgh7vcdx097OLku6oCgGbdbNaj3WMJH7IKhtB8xdHlOow==
Received: from PH8PR07CA0036.namprd07.prod.outlook.com (2603:10b6:510:2cf::9)
 by PH8PR12MB8429.namprd12.prod.outlook.com (2603:10b6:510:258::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 07:34:33 +0000
Received: from SJ1PEPF000023CC.namprd02.prod.outlook.com
 (2603:10b6:510:2cf:cafe::ac) by PH8PR07CA0036.outlook.office365.com
 (2603:10b6:510:2cf::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 07:34:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.161) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.161 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.161; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.161) by
 SJ1PEPF000023CC.mail.protection.outlook.com (10.167.244.6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 07:34:33 +0000
Received: from rnnvmail202.nvidia.com (10.129.68.7) by mail.nvidia.com
 (10.129.200.67) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:34:17 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail202.nvidia.com
 (10.129.68.7) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:34:16 -0800
Received: from Asurada-Nvidia.nvidia.com (10.127.8.14) by mail.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:34:15 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Jason Gunthorpe <jgg@nvidia.com>, <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	<rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold
	<johan@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
	<aneesh.kumar@kernel.org>
CC: Mark Rutland <mark.rutland@arm.com>, Pranjal Shrivastava
	<praan@google.com>, Mostafa Saleh <smostafa@google.com>,
	<linux-kernel@vger.kernel.org>, <iommu@lists.linux.dev>,
	<driver-core@lists.linux.dev>, Sonang Patel <sonangp@nvidia.com>, "Ankit
 Agrawal" <ankita@nvidia.com>, <shameerali.kolothum.thodi@huawei.com>
Subject: [PATCH v4 4/6] iommu: Let a driver mark an IOMMU as confidential
Date: Mon, 30 Nov 2026 23:33:56 -0800
Message-ID: <5a0ed39115c254c657f1dce68fcdf1c7d07df402.1796069375.git.nicolinc@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796069375.git.nicolinc@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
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
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000023CC:EE_|PH8PR12MB8429:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fa6ce2d-fa88-4a7d-e7ae-08df4f7d8b1d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|7416014|82310400026|376014|921020|10067099003|56012099006|261026121527099003|261026140227099003|261021121427099003|261021135927099003|261028144727099003|261022105027099003|261102130727099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	/ELMvSmgcIiy1FrXemD2ydBzRu0lxsU13MtOnpIJx9dVZHc6ZhTQGgW48J18EW4Qcvvfhnk9/3vxvYkRhMzm1p3ZK1bgj1Itg2kLjT1MYlEsZGvpV6jKkSaB8juO2Cs0XHBPRnp5HBAcvFKWEl4fyp1Gi2qU2SAm7e/V57OF+EVyVIJEjd3Py2pZQjMwjIboMoKVi5iiaaD3iDMUIt6mMg2ZPMHCbCzN/YZywOQUtFXaPbSLwrL+NaQ8lBZn8VCRYOZKo5nILSpgVwFtNhDrm5pN4rizWH5cC4f3EmMlFxTnF0nWdZLynriHsMBjvU6jQ6A9sWrNqikolO1oJSFjtShFNU/VAURG4VQYEXlm1K8pcUd5u/+49dvOi8PMHEsLDLs4z9ulIX6cL6cF/6Zj5iF+zNguk6Iba3/1EyR6AUwtw0hRtccwNw7naInhOJZX9ky7pRP12abiu3Qt7zkqDlELD31OnOBuZ+qvHlqqYohXRzXMy3xgQ7MqisDtTMOphNTwsBb6RjxijxsZ0gUnLZnK6oBGtjbn9hN0D0CfgvcjXm9bk8NBATAAAdmg1DdzpibkZMR3aE9HvOX2WfZ4NihvqKtjHLBozCJNieFZGJschYyAWylJMZ5sKwd4w6z33m7fixRFT5Fb7UuMLKCK2diO0FP6ywAxKBancCMiYSxNv+mgxUOz8W/eS1HPwROtBj7HsH3zJAlAUH8LtNBAj6p1nYOrVOgcbTaL4GZCrkN/sQ6hQ2j8c40kR1FwZC+z
X-Forefront-Antispam-Report:
	CIP:216.228.117.161;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge2.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(7416014)(82310400026)(376014)(921020)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261021121427099003)(261021135927099003)(261028144727099003)(261022105027099003)(261102130727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	0ShyyjKNCncntk671jqSSHhiN3qmmYOEql6JVxuSJHkyv7L/yliQNADKQN+ZcE4VI/rf4c3pzWgUHRjjKiuzZswjGpURVqcLy3krKgI7cEOOIqCvMUxwiGjETLQa0sIoocrm3dv4/XUTJl5CNkdD77XaVZ4J9DDPXnNthnxSWRkv0W4R/nGvwtXHjWhh5wqH5R21oD+odghzZOK5yv0fyUHJwOCU1XSKwT0BLfx9PaDfjHjUoA6f5iPZdmqdeeSuSw9ikCpnSQxekoIB9LGlDpP+MVNbJporcABLNbVqUOluHL74ZTMc0219kdlBF2N9NpNAcz+XWBd37h5fcUy8pqsu9Si0uvgWDmpCaW0Gcv6mQFZUaJoDSaPaTLkk+irY8fRox0KsSazsG/VVQ/BcrgId7bKZnqYeaK6ha8rd3g5Y7cwFmDChsP87qvGAmIMx
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:34:33.3159
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fa6ce2d-fa88-4a7d-e7ae-08df4f7d8b1d
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.161];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000023CC.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB8429

An IOMMU inside a confidential VM needs private memory for its queues and
tables. Later changes also need to identify it when handling TDISP devices.

Add a cc_private marker and a helper that IOMMU drivers use to set it. The
helper also marks the IOMMU device as able to reach private memory through
DMA. Drivers must call it before iommu_device_register().

Make cc_private a bitfield, so that later flags can be packed next to it.
But keep ready as a normal bool. Both READ_ONCE() and WRITE_ONCE() access
the ready field, and they need its address. A bitfield has no address.

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
---
 include/linux/iommu.h | 10 ++++++++++
 drivers/iommu/iommu.c | 20 ++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/include/linux/iommu.h b/include/linux/iommu.h
index ef5043752a365..523ed588a4740 100644
--- a/include/linux/iommu.h
+++ b/include/linux/iommu.h
@@ -824,6 +824,8 @@ struct iommu_domain_ops {
  * @singleton_group: Used internally for drivers that have only one group
  * @max_pasids: number of supported PASIDs
  * @ready: set once iommu_device_register() has completed successfully
+ * @cc_private: this instance runs inside a confidential VM. Set by the driver
+ *              before any dma allocation.
  */
 struct iommu_device {
 	struct list_head list;
@@ -833,6 +835,7 @@ struct iommu_device {
 	struct iommu_group *singleton_group;
 	u32 max_pasids;
 	bool ready;
+	bool cc_private : 1;
 };
 
 /**
@@ -892,6 +895,8 @@ struct dev_iommu {
 int iommu_device_register(struct iommu_device *iommu,
 			  const struct iommu_ops *ops,
 			  struct device *hwdev);
+void iommu_device_set_cc_private(struct iommu_device *iommu,
+				 struct device *hwdev);
 void iommu_device_unregister(struct iommu_device *iommu);
 int  iommu_device_sysfs_add(struct iommu_device *iommu,
 			    struct device *parent,
@@ -1423,6 +1428,11 @@ static inline int iommu_device_register(struct iommu_device *iommu,
 	return -ENODEV;
 }
 
+static inline void iommu_device_set_cc_private(struct iommu_device *iommu,
+					       struct device *hwdev)
+{
+}
+
 static inline struct iommu_device *dev_to_iommu_device(struct device *dev)
 {
 	return NULL;
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index b486b8bbd1fcd..5ddb37236da11 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -17,6 +17,7 @@
 #include <linux/slab.h>
 #include <linux/errno.h>
 #include <linux/host1x_context_bus.h>
+#include <linux/dma-mapping.h>
 #include <linux/iommu.h>
 #include <linux/iommufd.h>
 #include <linux/idr.h>
@@ -313,6 +314,25 @@ int iommu_device_register(struct iommu_device *iommu,
 }
 EXPORT_SYMBOL_GPL(iommu_device_register);
 
+/**
+ * iommu_device_set_cc_private - Mark an IOMMU instance as confidential
+ * @iommu: the IOMMU instance
+ * @hwdev: the struct device of @iommu, whose own DMA reaches private memory
+ *
+ * Declare that @iommu runs inside a confidential VM
+ *
+ * Call this before @iommu makes any DMA allocation of its own, and not merely
+ * before iommu_device_register(). Queues and tables allocated any earlier land
+ * in shared memory that the hypervisor can read.
+ */
+void iommu_device_set_cc_private(struct iommu_device *iommu,
+				 struct device *hwdev)
+{
+	iommu->cc_private = true;
+	dma_set_cc_private(hwdev, true);
+}
+EXPORT_SYMBOL_GPL(iommu_device_set_cc_private);
+
 void iommu_device_unregister(struct iommu_device *iommu)
 {
 	for (int i = 0; i < ARRAY_SIZE(iommu_buses); i++)
-- 
2.43.0

