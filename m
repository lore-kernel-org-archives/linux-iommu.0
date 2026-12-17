Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.57
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528367;
	b=CSWiJWDC3gV+oAVim1RfggsDfEFHM+986tyVH2z+mX/q1YiKdeu6W7CKB2PL+S2Rn3RP
	 r/ZHGxQX27CzH+KEeW5TajD87xqrTM1O18Nl4/l9fpU4LCZ8Li1bExS3G8gOcW4BBuoPK
	 83IyZ0yro3mc9tH375wmJZZLLCh+4qdQvB8vueqK8qTF3x2Am14d800auLbrYwZR95qk9
	 jrDgJp1Hl9Gp+jQJhB6kfmb1h6/Vac1Dr/5ID/RVBPBxQfwA0TZPFFko89Z94A+9i7gT9
	 efO57X9WfGqFco9N0G2S+Zt1JP6mK4umk27TznLky14IDOggO4nYLgDx7y2/VQi0nIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528367;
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
	bh=zhOJdrJmyaCikuKhesV8PgLozkYm0Zq5S0CHgUE5B5M=;
	b=NNM23fNr8J0J42QTs3hfzvKOfMzT5i/i3V6e0YA7FANre9MYtjEK7/TJ4ZnXLXxKbL/W
	 vgocE1E6/tMgHTpQ2wuKr4dAlbf7Ljw+9FRriEHq0e/KvWYx3IG61EWnkBFy22Bq2QMRC
	 3tIuUlGS6koACA+U96Aus7Z1566piG2GdsxNuOpNa9R5/4QKS3tE5S/wvjOFvi2pgwycr
	 CiGUU0CMx8jfT+3FiFCkD7mCzMJ1Gwucu5u8b45zQzjJTMOTMTKWVHC2zfdgEht3izqBj
	 6tQP1s81xczDAkQfOaBLRiTlq/D3GBokssBYd0uRUfaIK0G9/Ju59EV8g0bcCkwEoDg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WXmyUV9h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.57
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012057.outbound.protection.outlook.com [40.93.195.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C07606A32C;
	Thu, 17 Dec 2026 17:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C07606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=WXmyUV9h
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yDWeiPggG/ibwLeKjgHSLq4ZgkgGdp8r1c8Ip3tchMOJFPpbKx3bGGvAenKqoLbtgk9wEdbvQUAUXdjj2+brZpvqxVgYSLv5nr1mW1oe5k+iYbYk+QXgYdl+zQzhncHJt4IU9nEtmfZ99ljiu97Czu2tUdKFkANkU4UQYB7F4TNLeyVK6CDBuW4tt+nWFT/yIy88bRqLIVpV4FM5ZkQW6GGw6+SFHWelLxXsetgD/iUCJuzgxyLzYbb9lDjdeMbhBjccpKBl7Yy16qJeI2U73eLE3780uXQETKDCeziA8AbOQd/BWVYzYwVgvd42KzlDkHEBji6e9x+XIc6CXzLwJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zhOJdrJmyaCikuKhesV8PgLozkYm0Zq5S0CHgUE5B5M=;
 b=gnBenHpOpgSixnQ467V1mxtP0LVZgl7eK3lPzu6J5bs5AfPBtofSNFgEKh4J7sGWYZOpi8k68TSHoxdqfAGl0qH59Spl1Smfx9fl6UtGmz+xpmdNmvmD5QBbK9ctHPyGlY7BgWFshFAJOkMzt5Gcpb5t124bE5tJ37ECe4AXaljmoF2LMxAatxdIAd+KcO27MSG7afCwjQpqqgEX4QK4u9eaBNThjptseCMpwb6RFnw1WcgfyAkyDafFyAwj1PrQAssdZdGmvOHcykYTJwX812O+mkCMVlniQ4QaEHZkQTtGSvfQEv45XMagUzKvym4z9RFCqYMH3JG7bGZRYD8PCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 216.228.117.160) smtp.rcpttodomain=google.com smtp.mailfrom=nvidia.com;
 dmarc=pass (p=reject sp=reject pct=100) action=none header.from=nvidia.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=zhOJdrJmyaCikuKhesV8PgLozkYm0Zq5S0CHgUE5B5M=;
 b=WXmyUV9hNrT/epTZeNWKt+l8rUo3n1JKVmO3kbuXRDJaTspi77iobSv6w51E/d4QiVCryyYYEKiYp8eUkgksC3W6kQ7e8EsKJyqxgXttiN2mLZdD9Bc9ymB98/enjalykIsXl2XHSBDXAvjKxgtu4JKftld6cwASyUaS8MbaNWRH95A9v+ZXeFEB6lgHIfp1LWlD57zkZmafX5z9nmCJXuuzfBWYl4fW1OjkRWdDFSi7LHerG903bhfbwpko45AWjq9nQuylFs5awClEZ/oloMAZZ8ay8PzjoN0mRmMH78Uro07W2TokkVDwIbTUQcYL13tJcBXnsuyiZ2vq4M4QaQ==
