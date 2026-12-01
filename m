Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796110484;
	b=bb8Y7a9b/vZ4NbPL86Qhbtnsj/lVriY98RSHIZBacACfS7xDM6y7KxfW8bT8xTus55sa
	 z1dw3q9sJYht0lMR3tGpbdXokIPa0QnBC4cfQHbFZWbEBDftQDMB7I2BZ5nDeGvBUDj4c
	 N/JDeqpIDUaNMvtA3r23lHRrVXv+S0VZSaU7Pr8YM6jg6aMWnadoPdP4kz2Q1VqyRhv5f
	 qtYreU6OXmZavuKRI6MbaK9DlEZW5cZTLVyyaPDhuQLsBNvEdcHzCGEJtXnHhPr3EnZ0+
	 nPbjoOHYFi08d/N4CkthfPWO3Uwv60SWQZRoSI7RaaLQOlP9QFoLB+dBH7Wti0Avb3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796110484;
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
	bh=vbVRLJGDmmiLb++EtFAb4C331S/f+dSK0mgnLDSYutA=;
	b=yLWFILsEcq97bmy8g1E9bGLE36d85XRCGvyhqW8PU3Ma1oxZhD3QVmG85V08BfgCHJrW
	 4evIw+x/MCr9jW2W/I/G0JINHB6ILn7ljf9BGF7TdMfbGIylUmH2UlcwPEXDQOPwaThFW
	 1lJpMUpNPcXQiIHeerM+2qjqVUlOWSRscegDcuPbGAS9TVyngaS33qWw1L+ey5lTWptRS
	 /YQvmgpI7zkWpvnuGIv9NSm5ygZTDu8YI7hy7QhvTl+7PiFlk2GFbIHCb9EMZ8xtOGbJo
	 IVm2DSZehbul2uYKeJ3B6sslGKbRuRof07HqRY5/pqTj9yWEshpXzDFLS5CNU/kRiIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="kjKV/KyC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.10
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010010.outbound.protection.outlook.com [52.101.201.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F32606A6A1;
	Tue,  1 Dec 2026 07:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F32606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=kjKV/KyC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s1RgZA7xXt9Uf8tZ/4HN+zJvWME8sPApl3s5fiGOxSExgtC/E7sOB9xB38mf5YBy8+pGQZjPILQp0K9JGh1vJuywwQZ6WCygsQq6s8FcLN8OqG6VAuvL831WPvicECYhnx4Sc9Mm11S+D2PsbzRQkfR7a+TN0cWucANzpFajkYhXggB49OeOHAnx+G41rkXbKlpWAFCJVjRXD923uH8wRhnts8wyw6hjIew7aokxYhr7i2L9Q5kmCkTF8kMLwZJdrDPMZVgLBkWYJq0IeDzvIDemitAMSR1nXXfu4O9RpWQ5KPTp9P1taBH1L2F5ZZKQxyvyXhBWdgMkhZr5V2PsDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vbVRLJGDmmiLb++EtFAb4C331S/f+dSK0mgnLDSYutA=;
 b=j8VJ8gv25HhB00AZSwLEIJhHuH5EMvSlZOLmIrqA8sQ8hCMg+PnXRzD0D+oROSXmz71DvC63H/eQaLRWOmw/eQc8NYcMn+aaTKHy0AegwcYtzYAmfhBMrJzPEpie4NuqQ26kIQr+o0N2oYjptrMy2uXBMSyWbKIi/C0qQiPRbfGLndL7IaX8WrnUm448FR+ti4YMegF5zFwGjsaDcNFtaKXnQeSmKTXZVK/4oTLsRXxsli/G2XqvkU9T+e3I7W6T4qwSdgtnekh0moeNu34E3VGnIPXitxAagh/A6TFYLkthTe8hZ66/lxkiDBq7JrqH4mQERLHrmwc+P90e3l8sSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=lists.linux.dev smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vbVRLJGDmmiLb++EtFAb4C331S/f+dSK0mgnLDSYutA=;
 b=kjKV/KyCW2xhV5YhlJYGfwUCxGYIiqX7gtABa7UNYVPq/jrxK2LAnLeWI2RATYpOmc6McahblKHXVoTQOi9+hf87P9cXflAxgpdlPHK7L2eGtDzZovoUdQdDp/OYWOzstHJT0iz5uvrXmyFEYzVlXp2NeRVOfDexM/P0+ZnbkgSR7v9xg+AhmLWjiPdbkd23Jhl3Uz1ZhA6iwZt0ycF1JFyuOEMzrdYDTd02As3Z8QSWFHGHhMT0pa1lJo3GxJ9XY4xy2tWfS6Yrbg/9anItz2ORJlrEfJp+vbTwmU7yJ7qq679omdLADK5hAxWMugS3sNEFkA5LRhbZnW4w4fvA3w==
Received: from PH8PR07CA0007.namprd07.prod.outlook.com (2603:10b6:510:2cd::23)
 by DS7PR12MB8323.namprd12.prod.outlook.com (2603:10b6:8:da::7) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Tue, 1 Dec 2026 07:34:33 +0000
Received: from MWH0EPF000A6732.namprd04.prod.outlook.com
 (2603:10b6:510:2cd:cafe::79) by PH8PR07CA0007.outlook.office365.com
 (2603:10b6:510:2cd::23) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Tue, 1
 Dec 2026 07:34:32 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 MWH0EPF000A6732.mail.protection.outlook.com (10.167.249.24) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 07:34:32 +0000
Received: from rnnvmail201.nvidia.com (10.129.68.8) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:34:12 -0800
Received: from rnnvmail205.nvidia.com (10.129.68.10) by rnnvmail201.nvidia.com
 (10.129.68.8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:34:11 -0800
Received: from Asurada-Nvidia.nvidia.com (10.127.8.14) by mail.nvidia.com
 (10.129.68.10) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 30 Nov 2026 23:34:10 -0800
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
Subject: [PATCH v4 1/6] firmware: arm_rmm: Add VSMMU commands and fields
Date: Mon, 30 Nov 2026 23:33:53 -0800
Message-ID: <b108c19c8c144eb5e52846f9d4c623f9a53ea85b.1796069375.git.nicolinc@nvidia.com>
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
X-MS-TrafficTypeDiagnostic: MWH0EPF000A6732:EE_|DS7PR12MB8323:EE_
X-MS-Office365-Filtering-Correlation-Id: 9479689d-dec8-45fc-6d79-08df4f7d8a9e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|82310400026|36860700016|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|3023799007|921020|260925022911599003|260925021911599003|260925021311599003|10067099003|56012099006|261102123227099003|261021135927099003|261022113327099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	MTMpaTfT2TAYIpgcW65KOKJmUL4op5S6R/y8TCG76o67SbGru2DjFevSmISBeKSfKwJcpq6fj+FE8Y2J3Z+H+YYZwtziML5hKMUSxSqFojkGPPGJuO3z7qvkAw0EGw7u6rOlg/TT+0rJXXe9gCWeuP0grJfb2YGIn1r7J63+1SqvrZENGQX/l6Ee0B5tZ9PNLS5liqKrFpFvpVlYHsTFZpLtf0cN8iVYTozhx9BmkDfLIt6AQrqhhEbrjpV2CTgEEekO+hTdLOHwOZRAGUnii09wR5Lj7+AKz3/38CWJZGs33wKEw+FbgynfpIH4Vw/DzNT51yQz88DWE1rBt/s7P4A6xEDOrIohxgRLt5NnPuaGvLiUbg707eBBNaII8+olYtswWuvhkDnH72ucAwlw6JL7rL1J3a7TkJWaVXr/R4k4uZADoxcacyCSf5DHvz65As+u7htfzhk5axWV+x/WAQt2YXq9pb5Gm5HcigDHOyopEx+feB3sEXaZGQsgvRWiWuNGVNrHIK3sfHNEp8tD8Ghqv0jR3rvI1D56y+0qDEiNFn7GutaqMvooEsbTCGOjUo46+XQcwRz0EzYlOZpNCyX1uDkMxT24mBvQ61UOxn/62T3dPVPk7CQUhTsf0mUlmMD4QnKx9U+5XC2+U1AtbQCRfH9fP7NTT1P6sU4Aax2FLx6zdksxZaYpltCRDxE3fh8xLF9CZtZHRluPuuKe+PI0JZBRr6q5yGY7JHxaBYhNmZIhk6KsrIIa5Wl8X7Ca
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(7416014)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(3023799007)(921020)(260925022911599003)(260925021911599003)(260925021311599003)(10067099003)(56012099006)(261102123227099003)(261021135927099003)(261022113327099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	HYoa4Yjv93SXIeG746YHPcAvyU3yWD/M1yZG1r1X0lTnwDPWEoFpdjnkEYZkWf96LrYpQaYcKpJFjVS5N7A6jgDk15yJAMTnQCo4itYMv3WI1RMuPNNrZJuekythFeozVYiHYFjNG0DB1c//DFpFsPehqihIf5t51x00FLFmqKOrGwbBHpDfeg5MF69EfUyHqHwuVSPU/eGKuJlZk9kT8NCWM5FCXYxoxEgInRbb9RMvXhgsHnzl/XxC0RSg4ASABcf3kr9jN8YrtkFskyGR+pO52FcJles1MlFrfnXmmleluYhtABPUd/dBOoeF2sCXFwesn+IREiOq2CUTWEzN/vl5wtCH8cHTLSctfPZ2PEPyk43RxzC7iY/+UI4zxQ8NmCHB7+GGB6V05fP6MVBJwY4i66xGzDkUQZLUSNZ6dZSo+hC/XbhV4StJlSOg3i1b
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 07:34:32.4065
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9479689d-dec8-45fc-6d79-08df4f7d8a9e
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000A6732.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR12MB8323

DEN0137 2.0-bet3 adds the RSI_VSMMU_GET_INFO command and replaces the old
RSI_VSMMU_ACTIVATE command with RSI_ARCH_DEV_ACTIVATE.

Add the command IDs, return codes, SMMUv3 device type, and helpers for both
commands.

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Signed-off-by: Nicolin Chen <nicolinc@nvidia.com>
---
 include/linux/arm-rsi-cmds.h  | 29 +++++++++++++++++++++++++++++
 include/linux/arm-smccc-rsi.h | 20 ++++++++++++++++++++
 2 files changed, 49 insertions(+)

diff --git a/include/linux/arm-rsi-cmds.h b/include/linux/arm-rsi-cmds.h
index 3f7a6a833993b..a1836b19c1556 100644
--- a/include/linux/arm-rsi-cmds.h
+++ b/include/linux/arm-rsi-cmds.h
@@ -236,4 +236,33 @@ static inline unsigned long rsi_attestation_token_continue(phys_addr_t granule,
 	return res.a0;
 }
 
+static inline unsigned long rsi_vsmmu_get_info(phys_addr_t addr,
+					       phys_addr_t *top)
+{
+	struct arm_smccc_1_2_regs regs = {
+		.a0 = SMC_RSI_VSMMU_GET_INFO,
+		.a1 = addr,
+	};
+
+	arm_smccc_1_2_smc(&regs, &regs);
+	if (regs.a0 == RSI_SUCCESS && top)
+		*top = regs.a1;
+
+	return regs.a0;
+}
+
+static inline unsigned long rsi_arch_dev_activate(phys_addr_t base,
+						  unsigned long dev_type)
+{
+	struct arm_smccc_1_2_regs regs = {
+		.a0 = SMC_RSI_ARCH_DEV_ACTIVATE,
+		.a1 = base,
+		.a2 = dev_type,
+	};
+
+	arm_smccc_1_2_smc(&regs, &regs);
+
+	return regs.a0;
+}
+
 #endif /* __LINUX_ARM_RSI_CMDS_H_ */
diff --git a/include/linux/arm-smccc-rsi.h b/include/linux/arm-smccc-rsi.h
index cca881ddfdbab..fff0073622153 100644
--- a/include/linux/arm-smccc-rsi.h
+++ b/include/linux/arm-smccc-rsi.h
@@ -37,6 +37,7 @@
 #define RSI_ERROR_STATE		UL(2)
 #define RSI_INCOMPLETE		UL(3)
 #define RSI_ERROR_UNKNOWN	UL(4)
+#define RSI_ERROR_DEVICE	UL(5)
 
 #define SMC_RSI_FID(n)		ARM_SMCCC_CALL_VAL(ARM_SMCCC_FAST_CALL,      \
 						   ARM_SMCCC_SMC_64,         \
@@ -190,4 +191,23 @@ struct realm_config {
  */
 #define SMC_RSI_HOST_CALL			SMC_RSI_FID(0x199)
 
+/*
+ * Get information about a VSMMU.
+ *
+ * arg1 == Base IPA of the VSMMU
+ * ret0 == Status / error
+ * ret1 == Top IPA of the VSMMU
+ */
+#define SMC_RSI_VSMMU_GET_INFO			SMC_RSI_FID(0x19A)
+
+#define RSI_ARCH_DEV_SMMUV3			UL(0)
+
+/*
+ * Activate an architectural device.
+ *
+ * arg1 == Base IPA of the architectural device
+ * arg2 == Architectural device type
+ * ret0 == Status / error
+ */
+#define SMC_RSI_ARCH_DEV_ACTIVATE		SMC_RSI_FID(0x19B)
 #endif /* __LINUX_ARM_SMCCC_RSI_H_ */
-- 
2.43.0

