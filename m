Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.22
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797642854;
	b=KpGdx7rKQGsbnSXIvRSGBkHRHETWX95FBtDZ3JaShUfiNDNQMtKGFrKsdjUk6lvPwegI
	 ky3h018i4imU8o9b4kId4NA5S3JmAMhlMtxohywBXJD5wq5OwUh9EvM10afKkOl6qntoH
	 4y4QyZwloP2kjxfP8SrAXVAM9xz44/Fn+buS6ko/LYNm75xrkuZfhI0ck53LaHINsM4+m
	 PJSUTkWwUxhIKdeQj107hSEXjV3Tys5S76IsVjp6TF36/PLF1LvAs1D8WrlmoP4t6klAF
	 w2jHXX1SQJxyIQCmX+cYSMiUPTIQaxaroEV/LaaX8t/jYo4bIfa3qZTtPu6/745pBIQ==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797642854;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:nodisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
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
	bh=m3eQ3lU+1KMardYdYKNGuVICzvIVQKNmdkaV6y8d5zY=;
	b=fpf//0/bx3laJSVEC7WvDpKRoh5DYUS1wF5HHlNMj9oFoVutBOqyrim+qy6o9ipxAmZs
	 W3JPJxcrbxVBdzTBYwO7nTfH66mbv3cukZbC9HO7F/C12LOr6OC94Yq29nq3wlrX2QrNj
	 0dUmvApoiwM+x8hCGb9dxWmIXx4M0i6J5wu6BjChLU8BPRtKrp9yT8WROxuMXODvAuKsR
	 w8hacd5ffFPdFFwRfoJSoBbfSDfI9MHgDZfhOqXjOu+XpH1TAVONlAZ2yIZqbDL+4F83X
	 XBCgxSpadX1qe0Bg29Wupus0rzP/Pxh55TWuPpEe+zSxQdFz7rjl6iBrkJC7WeekvLQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pDvBmfBn;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pDvBmfBn;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.69.22
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010022.outbound.protection.outlook.com [52.101.69.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84379606A339
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 01:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84379606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pDvBmfBn;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pDvBmfBn
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=vmLSev+VM17Sc9kTrva7dWAHCvu4sQAvn+2xHNNC1Qoj2BgD55Dc67bAOcdw2VoN4grxwh/8ZEuVfZwHdjnU3I9lDNttTNMxpv4Iu0EVix4EqRB+JA37NCJPSIAQH+THOkBHqGGUfFtX8THMEFnHSVcAI1auYihI6IrfAorc1UQ0/HlsRy8CChHqQQ0iQFRvvVUGvnYFy5PIZw8tqKicl49/HrnAhfbixgNWto8ME1wR2zcFiY4g8RDoFzlAHayqBnJccwZIwBj+ZxOnCCcv2Tv4fzWEdQY6IdSo5YnpTBI1/GCSFK8O6qJKLwAkJxSQk+GKkfnMg2nW8If9yosYTg==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m3eQ3lU+1KMardYdYKNGuVICzvIVQKNmdkaV6y8d5zY=;
 b=BlVeLr7YXEz/+xZ7/3aHO5GTuJwF4S0+nklzAgx80c+4OBEMkZFoSvJOl6rT7op6SyPANtRvW1sxWmfql9/G58xi5I5Lzwg9jDCM6f8wZfCBkRplbTVnbgVporxrPqwY9KKngZbfAs2fLG5t5L2QhcWaEQ5u0UcHWLdVKqQrCaboyp8yrz4ZxY8usvfETwFBWUqgjQx7mRCStGiSj5uI9LpDYQJ2YHTsUs9sqN+/94403XRGuP9mLZ5E3mfsJqkZNIO0XSvhyV4EtK7mNsJy6rDT3RISOt7JFGDFmxlq9jF7ruMCZfbpm/2+35f86Aa1cMwjZAEw+68uNPontLrPcg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=8bytes.org smtp.mailfrom=arm.com; dmarc=pass
 (p=none sp=none pct=100) action=none header.from=arm.com; dkim=pass
 (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m3eQ3lU+1KMardYdYKNGuVICzvIVQKNmdkaV6y8d5zY=;
 b=pDvBmfBnm6inrRFG8Kkj10jYB+Y1H9IKWK3n+h4zi5qV0k5APT9PmauIIVz/Y9qjIDsI9QzQFXjrf2McKZ3XpWcjundwqGGxmVPl44sVmC1GUqpXfMTYGQX+CHMpZ93a95ewjuHSJCS5bic0P4e7vQM5Bbxv0VJcqjBu1Sqdl1s=
Received: from AS4P190CA0039.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:5d1::12)
 by VI0PR08MB11355.eurprd08.prod.outlook.com (2603:10a6:800:2fa::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Sat, 19 Dec
 2026 01:14:07 +0000
Received: from AMS1EPF00000091.eurprd05.prod.outlook.com
 (2603:10a6:20b:5d1:cafe::a2) by AS4P190CA0039.outlook.office365.com
 (2603:10a6:20b:5d1::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Sat,
 19 Dec 2026 01:14:07 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS1EPF00000091.mail.protection.outlook.com (10.167.242.88) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Sat, 19 Dec 2026 01:14:05 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vTvgAi4mT/WxNkIIQK0enHwEsFgrd5iCPrFZ8TEOY7Hjkuj9JGQhgOh0YT7nYIRn6lEx6E5+URnnHVWNCq8jhhl0UK3th837wPe2Vdl2GJ4yOrE1VgRvNU5Hp7lYvPU43G4MlmAsW94lTY86vk0i3xRy3Sbr7T6/+JiFGmXmQL2SMwILZjxcFKVTxuPNoa255+6dI0RS7eDaJU8Odr9auwxbFiLwJPuA9/96LRd9vewSrDzfP9i3W6vecswWVk+3bz2xzF7P5yYEGP75WYH0fbq9A/J2fxZ7U4/xDk5fLyMjH/RT0SZLjcrvZnY40gXRB/meJJO9d7rwmKCiEhbB8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m3eQ3lU+1KMardYdYKNGuVICzvIVQKNmdkaV6y8d5zY=;
 b=yF2vVxS7f8PcgKeNzOlYrecIE98hAwU9kNSugyz1q0ZxJOvwrtvuafRG++jsSFbkPhusDixwYy1F0IQ24JZaDqKmVEglGFPeFNx3OVkIhkX0DobAdhEdgh5oVmzkTS0LMkZnUq78cPoocqRIiPq85v74C+BmSRyAJe8BcMGLeBc3qfKLUFhWWr43CWlMKATFtl5tAd9eBFEBvKazuYCUmagr/Lbn1enyQW6wLRHd/hvaGUZpDI41zAftvAsKYCpa6s9IYEZwxaL/Lym/99+qccXSK1CMJyZSEjjLKMUJcYczv63SX+2dK0E4Kt8W9LUGMRdvCz72JQY+sZznPzocEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m3eQ3lU+1KMardYdYKNGuVICzvIVQKNmdkaV6y8d5zY=;
 b=pDvBmfBnm6inrRFG8Kkj10jYB+Y1H9IKWK3n+h4zi5qV0k5APT9PmauIIVz/Y9qjIDsI9QzQFXjrf2McKZ3XpWcjundwqGGxmVPl44sVmC1GUqpXfMTYGQX+CHMpZ93a95ewjuHSJCS5bic0P4e7vQM5Bbxv0VJcqjBu1Sqdl1s=
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com (2603:10a6:20b:605::22)
 by PAVPR08MB9529.eurprd08.prod.outlook.com with HTTP via P2P; Sat, 19 Dec
 2026 01:13:30 +0000
Received: from AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155]) by AS2PR08MB9786.eurprd08.prod.outlook.com
 ([fe80::d721:dfdb:2f83:155%6]) with mapi id 15.21.0731.009; Sat, 19 Dec 2026
 01:13:30 +0000
From: Justin He <Justin.He@arm.com>
To: Robin Murphy <Robin.Murphy@arm.com>, "Joerg Roedel (AMD)"
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>
CC: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, Nicolin
 Chen <nicolinc@nvidia.com>, Alex Williamson <alex@shazbot.org>,
	"kvm@vger.kernel.org" <kvm@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] iommu: Allow hardware MSI regions on unmanaged domains
 without an MSI cookie
