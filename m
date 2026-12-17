Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797530798;
	b=CSA/tf67BBSy/RvCpLMehTqGgM3YtLc7pdIBvEt/wz8XevrObKD058H81g3poW+OAf0p
	 1PK9JSEDXavglXGomeOFJTT+A8DBqHFlsL8KmLiFz9Q/AhrXyV8FLSgaCKDQ6OqkeVi5a
	 S8+Q1RUoEkDhDQjw+RhNVNtdT+0Gjiv1sBsdZQlL3PTDyG9qodp3xKQQ4/fJWTq+XuhX1
	 oN3S7na/bMOJx1TSadkumRjTRa8eBM/JqSMSM+UC4KEvdY9SHMlK4iHwbADWLvSHnzpIA
	 d1EIcYj1+YykP+e8IHUjDYjMyUBXbcVJiL4eEKCHVNQ+lbIl3OKuTL8KifObbB3U6GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530798;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Date:From:To:CC:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-NV-OnPremToCloud:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=pysP6It1IxWI0uAsegfzrpGPE5k3QJK440nEeuNIfoQ=;
	b=JoGZoCynL/wjltv5Mhz5wrSUnkvCLh7LD8/v71NOPd8nmm1f2iLbYUHucZ0EBlG1rf3o
	 gwvvu+BrnjROcZLqGoAwezYspNRoZFgLsENvuQA4SH4MjRv4QIhGOZdstubrhnNCGyLSr
	 GwS3ISlnaRuhB+RNE1Y112kDGtHrnU+hmXmItfWMvn9U8r9stBAfdfDG7AoPouQHOfi55
	 bCiwquL5zTCGEhgxleVpfK56qKjavyvsXRuGfx2q4tjDj4qPW1+QAl1pHldd0cyovWXqG
	 Bpnk4uVi8EuvtLf2nkqMvr+QJsp7/fZWjRnm1L+jCGeQ0cvOf9niOt9+tD/YTQD/t2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pi8ADVNQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.67
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011067.outbound.protection.outlook.com [52.101.57.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4230D606A32D;
	Thu, 17 Dec 2026 18:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4230D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=pi8ADVNQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=U0lm7tRWhxBQL01/hYBSjGevfUWkGKvhwSjolvAfllszL5bACKgttsRZ86VrLZbAXH98WgGAU5jIeh4ffYcXHrbT9F0MMjdG0eMuF92u2HuUGAAcW49nukmzpEr9LGZbsHxKunLFV5IFCndBM1/cPz4MsjFkWL4u2vsR1TLUINXsx9fUupm7UuCZgc/t0+ES/UUcPgGetmGdGL93YB5zka3oKAncXJ7VHD7e99zYeXRJAPUI19OC/3aHcH/CjAg3PzqFcV86vbhk/7Dda+hy8XF0YtZN1iU8e1NTfKoUSRhRcDGCWpf+Uv9+p68hbiDl1pZ2Xi0kkuKZjg+FoW/Pkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pysP6It1IxWI0uAsegfzrpGPE5k3QJK440nEeuNIfoQ=;
 b=Ur+ZEIJQD/YdQ+O77b8ezXyWS5VZcCkOi2lNtpsRV+9PA5/v51k+iJYFBcYb1t1IOKtTQIASUx/l24F+aixbrGDNqCOChl2rJEzlvkWHj+Ecpme+iTq6iVdH+YFtJISx2Lo2p22V2L/1Y9wo3OpAXBdWOlCCo1m0ogKbQY01tLldtZH/LC9l2lqZYLiGeQdVNhSVyb49KqVpYGDv33/feiMzV5tQSCu7do2IwVvTxhGpT+vmsGsblRDGU2VVbCpMCXjgLblGpFLAkv9LxhuxE6D/CgpWFs8EVaWaUitNTTXh/asMRFEs0mhHTxKOggmI70siY+1uF72AcqO7Xl2XeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.118.233) smtp.rcpttodomain=arm.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pysP6It1IxWI0uAsegfzrpGPE5k3QJK440nEeuNIfoQ=;
 b=pi8ADVNQL7cNS8+WK8ZM4JYg91jGZX+eenrFfZpWEhSVwrx58x22e6zpZ3UjtaLfF1HTL8jl9EhTcRAOQW4E88AjBsFNxfS3MpZ6RKVEp+CXYzaOobvsvimo5i/Uyu8SNgJ+ux7GfXacjX9x9F4fUCONxRXj5KylaoTXoAd+CPiHxYF355+aaYcm/Jf5y+ryWa0n36dqaxJE7IGbh5h5Slhi+l+dA4JXANLtuG/11qmEfNJzbJTE93zZnHzKkNEAo72iG6js7il98CDX199Leb5K+0z1LRKKCAEGe3hFnfVARZFj8O8E6cunB5byJcNUcsf0k/yjoQqaan6wGd/4LQ==
