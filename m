Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796378719;
	b=IoL0+chl1nz5guwfoPSn8dBJeXSbIwNFf10g5YEnMB4YHIZpeQ2L/phC3vbQy+WEGNlh
	 wBtS7JGIeTgbN6NiE9RDcHO1LB1XO8Jn+aXUmgeLpIAL8QLFrzorF+wim7/3oFOdo30HN
	 3nSgZa2kt9tIKRBX6EYmiFO6M6PRD9wSDTywRp6fD+smIzwpPasMDCtgAihqcP/7Pkb3c
	 tecfJ3uYzK/WmL6IYxS6XMi33ioP7KOeEVuo3hNbSiTzyXh6xwur0+mSGhN+YfVnhU7w9
	 uLm10fF8rCLNG2XAcKbq1cfgLe44VDUSOzCGRcD6rLSSRqWXIFYQoiOqWpDVGUrO+lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378719;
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
	bh=Uj0GAiJEYPw/jmGD28ifdNZ6OcY6n1fPJPxiM0BuWtg=;
	b=AV3ef2i+RlhUkLo3/u6v0dlEsbh03rS86BIQ9RLmhw+cq6K6jbu3Wxz+5PHU/QU6A/Mq
	 BWXIsjYuxQEtpkH5ZbCg9h6SZtyZlBasB9ve9OkaTWJMx78q4BZx1r3PEPEBhPzjCJDcF
	 F1aGabgtM9hGAK7flmRbLB0kzeYKXHoE4QifgpywTvN/GPucTyyU+8CN0aw039BAbauvc
	 2TDQ32eBHyYVfqvgbQ03FcKn+uALbijHjzLh+q5XeS5z6OwUe4XCUlf4RuOUK0a1WpTV1
	 THwktZ1o2HQADBC1uovYUp7hJfsJRLI6DmyLYIsCOj4+IopqP/s61UoPhTTiDnCnBRw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ciLzQdQ9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.26
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012026.outbound.protection.outlook.com [52.101.53.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53017606A330
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 10:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53017606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ciLzQdQ9
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=O7JXDwwuZqfr4rE3iLovlPi0So0uL0dNEKwor74z56cmniT3zu+dtGs8uUk6dhStVyF40K9EfZnWRdZYbS9lXWo3IPTowBQwPUQKnQYk/LIr74kMFOvnsd8dF4rYMmibuQfPmn/4aVpx6VkY5a0Y4QrD/fMN/Ft4g8Qblo/AIKIlWWOLuM+VSI7qpoOx41e+fUzmNmhOPZosG0r1Nvo0iH8vXwxFd7idSS/Sfy1fnuxSs5f0MJfOq/g949lymPaoH5RDC8JraX0BcJyeDq4bh8xHk5+4NwCAcIFuL2LQzBoXMr0LPfl29OwcEpHtK0ZKFkS2ElgKOCPs2r2+fn2hBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Uj0GAiJEYPw/jmGD28ifdNZ6OcY6n1fPJPxiM0BuWtg=;
 b=Vo/oSP3N7ukgBxk52VJbNfg45YyKjVnBn9yEuoecIL5BL0zQKnqYUJr/Yjnbi3l+96j1FzA4Pz28X2g4gVzALM9oiicE83dJ7S6vb7GkECWbjipXwEgbsSz07FQtrZ82LWJfhKgW0Hp7i7GvRIs1rw6Km8yJVkHOW1y874QWmTKqMYNhcIt31Smi2nqcIUrYzBr5JyGEnV3YIzGF2ES1XLisBlVVa/JIa5/qBiyOZlV7zWbyROUywsV8vYAhnj60MACjWkksJEqxmUlKBgxVFKcwO/lZ4ia0O+C0fqi2r5b4Sp3AQHcyiqeJ4CVIfpMfmj0bzlwLdyModxqNyeW89Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=8bytes.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Uj0GAiJEYPw/jmGD28ifdNZ6OcY6n1fPJPxiM0BuWtg=;
 b=ciLzQdQ9FJYiiZ3Up08r60R116SiwlLwTITcqKCokuQiB3pTMUIIy8TmA7Y0v7XJFYDyXrrp7IPwKZDLiOq7YBNxJf2/LYT4rByL0rr1boFHe1Um8fWBmMEQvGgA/NWH44Penp4tCl50nxEK0f5RKyQR9lyoDs+yNw7jRCzg7c0=
Received: from MW4PR03CA0010.namprd03.prod.outlook.com (2603:10b6:303:8f::15)
 by PH8PR12MB6891.namprd12.prod.outlook.com (2603:10b6:510:1cb::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 10:05:14 +0000
Received: from SJ5PEPF000001C8.namprd05.prod.outlook.com
 (2603:10b6:303:8f:cafe::48) by MW4PR03CA0010.outlook.office365.com
 (2603:10b6:303:8f::15) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 10:05:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb07.amd.com; pr=C
Received: from satlexmb07.amd.com (165.204.84.17) by
 SJ5PEPF000001C8.mail.protection.outlook.com (10.167.242.36) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 10:05:13 +0000
Received: from kali.amd.com (10.180.168.240) by satlexmb07.amd.com
 (10.181.42.216) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Fri, 4 Dec
 2026 04:05:12 -0600
From: Vasant Hegde <vasant.hegde@amd.com>
To: <joro@8bytes.org>
CC: <iommu@lists.linux.dev>
Subject: [PATCH 31/38] iommu/amd: Return -ENOMEM when SVA PASID allocation fails
Date: Fri, 4 Dec 2026 09:56:29 +0000
Message-ID: <20261204095636.335222-32-vasant.hegde@amd.com>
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
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001C8:EE_|PH8PR12MB6891:EE_
X-MS-Office365-Filtering-Correlation-Id: 62d83b7d-5a25-49cc-8f88-08df51ee16c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|82310400026|23010399003|376014|36860700016|22082099003|18002099003|261009223027099003|261028144727099003|56012099006|11063799006|261022105027099003|10067099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info:
	wz6+do4LZUUjFCm9k2q848cxW4Nx2XoTJCmvx+ezUyoenmxLar6kX6boSkM18yFyq+Olxjy2iSQ0t3mQgBuzmWLnPerN+DQcaiHRK6GRBaqk15gZeTbqEIuoIyh3FQWKmfAEkycerYcwwIYsciabJ80StWzHnbmTXlXD5ZreebLXvG3kgQTO73WYW/1PHJ0SqG4nuJqiMAkAWsCPuJKDUt6ta2xb6SiED4maU0Iou0BLyFTV90ItKFG0zpzuwjnHwv4anCVwL0xoEySm75gBL+iEQptIb0dJERHXaK2kPvcevXMfbtHpUBSHfPoqpAUpAwDu3pPScC/pfS2OfE2dxsO9/aakBD6josG8xSBLrgbCoPKuq3RKD0MZ8p37jA6wJ+ShOgjZ15S1irAg6uuXmMGyybbEM4Uht0t827rJiOd3sxjce4Eivelnc2G5NezcRMBUfXQQicrP0SDqo3vfiwbVTdwNE92EqPDyzkPT4yU+R4k4Jk3sVm9Tl6fb+av3E1J87exti70QeFKKfWdwPAftcH1VZdRJMxaeBAb0LIsQA72uNbX30YkEMH6zbDUDNUg4cVyy6axSlDKYfdN5vGXJM8LseMU3C7rDCeh4hyKV2ABg04Yafcto61jRY8I88nd3OxwC3vwAPRj/unA345T5UEueFWlkjOu5e3KYq3DGItJzCzepgvfgrBmgYuLK5RHsl0D6SMoZ5PKBb6oZAw==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb07.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(82310400026)(23010399003)(376014)(36860700016)(22082099003)(18002099003)(261009223027099003)(261028144727099003)(56012099006)(11063799006)(261022105027099003)(10067099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	R2yix1/iMlK56N2sFbb+hg2/J/bIVH4MBovnyB29cYEJG/f2oVkxTqfzwQzCuHvrazGRGn/iBFQvZ7qSt/ZnEDrrBxu6zbAXsNg0EIHEL47P8oKprrPx0nv8r7xYy5C5otzMBRdI+zImpGmaY2bAzVsN+ZuH+xP3/LsIS0Yhulrn+CBPPvPRHJzAWmUBpDb4+TOgkDO66zUwW7EnnWkuaHUXERPSC/VAFARMrPPRwesPUk1b0k+enj2qmjD5KFYY+FcJPd9rs1ct5vB/kk7UiFJGHcacKl7Q7qKnjBm3e1Mco4gCnUo82fuv2Qu6O0prcUufYcAEOvx81wQtkoElkETmcSdrHXH9tJr/62ym16vJhhbiZQL4+zg6+FxWx9hwVUrAl/toPn76cNRsqZUt1CQmIRSQxN6VTxkZZhG7qeowlq+icsGjDP/I4jIJVBp8
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 10:05:13.4930
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 62d83b7d-5a25-49cc-8f88-08df51ee16c4
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb07.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001C8.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR12MB6891

iommu_sva_set_dev_pasid() returns -EINVAL when the pdom_dev_data
allocation fails. An invalid PASID or a disabled PASID is an invalid
argument. Running out of memory is not, so return -ENOMEM and let the
bind caller tell the two failures apart.

Signed-off-by: Vasant Hegde <vasant.hegde@amd.com>
---
 drivers/iommu/amd/pasid.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/amd/pasid.c b/drivers/iommu/amd/pasid.c
index 87fd2688574c..a5ca5c2b8241 100644
--- a/drivers/iommu/amd/pasid.c
+++ b/drivers/iommu/amd/pasid.c
@@ -128,7 +128,7 @@ static int iommu_sva_set_dev_pasid(struct iommu_domain *domain,
 	/* Add PASID to protection domain pasid list */
 	pdom_dev_data = kzalloc_obj(*pdom_dev_data);
 	if (pdom_dev_data == NULL)
-		return ret;
+		return -ENOMEM;
 
 	pdom_dev_data->pasid = pasid;
 	pdom_dev_data->dev_data = dev_data;
-- 
2.31.1