Thread-Topic: [PATCH] iommu: Allow hardware MSI regions on unmanaged domains
 without an MSI cookie
Thread-Index: AQHdjwFppQs4H/xez0iP3m/IEOpVCrdi8pqAgACaV+A=
Date: Sat, 19 Dec 2026 01:13:30 +0000
Message-ID:
 <AS2PR08MB978655EA86197D453D146918F75B2@AS2PR08MB9786.eurprd08.prod.outlook.com>
References: <20261218150624.2231800-1-justin.he@arm.com>
 <7f45c1b0-d7f4-456c-b177-a29c59f858fc@arm.com>
In-Reply-To: <7f45c1b0-d7f4-456c-b177-a29c59f858fc@arm.com>
Accept-Language: en-US, zh-CN
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	AS2PR08MB9786:EE_|PAVPR08MB9529:EE_|AMS1EPF00000091:EE_|VI0PR08MB11355:EE_
client-request-id: c2264b09-64ba-440b-b760-b7da4856b563
request-id: 9ac41e5b-7732-45c0-603e-08df5d6d4b3b
X-MS-Office365-Filtering-Correlation-Id: 65c69566-038d-4bce-26d7-08df5d6d6061
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|38070700021|261028144727099003|10067099003|56012099006|261102123227099003|261009223027099003|261026121527099003|261021121427099003|261022105027099003|261026140227099003|22082099003|18002099003|4143699003|11063799006|5023799004|7136999003;
X-Microsoft-Antispam-Message-Info-Original:
 7Ms+Quaf58715bl+kw6jXXDjg91rZHs8KeJZCjgR4yIP/Zc7m8H+HEBT+SOBMuF5VyRudTyCPdmwtaGUJVKUdlsMDhTmO4jKevKL0FT0t1jgHJvelNNqewE522YHq+L2nSqbGzkg5ul0wI1IXFGq6Uisl/4e+rUh477kTqa1bPFXjSWUER/Kg+p4zj1MmPCPV10gjY/4M/g2QnGVM46AW+wosFLlTSP5K7MFU+/xzGz46TJCYE9BWKddkn9IEWoKSgJ4NRrlCzKeh9rJOSGPWVhA1AiRtQdscfMxWjqNlIMy4GJlEvmAItQtLmBaCwVUk4Q/UYFw0xPy3201PL0wefjT8XOcqregqsOPsXrExzCXFqZtK+TJdwq1aCZRZXeeZw4JILWS7eb4hb9uwo+e+nWaYPYwEfQ0/5WJoTMu+BjY/AKnCWUmnh8C5uIN8FOqS0vPhRBWXWoEcWQGnLELX47PiHWCmjhOqbvAVxmMq481ryGdvF4xlApFv3RWbr29g8/tVj+xdkVez8tQbgEGkahwob16N7u+mge/cj2AYpZirndnM40G1JXGhwuB1XJ+KUB47lYuu6uU11qnzPynrgP47P+slVJsRcV0r7LtI/7SBP/DGw7a82woWDCyELzvmUlslmfKaDvN5PP73mnPBj8WP9wfIT+TbusNBWP7GVzY5mQNP2xKvG+TlookhhZfhl5tp8Rb7lEnynUZ3DAYivOUOJrbRlNEuTWdsO9syHE=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(38070700021)(261028144727099003)(10067099003)(56012099006)(261102123227099003)(261009223027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(11063799006)(5023799004)(7136999003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
 bPjvcbIHQGv3NTtYA2NQ7eM3Pc3fI5moG6R/z3auWgslEFGoIKaS4cr8Xr4pYIPUqflqYOTDXHdeeA+FRGHaYx/tPUfm9SvxH974h0PY2OUUg+c0StswPqZOZ/haocSdXBOh2nTOID3OmjHw1Lhki7zNayQZD9/ujQfhqBxdLhxxjCKO++5FTk+bDTCgS+ZfNT9qKpIdMeyiv1qypnf79YZjj82Lm4RaKTczZ1Sp0eEXauFH26t7rjJTKG7MlTJPyA5YIHP+OEl8eDukzhqzdzThXMccXJZHn47B09Gtyy9jmWJeeNePcimIBsVHnVy0XNmWTuQMk8daXbQYjy7aWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAVPR08MB9529
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS1EPF00000091.eurprd05.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	9ac41e5b-7732-45c0-603e-08df5d6d4b3b
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|14060799003|82310400026|7416014|376014|35042699022|1800799024|36860700016|56012099006|5023799004|11063799006|4143699003|7136999003|261009223027099003|22082099003|18002099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	2ldUA7UQq1uewg1dqKokSII9oLKVout864Hi8u/Ppy4pWGx3DjVb1JNcRui1fvl57bP2YCBFfE8UZbrfuNfi5ta5hUeoIqi7GVlDMhFLUf9shgpuYHMupsQmdeNR7mmP4dALdR9O10kyaEbD4FCFSA248n7/ueD4TJ4jJlK79dt+z3baV8K2HNxUY4WtlkbLIivJRD3O/95JotCWbKpkyudwkpSS/ZaZKemvwAHOtjf8aQLCfyiN8uWH1BKMA3EwpuUHmvCtTNcEotfo+Ck9jYadpbmYVgC2ChWZi7Xp8+qGG1TyeYgYdo+MN8+pYN/QxYjOKRw/CFY1S2JAZXdp9UqZH2aWVQLbRlyFhAEG29ZTBjoizCTvBGVcDVFpGWsJANjDf+dw9F3N64eW2jLibcCZdefunwkaLJHD4cH4dwSDv+D7uZJGyWCSWaYATG8Usw69i1GT0MzGFSoFawXWVkrftGCRuG1nqvm8Jch6DfLkjeQnYIkddKZWlFCwlrqyUpDIxmOZE0gwlPgYUMiYuqetjIdxa3lnulMa6GamV6dBc5sBLfUav7nBqXSme+rCjfDePTdigeu6dyZnDOeJHv7fv9eEVMdQakFaJW5bQoHe/XqeUOOxsIDvJBgtrU0vNRazX0VQ04+lNZ2u8iz14gb86vvszR06+hNznoYtWdDW1WY24Cxas+6n46mbfyVT/RBHw52LiotOIHuJeTRv0w==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(23010399003)(14060799003)(82310400026)(7416014)(376014)(35042699022)(1800799024)(36860700016)(56012099006)(5023799004)(11063799006)(4143699003)(7136999003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	FcYhvpCPIZlrK5iNkzUOTSZiUXqqfU/dj96Milr+CvXPN3fG1GyL6Ff9O9Y52NmcBfmREjLrdyjNgeEXJDCyYsRYtbBvaTNvR64L1VH0eLKbANa1V3Kh42uYtrS/nHdltp27Nsy6CRGSAQKgnywDnDHn0jwT1JuZNv9l+Dafw7A2j1IGx5R43/yVHiWeMxnf3HPGJd/nVbGEiJZIlVxyjtbFudr8WQVpQOgXdAfbozrMLLoQ7btFyrwR4Fg4OA/ibmDMG1q5FyrYNu3mFhkvtHpHlJfeyNeqLrLTgA0haPT8uCd8evIsEpdnHnLGIbWeeDfK266Q9I+LZUzBTtvzBjjgcAMf5F0LlKqDhAdAwqJX6Pq/GKHnnHd7for8BJ5nekLbi0EowjpSBe3sYtMW0buwfSRWLKg66/nOIZoGaS/Jz+ababci5imA4n1AcguM
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 19 Dec 2026 01:14:05.8653
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 65c69566-038d-4bce-26d7-08df5d6d6061
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF00000091.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB11355

SGkgUm9iaW4sDQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogUm9iaW4g
TXVycGh5IDxyb2Jpbi5tdXJwaHlAYXJtLmNvbT4NClssLCxdDQo+ID4gQEAgLTQyNTgsNiArNDI3
NywxMiBAQCBpbnQgaW9tbXVfZG1hX3ByZXBhcmVfbXNpKHN0cnVjdCBtc2lfZGVzYw0KPiAqZGVz
YywgcGh5c19hZGRyX3QgbXNpX2FkZHIpDQo+ID4gICAJCWNhc2UgSU9NTVVfQ09PS0lFX0lPTU1V
RkQ6DQo+ID4gICAJCQlyZXQgPSBpb21tdWZkX3N3X21zaShncm91cC0+ZG9tYWluLCBkZXNjLA0K
PiBtc2lfYWRkcik7DQo+ID4gICAJCQlicmVhazsNCj4gPiArCQljYXNlIElPTU1VX0NPT0tJRV9O
T05FOg0KPiA+ICsJCWNhc2UgSU9NTVVfQ09PS0lFX0ZBVUxUX0hBTkRMRVI6DQo+ID4gKwkJCWlm
IChncm91cC0+ZG9tYWluLT50eXBlICE9DQo+IElPTU1VX0RPTUFJTl9VTk1BTkFHRUQgfHwNCj4g
PiArCQkJICAgICFpb21tdV9pc19od19tc2lfYWRkcihkZXYsIG1zaV9hZGRyKSkNCj4gPiArCQkJ
CXJldCA9IC1FT1BOT1RTVVBQOw0KPiA+ICsJCQlicmVhazsNCj4gPiAgIAkJZGVmYXVsdDoNCj4g
PiAgIAkJCXJldCA9IC1FT1BOT1RTVVBQOw0KPiANCj4gSnVzdCByZW1vdmUgdGhpcyBsaW5lLiAN
Cg0KVGhhbmtzLiBJIHRyaWVkIGRyb3BwaW5nIGp1c3QgdGhlIC1FT1BOT1RTVVBQIGFzc2lnbm1l
bnQgaW4gdGhlDQpkZWZhdWx0IGNhc2UuIFRoYXQgZml4ZXMgVkZJT19ERVZJQ0VfU0VUX0lSUVMg
d2l0aCB2aXJ0aW8taW9tbXUuDQoNCkJlZm9yZSBzZW5kaW5nIHYyLCBJIGhhdmUgb25lIHF1ZXN0
aW9uIGFib3V0IFZGSU8gY2Rldi4gVXNlcnNwYWNlDQpjYW4gY2FsbCBWRklPX0RFVklDRV9TRVRf
SVJRUyBhZnRlciBWRklPX0RFVklDRV9CSU5EX0lPTU1VRkQgYnV0DQpiZWZvcmUgVkZJT19ERVZJ
Q0VfQVRUQUNIX0lPTU1VRkRfUFQuDQoNClRoZSBncm91cCBpcyBzdGlsbCBvbiB0aGUgYmxvY2tp
bmcgZG9tYWluIGF0IHRoYXQgcG9pbnQuIFdpdGggdGhpcw0KY2hhbmdlLCBNU0ktWCBhbGxvY2F0
aW9uIGNhbiBzdWNjZWVkIHdpdGhvdXQgY2FsbGluZyBpb21tdWZkX3N3X21zaSgpLg0KSWYgdGhl
IGRldmljZSBuZWVkcyBhIHNvZnR3YXJlIE1TSSBtYXBwaW5nLCBJIGRvbid0IHNlZSBob3cgdGhl
IGZpcnN0DQphdHRhY2ggd291bGQgaW5zdGFsbCBpdCwgc2luY2Ugbm90aGluZyB3YXMgcmVjb3Jk
ZWQgaW4gcmVxdWlyZWRfc3dfbXNpLg0KDQpXb3VsZCB5b3Ugc3RpbGwgZ28gd2l0aCB0aGUgb25l
LWxpbmUgZml4IGZvciB2MiBhbmQgbGVhdmUgdGhpcyBvcmRlcmluZw0KaXNzdWUgdG8gVkZJTywg
b3Igc2hvdWxkIGlvbW11X2RtYV9wcmVwYXJlX21zaSgpIGtlZXAgcmV0dXJuaW5nDQotRU9QTk9U
U1VQUCB3aGVuIGdyb3VwLT5kb21haW4gPT0gZ3JvdXAtPmJsb2NraW5nX2RvbWFpbj8NCg0KDQpf
X1/CoA0KQmVzdCBSZWdhcmRzLA0KSmlhIEhlIChKdXN0aW4pDQoNCj4gSSdtIG5vdCBzdXJlIHdo
eSBpdCB3YXMgZXZlciBhZGRlZCAtIGlmIHRoZXJlJ3MNCj4gbm8gTVNJIGNvb2tpZSwgdGhhdCBq
dXN0IG1lYW5zIHRoZXJlJ3MgY2xlYXJseSBub3RoaW5nIGZvciB1cyB0byBkbw0KPiBoZXJlLiBU
aGF0IHNob3VsZG4ndCBiZSBhbiBlcnJvci4gU3VyZSBpdCBtaWdodCBzb21ldGltZXMgYmUgdGhl
IGNhc2UNCj4gdGhhdCBzb21lb25lIGZvcmdvdCB0byBzZXQgdXAgYSBjb29raWUgdGhhdCB0aGV5
IGRvIG5lZWQsIGFuZCBub3cgdGhlaXINCj4gTVNJIHdpbGwgZ28gd3JvbmcgKHdoaWNoIHRoZXkg
c2hvdWxkIHByb2JhYmx5IG5vdGljZSBmYWlybHkgcXVpY2tseS4uLiksDQo+IGJ1dCBpdCBjb3Vs
ZCBlcXVhbGx5IGJlIHRoYXQgZm9yIHdoYXRldmVyIHJlYXNvbiB0aGV5IGRvbid0IG5lZWQgb25l
Lg0KPiANCj4gT24gQXJtIGF0IGxlYXN0IHdlJ3JlIGxpYWJsZSB0byBzdGFydCBzZWVpbmcgbW9y
ZSB0aGluZ3Mgd2l0aCBHSUMgc3RyZWFtDQo+IGludGVyZmFjZXMgd2hlcmUgdGhleSBjYW4ganVz
dCBzZW5kIGFuIEV2ZW50SUQgcGF5bG9hZCBkaXJlY3RseSB0byBhbg0KPiBJVFMgd2l0aG91dCBp
dCBldmVyIGJlaW5nIGFuIGFjdHVhbCBtZW1vcnkgdHJhbnNhY3Rpb24sIHNvIHRoZXkgZG9uJ3QN
Cj4gbmVlZCBhbiBTTU1VIG1hcHBpbmcgb3IgYWRkcmVzcyBzd2l6emxpbmcgYnV0IHRoZXkgYWxz
byBkb24ndCBuZWVkIGENCj4gSFdfTVNJIElPVkEgcmVzZXJ2YXRpb24gZWl0aGVyIHNpbmNlIG5v
cm1hbCBtZW1vcnkgYWNjZXNzZXMgZG9uJ3QgZ28NCj4gYW55d2hlcmUgbmVhciB0aGF0IHBhdGgg
KHNpbmNlIGl0J3MgcmlnaHQgYXQgdGhlIHNvdXJjZSB3aGVyZSB0aGUgZGV2aWNlDQo+IGl0c2Vs
ZiBrbm93cyB3aGVuIGl0J3Mgc2lnbmFsbGluZyBhbiBpbnRlcnJ1cHQuKQ0KPiANCj4gVGhhbmtz
LA0KPiBSb2Jpbi4NCj4gDQo+ID4gICAJCQlicmVhazsNCj4gPg0KPiA+IGJhc2UtY29tbWl0OiAw
YzJiYzdlNzdmOGE0NjEyNWQ2ZGEzN2EwNDg2MTJmZTdkZDRiZTI0DQoNCg==