Received: from MW4PR03CA0244.namprd03.prod.outlook.com (2603:10b6:303:b4::9)
 by PH7PR12MB6980.namprd12.prod.outlook.com (2603:10b6:510:1ba::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Thu, 17 Dec
 2026 18:06:14 +0000
Received: from SJ1PEPF000037BB.namprd05.prod.outlook.com
 (2603:10b6:303:b4:cafe::af) by MW4PR03CA0244.outlook.office365.com
 (2603:10b6:303:b4::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 18:06:13 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.118.233) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.118.233 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.118.233; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.118.233) by
 SJ1PEPF000037BB.mail.protection.outlook.com (10.167.244.202) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 18:06:13 +0000
Received: from drhqmail203.nvidia.com (10.126.190.182) by mail.nvidia.com
 (10.127.129.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 10:05:48 -0800
Received: from drhqmail201.nvidia.com (10.126.190.180) by
 drhqmail203.nvidia.com (10.126.190.182) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 10:05:48 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.126.190.180)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 17 Dec 2026 10:05:46 -0800
Date: Thu, 17 Dec 2026 10:05:44 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Robin Murphy <robin.murphy@arm.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, <rafael@kernel.org>, "Danilo
 Krummrich" <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, <aneesh.kumar@kernel.org>, "Mark
 Rutland" <mark.rutland@arm.com>, Pranjal Shrivastava <praan@google.com>,
	Mostafa Saleh <smostafa@google.com>, <linux-kernel@vger.kernel.org>,
	<iommu@lists.linux.dev>, <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	<shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
Message-ID: <ayQkeLl7AtvjEy2e@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.6138163221081549696.b4-review@b4>
 <13fb5b58-1945-4c4d-9b68-0dd6d048405e@arm.com>
 <20261211203448.GA3108195@nvidia.com>
 <axx1rksrpuHf7Yg8@nvidia.com>
 <e68352b9-7f0e-406f-80c2-680a239a9839@arm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <e68352b9-7f0e-406f-80c2-680a239a9839@arm.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF000037BB:EE_|PH7PR12MB6980:EE_