Received: from DS7PR03CA0173.namprd03.prod.outlook.com (2603:10b6:5:3b2::28)
 by DS4PR12MB634945.namprd12.prod.outlook.com (2603:10b6:8:514::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 17:25:59 +0000
Received: from EA8PEPF00000006.namprd05.prod.outlook.com
 (2603:10b6:5:3b2:cafe::39) by DS7PR03CA0173.outlook.office365.com
 (2603:10b6:5:3b2::28) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Thu,
 17 Dec 2026 17:25:59 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 216.228.117.160) smtp.mailfrom=nvidia.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=nvidia.com;
Received-SPF: Pass (protection.outlook.com: domain of nvidia.com designates
 216.228.117.160 as permitted sender) receiver=protection.outlook.com;
 client-ip=216.228.117.160; helo=mail.nvidia.com; pr=C
Received: from mail.nvidia.com (216.228.117.160) by
 EA8PEPF00000006.mail.protection.outlook.com (10.167.249.229) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Thu, 17 Dec 2026 17:25:59 +0000
Received: from rnnvmail204.nvidia.com (10.129.68.6) by mail.nvidia.com
 (10.129.200.66) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 09:25:28 -0800
Received: from rnnvmail201.nvidia.com (10.129.68.8) by rnnvmail204.nvidia.com
 (10.129.68.6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Thu, 17 Dec
 2026 09:25:28 -0800
Received: from nvidia.com (10.127.8.14) by mail.nvidia.com (10.129.68.8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58 via Frontend
 Transport; Thu, 17 Dec 2026 09:25:26 -0800
Date: Thu, 17 Dec 2026 09:25:26 -0800
From: Nicolin Chen <nicolinc@nvidia.com>
To: Mostafa Saleh <smostafa@google.com>
CC: Jason Gunthorpe <jgg@nvidia.com>, <joro@8bytes.org>, Will Deacon
	<will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, Catalin Marinas
	<catalin.marinas@arm.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	<rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Johan Hovold
	<johan@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>,
	<aneesh.kumar@kernel.org>, Mark Rutland <mark.rutland@arm.com>, "Pranjal
 Shrivastava" <praan@google.com>, <linux-kernel@vger.kernel.org>,
	<iommu@lists.linux.dev>, <driver-core@lists.linux.dev>, Sonang Patel
	<sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
	<shameerali.kolothum.thodi@huawei.com>
Subject: Re: [PATCH v4 6/6] iommu/arm-smmu-v3: Probe a guest-level Realm
 VSMMU via RSI commands
Message-ID: <ayQbBpmBdgxUoymV@nvidia.com>
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <b918d8ba81427a49c83e7176fed99ff222f764da.1796069375.git.nicolinc@nvidia.com>
 <ayLIW_pfXCMyldTX@google.com>
 <ayLb0nMus7Nw6dHx@nvidia.com>
 <ayLpwmTtdOXym2V_@google.com>
 <ayMLTHgvf+ujUe3h@nvidia.com>
 <ayPIwqfWpLVZYClX@google.com>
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
In-Reply-To: <ayPIwqfWpLVZYClX@google.com>
X-NV-OnPremToCloud: ExternallySecured
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: EA8PEPF00000006:EE_|DS4PR12MB634945:EE_
X-MS-Office365-Filtering-Correlation-Id: 6469e983-e2dc-43a7-1d4f-08df5c62d0fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|376014|82310400026|7416014|18002099003|22082099003|261102123227099003|10067099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021135927099003|261021123027099003|261021121427099003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	hB/IH1aeCQRJM8MqeOnmqaiZmPwSSbeueAhujZyNGV2Sg91eHt6uT1mU3y/BVlWE1K6od+dkkqN0tNwvZQ//0K7v7ScLhTiLd7EObjV2z0Pp1KNlGqvNCLYqk7ZlDVCJQkTHgWNyhj+GwBj+XbghmF4BtmnN/Z3GeGdHfd34q+mrAKNXJY3sSpvDB6ys5F7fEs92NaYwVkEefQf5tFAdkkVDvDYmfeDBjNwWHYmDkvjlCWh+z1rZb+shSVGM31I08Qr3xGEJd2ZJoj2H43IChC6IxM7BItU662RcMus/E1ysw2XUctNw4cJQMX5mUMsyE8JeXKd05r/G+ObXvpnYrkQ4v/eWcZ6fcptI3PVpwBe1RYNliVNVXr5IZfjDoQMiAmqH1A9RMzuxF+hxIKO91ASGEEoYuS2L2GcqhlOdb1eczgNdUEySD2klOaHx1dFzgIHDv0dAy8cHMpGCv+pfY6lW17TCUO2kmHO6/7DnRIEFOIanzGwmEFGrDUPjb041+FOdgZa9e4OxPE2HPTt/xFiu5HKYMI3tkcUQrmBm6chiklNoSZ+I87tK3xeL+8qyAkf5RgkS+ihkv9WXhvyGBgIq1rTARwp17lzL2Ayi6xJ7sIFg9+u/AlyXzqnlTsJzVKfCDh/QfClUOW032T0tBqh2rdvH+2YKT599aPgxY5koFAhBB1Ou5j1jsYsrsLXqQtPk5RkfPtum5jDPRhFCYQ==
X-Forefront-Antispam-Report:
	CIP:216.228.117.160;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.nvidia.com;PTR:dc6edge1.nvidia.com;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(376014)(82310400026)(7416014)(18002099003)(22082099003)(261102123227099003)(10067099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021135927099003)(261021123027099003)(261021121427099003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	xmOlnMCV2yjWWrdB8ZxGPQf0Vn6bnlclWNaWjTh9Q4La9w2yiiJQ2I9f4IYWoXDIxiypDwQCZBiWB1bz/eaorDaA8mDLuYaRB7bZpWTWxH8y+s4KSQZSBGSBvVgsnWIPJOqQZSeM09TfChQYXZPyDoaUxSrW0KMPEHwhYbnCZbabbwJXsEV3etz7odLdM6oI5DVixVMbRxy5L+fGpAZY65NpkWdMncTRP+xNkzulGADWIOjsBs4wcMpIMJiHLlLykX9LIh+zal7QR5U30b6D8/7B0cIqkto/vwot1IcTi/PuI0LXbzGFoU9LXC4xMO/EEocBnkCSVwkTBcruN7kGtWkuihzlaJAYNGyGy++wJ7fbZ9uQ8o0v5HUZ8RJ2wwXygl9DhE3HkM0lNbJ+eU5WHFugXGydj/avLeGi/1warLyBL9WNEOcyl0wRF37Gwfxa
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 17:25:59.1711
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6469e983-e2dc-43a7-1d4f-08df5c62d0fd
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=43083d15-7273-40c1-b7db-39efd9ccc17a;Ip=[216.228.117.160];Helo=[mail.nvidia.com]
X-MS-Exchange-CrossTenant-AuthSource:
	EA8PEPF00000006.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR12MB634945

On Thu, Dec 17, 2026 at 11:34:26AM +0000, Mostafa Saleh wrote:
> I agree the VMM is not trusted, but the FW must be trusted by the
> guest kernel along with the tables it provides.
> 
> In normal KVM, that's not a problem as the VMM can corrupt the guest
> in many ways as it can access its memory. For CoCo, the model is
> different as the VMM is not trusted, the hypervisor/guest bootloader
> have to be involved.

I agree on the your point at VMM.

But one can argue that FW (e.g. DTB) is supposed to describe the
HW accurately, as it's not a "config" to turn on and off certain
features. And the realm SMMU on NVIDIA chip does support CMDQV.
So, such a FW describing CMDQV is accurate.

Instead, it's kernel's job to attest the HW. Since kernel hasn't
got a way to attest it via RSI, disabling it in the runtime is a
reasonable way.

> But the DSDT is still generated by FW or the VMM in that case, no?
> 
> And again this is beyond the cmdqv, will RSI provide a validation
> for each firmware property the driver consumes (as
> "arm,instdata-override")?

It's not really "beyond" because they are very different:

"arm,instdata-override" would end up in the STE in the IPA space
where RMM has the full access so RMM can validate it.

CMDQV's MMIO range would not be attested by the RMM since we are
missing the corresponding RSI. And it would be wrong that kernel
carries on with it staying in the shared space. And RMM wouldn't
validate either after that.

> We have to assume the firmware description is trusted, otherwise,

Robin's remarks on rejecting RMR in realm suggests differently.

> we will need to add such defensive checks everywhere which breaks
> the point of virtualization.

I think that check is needed where FW could open a path that the
RMM can't see.

Thanks
Nicolin