X-MS-Office365-Filtering-Correlation-Id: 163127bb-522c-4f40-cd71-08df5c686fd8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|82310400026|36860700016|376014|7416014|1800799024|22082099003|18002099003|261026121527099003|10067099003|261021135927099003|261009223027099003|261102123227099003|261021121427099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	mo1tFPZsiBW1t+m5Jqrk3uOTiWTn4BezLx9tD4b6yoWfK8NwgTEKNtJoxqpB7uFLixpj2PIiAhK87g+iC+a6ZmdjUIpwtQJy7GACEzX2B3qnw2f9OLu+t8Pb7Mtsj8v5ATJp06T+WEFDR1K/rB5DD8S5QTsP7Lw5MGjHtvEgdeKMhXVKi+5SHT2kmdbd9aI1Qudea88p7CCgRUgifg2jxzPtiURnYgvWj2cwFYeztYKTKITgU7/BAF01X2eiylNFJL9U9FO1et9nNtJ4qGlXA3ICiqR/4Do8QV6ixAuWhiC/yQWn3ShK87qmjRBYOaFDsNqtQXbyv0WGgw/CBQGyYBvC30MYoUgBmBg1Y2PZ0X65gL5kvgqExagDrTTCoobSlfcfCvTRa8gYk+SsVB3S/1rpXwPlEYYUHDFQ3Ok/Kme/078sMjqfrLqOcfQEW0N54vjwg/ZaZdKtsKacSz9hrBWxWLsfDNeBIHj9Cl/DoQhAD1R8Dgcj8WhKsrZTbY5xSy2+nMzINAnHNrb8eZebm5lv5xa9qXhnRcVAu2o/z24y569rVIZ0fifRbrYNWF3cKf838HwtFAN56cLnFY/0XrriUccS+CBrmiJsKLjFotGYJ0/6YqDVCw/jpR5j6AxRi9Qs56Y9Ne2OgFWMMhf7t+VlUgNfQ7Rh153ennOxzdSNL86gfHHTXDkFZPdxgYIJVFgBfuYOvQFb6kC3vHRVOQ==
X-Forefront-Antispam-Report:
	CIP:216.228.118.233;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc7edge2.nvidia.com;CAT:NONE;SFS:(13230040)(23010399003)(82310400026)(36860700016)(376014)(7416014)(1800799024)(22082099003)(18002099003)(261026121527099003)(10067099003)(261021135927099003)(261009223027099003)(261102123227099003)(261021121427099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jHa/ceqR8ptethaHjnpL6S0nFixtezKUpjwZM5aufj7cEkB9JluSQDeNKgv+4qDD3+H9CxdHbNymRaptPjm5sMA4A2bskb08dTMArJWC0r/yrKi/IGDGMWMgsPCCkxHwHR5TMfOFMgQtf45Ld5rrIcX4kXdzQ5B8GDsBrzXec9OEByEHl8k6axXRPySuNjzL0Lc/Vbr7qTGYn8D13o6uo6D4w4kwzfWFoLvfnucYE9O8Xzyjg3fLE6UoQ3Y+TLwTKY+3b6RrIH0L01aWb9ZmrFuJUzNByaYjnxzzlWapaCUJRvzYwtGSJiyJHNIRs5+GQ48wBgTiyG+ZzMdsdqRicYmbutUpoElvSiSV01bnRq5Mugv42aCLM62Lo6IJTDmVvz9GRSELFKOXcnh7xK0Gpnd8E+h3AnB9FnFynitLfZktTjF9eaUWwdtTRKkZtDlb
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 18:06:13.2405
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 163127bb-522c-4f40-cd71-08df5c686fd8
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.118.233];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ1PEPF000037BB.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6980

On Wed, Dec 16, 2026 at 04:06:12PM +0000, Robin Murphy wrote:
> On 11/12/2026 10:14 pm, Nicolin Chen wrote:
> > In that case, maybe arm_smmu_rmr_install_bypass_ste() should error
> > out for T=1 vSMMU, instead of silently skipping?
> 
> Yes, that is where I believe we should start from, at least. If we're
> booting up our confidential environment and find we're being told "oh hey
> here's this unidentified device you didn't necessarily ask for and by the
> way you must give it uninterrupted access to all your private memory at all
> times", does it really seem like a good idea to blindly accept that?

OK. I added a check before rsi_arch_dev_activate() so such a case
wouldn't be allowed to activate the vSMMU at all.

+static bool arm_smmu_has_rmr(struct arm_smmu_device *smmu)
+{
+       struct list_head rmr_list;
+       bool has_rmr;
+
+       INIT_LIST_HEAD(&rmr_list);
+       iort_get_rmr_sids(dev_fwnode(smmu->dev), &rmr_list);
+       has_rmr = !list_empty(&rmr_list);
+       iort_put_rmr_sids(dev_fwnode(smmu->dev), &rmr_list);
+
+       return has_rmr;
+}
[...]
+static int arm_smmu_probe_realm_vsmmu(struct arm_smmu_device *smmu,
+                                     const struct resource *res)
+{
[...]
+       /*
+        * An RMR describes DMA that goes on from boot into the OS. Only T=0 DMA
+        * can do that, but a Realm SMMU only translates T=1 DMA. So an RMR on a
+        * Realm SMMU is a firmware bug. Reject the SMMU.
+        */
+       if (arm_smmu_has_rmr(smmu)) {
+               dev_err(dev, FW_BUG "RMR found on a Realm SMMU\n");
+               return -EINVAL;
+       }

Thanks
Nicolin
