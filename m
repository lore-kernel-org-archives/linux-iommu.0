Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.9
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591104;
	b=HkXQHD1voa4mexsTY4rVkrOp9T3s6ZfTKnXuTN7LjbTeJ7J0Zn3xsc5dTSmUslc1qKQD
	 3IjJZ9O4YJkhGbe8MbiJc8aD3grGl1/NXFOefrMH3h7X9Xgu5VklRfuCygOLYw9qMAi+d
	 wA/MqNxUUYwAgN9Sgfet9FrMdS4k2tCVP1FRA3fnGBp+fQbAgVGKMmQvxvkiRf8H7jJv4
	 uHJn5o9KXLTNsXB2I2ghtIGz/Ash2DaS6bsfZT+p+UjhyKz6TB/U9NWbtfpBpUiCVCZDj
	 cjH8CA++K9kPF+/U4P++HB2CG93WdU9lz/71JDs0WOla6x3+6L1QFPsgmdc36eGlbbA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591104;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Authentication-Results-Original:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:NoDisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:X-Exchange-RoutingPolicyChecked:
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
	bh=gILIRVU8lmKdTZMCD42KmZw16KFeGuEL+AWT+Nzje/Q=;
	b=Kacrtxg7HnNwHeW1cwAot7QavhgsehNPb+Kd6wuz/cLY18830T4MG87pwPtow2zS0zr9
	 y8swQ95AK4fE1zLFOXeV+eRoBEDOeE/EM8B3xCUlxUGYRGJ+CtjlUd2ohb2BU0isWZEZv
	 ljxD9VOlZ+DOzlQ+6mK7gihWzTKlqr5oWWmnnAmCVuCBI7skfj40p4/OyzHcCOjDrxUEu
	 h4ysHzFBCuTJgMc5UJcjtCCpV9Cvk/mI6/Uww6RyrKnKpE+QUlvEl5dMiDjAw53gxzBlY
	 EWAjSklWqdVBdXlNgUitwhcxqqaWvDifUEexY6GNGtyzeDlRbX4dzo4DpiAC+8jCtsQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pJK6rG8q;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pJK6rG8q;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.70.9
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011009.outbound.protection.outlook.com [52.101.70.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B39B606A32D
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 10:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B39B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pJK6rG8q;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=pJK6rG8q
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=bufBtMqfERxCMu8Xt+ov+BG80JsJtdKeOW2LCAE8O6aNNdyv/b6TgrSgB4rV3H65n/TE5Z3U0puPiQiHqpAcSR9SanZXXtUgWlz4BDVxQRYEY8epd8KZkQcaG//zl4cz6vmEQmOhxuHYcjEhSA1jssgjiahJJaw0ZbBbyaVIkQ4EZ3K5i7ZZ/dYWN7r/r77ptLZaCMjDUKMsYM5MZYIy79LXMFAYzpBnMkL3QmgaXfVXU3f5pg1LtwWeswXZrkzztj1YoQcQDkqgq71GL7JJc+Eo9nuA+2G7bKBClaL+sniUhKbxqiV5KVkfnDoh2nzB21nFjkE7YpI2ELkiqZ2QEw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gILIRVU8lmKdTZMCD42KmZw16KFeGuEL+AWT+Nzje/Q=;
 b=lLfH/6IhKjwZRMTQ5PWQc7h0nZC/wrkajZv308YkqwarldPujH879x4Onkn/v83AgJ9z0tqkBugLdIZoHGdqWGMhGs2xC+QGNSVbUSTf7EzKsDSSPRlqx/ALuZtEYxjJ6hwZKhV35MpIZxtHnvoBFHiEwJ06VKS1Y9+Wz2GTTdT0OxqrKapMk/HJ8VNHaqLqI6x/BtBd/JUGAaJs6rJ89jtI+QsGkDu2S5qTgIgiP8S+T53ZHARR5ANe2s1Eir4f+wheqS5DePIHEF6B+RLFn95UySeO+YHRQHvV7ox5BnIGuYYP619Z8St6X66Ul0YmoMlAu43oDEb8aLKYw8bSlg==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=linux.microsoft.com smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gILIRVU8lmKdTZMCD42KmZw16KFeGuEL+AWT+Nzje/Q=;
 b=pJK6rG8qTMBD3hr75cWsQ+KqjeE0ZlcK+qsH94McNNDQtcrnqlkDdlMWp7OK+C3vwZH4B151zGTICfL25dpN3f/dd4/nql51aE5k4VSL4aIf3hTsOzArO14ihxaqOpP0808uqOX560WBBesplE35bA7jT4Kk0DbJGIfi42MY23Q=
Received: from AS9PR05CA0030.eurprd05.prod.outlook.com (2603:10a6:20b:488::24)
 by DB9PR08MB9562.eurprd08.prod.outlook.com (2603:10a6:10:453::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 10:51:34 +0000
Received: from AM1PEPF000C1AD9.eurprd02.prod.outlook.com
 (2603:10a6:20b:488:cafe::94) by AS9PR05CA0030.outlook.office365.com
 (2603:10a6:20b:488::24) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Fri,
 18 Dec 2026 10:51:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AM1PEPF000C1AD9.mail.protection.outlook.com (10.167.242.104) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 10:51:33 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iUqeH0pKJbGy8zaR5TFg4hNUT71jXjzhrdTbJPZE1FmHCXjyKsPCjw5YqvNAO13NsmDSCJlJNqCsGkJuFk6UI7faCSnPTdjlxtEpiWXNEOIdEcct6l5LGT+3ALfGtr/imYf2RZdnHE0XptQf4IFAZgnavgi5bNDmjy64cu2Le1PE+yqsvtK3iOYuRvJ0jDZj6Ks4bvJbHbccdvxJoX0N7PTyQWwUEyNc5UuXppUVLMoXaWlMMXKRRURmOuGyE8uvxxNfoswc5BjtQ5pyzaz/hjAqHjTYaIYpNemrJosLhCkWNhWTsWRyDeXKHt1V22yNrWMGcFdepjLWrydEWw6buA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gILIRVU8lmKdTZMCD42KmZw16KFeGuEL+AWT+Nzje/Q=;
 b=oXdO6FatkKZI7/wMmVQR6jLvrnlqj1owHPsOUYQ4mws6uLydilH2hAT58Spagj6ZW6LJYid8IZHpA1c+Iy5QchEaOu0glUGvQRtjl2tc0xt5XtSz2bbU3JvCXxxn4wgwRl4vNpgpM4GEPgJodRoxvxK2H+Wg8TMoX7xTd/WK7v5uqFunSatHNfFBEKwP+QyzYnzikyaon8uni4gWM8zv85FsZdWmS/yznaWy/kUWnf9UIsZTjsM+wh4rUvBQf2zj0WNhoFH90UE1uvwnvU9fkeJr3LFze/01cD+3YK7PwSeAb7tJ0J3Sx4+6xsoJZqYji//BFwFfkPMM2IdgzXPMMA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=gILIRVU8lmKdTZMCD42KmZw16KFeGuEL+AWT+Nzje/Q=;
 b=pJK6rG8qTMBD3hr75cWsQ+KqjeE0ZlcK+qsH94McNNDQtcrnqlkDdlMWp7OK+C3vwZH4B151zGTICfL25dpN3f/dd4/nql51aE5k4VSL4aIf3hTsOzArO14ihxaqOpP0808uqOX560WBBesplE35bA7jT4Kk0DbJGIfi42MY23Q=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from PAWPR08MB8959.eurprd08.prod.outlook.com (2603:10a6:102:33f::15)
 by PAXPR08MB6701.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 10:50:58 +0000
Received: from PAWPR08MB8959.eurprd08.prod.outlook.com
 ([fe80::71d3:7b21:3594:e33f]) by PAWPR08MB8959.eurprd08.prod.outlook.com
 ([fe80::71d3:7b21:3594:e33f%7]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 10:50:58 +0000
Message-ID: <11c8a7d3-a9a2-4eb4-8ef9-dbfe25353b84@arm.com>
Date: Fri, 18 Dec 2026 10:50:57 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
To: Jacob Pan <jacob.pan@linux.microsoft.com>
Cc: "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Jason Gunthorpe <jgg@nvidia.com>, jroedel@suse.de,
 mrathor@linux.microsoft.com, Zhang Yu <zhangyu1@linux.microsoft.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
 <8b743f47-180f-4d0d-8402-46a3cba2d586@arm.com>
 <20261217212702.00001695@linux.microsoft.com>
Content-Language: en-US
From: John Garry <john.garry@arm.com>
In-Reply-To: <20261217212702.00001695@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: PA1P189CA0024.EURP189.PROD.OUTLOOK.COM
 (2603:10a6:102:4d2::19) To PAWPR08MB8959.eurprd08.prod.outlook.com
 (2603:10a6:102:33f::15)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic:
	PAWPR08MB8959:EE_|PAXPR08MB6701:EE_|AM1PEPF000C1AD9:EE_|DB9PR08MB9562:EE_
client-request-id: 6567f6be-7cdf-42e2-b997-a367b214b57a
request-id: 98871db9-8112-4dcb-79bf-08df5cf4cc61
X-MS-Office365-Filtering-Correlation-Id: 005c909c-8c09-4be1-329a-08df5cf4e188
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|56012099006|4143699003|11063799006|5023799004|6133799003|261009223027099003|22082099003|18002099003|260925022911599003|260925021311599003|260925021911599003|261102123227099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 pobt4LoN/twYVo1IGhPQigh0ssiGO4QWD9Hh+dPKcMJPSAwcFk1p8qLAjalrHk4yYouRkYlvkNkh10ajp5qlVuUK19s6k+8UryekbDT9kKf19m7sCvxmNZ2aSy94/p2e/mOqlRNzqqBjdYNf9FgN+/EUn0Rc6inZpu269G+rctN+Hc8o17kFt+4z7G0j4se5Fr2wIUdtse/oX8bn7pMtC7L1b0PpfZOC8B46wUBr+I+R55E0Q1uyxF2+4h0fJhUlAmGFmDbzgBp1VcTxvRCM0tqRRGSFqir893K11ZU7K8yvyaFgsN/PknY2fbhA3XyykHj9fDfJ0Qk7F1z1BNHf9f+XYRtgY4ldIJNaXWywFIUnd4Rvn7Mkuz8TBUyEuhsvRjAAhLswvIV7d4BOUuM6Mlq0pTjDebGgQZGssFeP/xEbvAdLhzGza0n5LE2fOSvooo8Ss2OUAR2Brosw4H353frbZuXHxLEKfoY4dU56LjLwkrjrJJ8fssgmqwQiSnSof/DtKUyWT10Ts85tGCoxif2p9GDL7aAE60fZeI9vu/aJ1SSyiN18kCRs8HewLpj9YbaSZLrHB06x1s9ENxwwMpOW0+b7d8FkIk0jSOMGJKecZNmeqVfQDmEn+zXcWsMPYMUaiA0MhUSqwQTCb7GWs3uUSlse2AF8WOmm4IYXP1I=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(11063799006)(5023799004)(6133799003)(261009223027099003)(22082099003)(18002099003)(260925022911599003)(260925021311599003)(260925021911599003)(261102123227099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 HvJjvtLl6tYGOQn41fPuYYLK2RCN3ZeqNrcMYf7oh996B8XrPruRZt8dUq+XBPP+252717bbyS9SbfrzO51azqD9AP3R2h/yklCJKWgFvOch5z009jhe0oNRODsoksDGKu45sJXQnkbD41AElj9Fi01tQqB+BZEVCkNbZkT3JHLH+D10wgFw4ipxW3pxKSfsVHiUL1EO9QzB5z3xJw1GmKT9leqcXd/puW/O2jgwrENg+GubZFeJu/pEp4WNWFD+RQemqc/Z0DD8U9FuDVPSBeQj0b7+1l+PP0/8gIL8bdoxn/7CqsV5KBEdzjNQT/BKi3ErNyp8dS5gHg2VQcasfg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6701
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AM1PEPF000C1AD9.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	98871db9-8112-4dcb-79bf-08df5cf4cc61
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|14060799003|1800799024|82310400026|35042699022|376014|18002099003|22082099003|10067099003|260925021311599003|260925021911599003|260925022911599003|261009223027099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021121427099003|6133799003|4143699003|11063799006|5023799004|56012099006;
X-Microsoft-Antispam-Message-Info:
	IwvAa6CgX9VXJV+QseRPFEziaBq2wWuJKhxmmPi5Ul1M7yFIcIl2pog0q1Ljy0eLmgeSztxAOfmGC3zXUqiWSRW8svpDeW8hquiYcU9IJLTsEpQLx7pS2RkpwjNYw6k5HHPB0ovh76cnZR7J7ZbUN2a09BFpqy4JBHa61yK6aPqzc6zqe8q4RKfltApTDIL7C1ryfDYl7tPyR8iFLlt/D5oZahh0cLFoAJsvWeW3PC/udk7TGLWrYitpJ7xxlPs0PAXaTJlbiU13ZNK3N/xbkK/VNfr69zCI9kQ6bdQ+foeeiVi7IQDSOwD1QDIHSFDq72zyNsoua3AGUCu7bjQtku1ax1SoGdHFuUoiCeVGyGPhAGE15S2uY/Qzq7LuAth4dkVk8aGVnJL2AHZa1o5Dn6yGlynWI/7cTbj/a9W5U7+rvE2kbUGepWjft1ZdUAAGwcZuPKaWQ6gynIyMEFDy0sjuh+ZZ4fbxjGBHwWMAFjLVeKIp7PZykWtwPb59PAN5x4v8VhfvZEEo69zrqYabv6Ra4AZuX7KqriuieXCHB2k4X4EBR9dlxPtMhS4MBqJkfw/N6/U6CiBPDt1Tz3HDHJ32gSTnBXZYdcc+Zh8wTyfPKWVEKml/50Fh3AYukWt9lswGLNBPX3MDJbyVjmU9cN1njy8mNryu/jg5vBWf4loEu5fSyyLCJ81jx9s1rG8mZMI4y6n2qkHiQBnWnxStag==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(14060799003)(1800799024)(82310400026)(35042699022)(376014)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925021911599003)(260925022911599003)(261009223027099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021121427099003)(6133799003)(4143699003)(11063799006)(5023799004)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JFnf+cpHs3mVnuhOC4Fr0SMkC2ERJx0CaQVweAmUAW0ruoj9OG95cPgM+tI3AKge6r+kVeuNThF3HDe7Ah0PG8aXp+floIVd6QWXmvXY3ZrbmQq4usx1xyd/oDnYIWpgsMmH4a0BkdztoNi0cUmnd+4+2vkps2gB4sg1OLGZj46Q9a4nlQPjgfkyl8LpceuX8rAzxCaocTXievLtSliZgrFqb9zcWKSAee0ZAHn19pg6z4MQj9UODgWZRmUs/wksSRrQTTSFWFtwfhrh93sNbbYZHCVBgA1eBYQxgtQatwKMHncOMJVpfmK/PiA7DfQOE+DICV0J3yTeQ6D7Tp1oholDeZA+1hq+7HkES/uroDjU1hVZ9U+Qj/+2dnZDU1JbzvZPaxsxu30gb6/3VS4dKtTC4MDpGKkVWohTIL+AFImgbAgPaTjZhM6rD+8JhbxH
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:51:33.4479
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 005c909c-8c09-4be1-329a-08df5cf4e188
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1AD9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB9PR08MB9562

On 12/18/26 05:27, Jacob Pan wrote:
> Hi John,
> 
> On Wed, 16 Dec 2026 08:08:59 +0000
> John Garry <john.garry@arm.com> wrote:
> 
>> On 12/14/26 21:58, Jacob Pan wrote:
>>>    	return -EINVAL;
>>>    }
>>> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
>>> index b486b8bbd1fc..15fb580609ad 100644
>>> --- a/drivers/iommu/iommu.c
>>> +++ b/drivers/iommu/iommu.c
>>> @@ -3277,7 +3277,9 @@ static ssize_t iommu_group_store_type(struct
>>> iommu_group *group, /* We can bring up a flush queue without
>>> tearing down the domain. */ if (req_type == IOMMU_DOMAIN_DMA_FQ &&
>>>    	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
>>> -		ret = iommu_dma_init_fq(group->default_domain);
>>> +		gdev = list_first_entry(&group->devices,
>>> +					struct group_device,
>>> list);
>>
>> There is a later check for no devices in the group when we don't do
>> this special transistion:
>>
>> /* Otherwise, ensure that device exists and no driver is bound. */
>> if (list_empty(&group->devices) || group->owner_cnt) {
>>
>> Please check that.
> I am not following. The check above for the shortcut transition is
> reached only if the list is not empty. Because under the same group
> mutex, default_domain gets cleared when the list is empty.
> 
> Maybe I missed your point?

ok, if it is guaranteed that the group is not empty for this case then 
no problem. I was just pointing out that the later list_empty() implies 
that the group may be empty.

However, please note that I could create an artificial crash on mainline 
with the following change:

-------8<-------
static ssize_t iommu_group_store_type(struct iommu_group group,
const char buf, size_t count)
{
@@ -3272,6 +3273,7 @@ static ssize_t iommu_group_store_type(struct 
iommu_group group,
req_type = 0;
	else
		return -EINVAL;

+	msleep(10000);
+
	mutex_lock(&group->mutex);
	/* We can bring up a flush queue without tearing down the domain. /
------->8-------

# cat /sys/kernel/iommu_groups/6/type
DMA
# ls -l /sys/kernel/iommu_groups/6/devices
total 0
lrwxrwxrwx 1 root root 0 Dec 18 10:45 0000:00:1f.0 -> 
../../../../devices/platform/40000000.pci/pci0000:00/0000:00:1f.0
# echo "DMA-FQ" > /sys/kernel/iommu_groups/6/type &
# echo 1 > /sys/bus/pci/devices/0000:00:1f.0/remove
[ 661.430578] sd 0:0:0:0: [sda] Stopping disk
[ 758.779835] Unable to handle kernel NULL pointer dereference at 
virtual address 0000000000000000

...

[ 758.783514] Call trace:
[ 758.783575] iommu_group_store_type+0x17c/0x238 (P)
[ 758.783699] iommu_group_attr_store+0x24/0x38
[ 758.783850] sysfs_kf_write+0x7c/0x94
[ 758.783984] kernfs_fop_write_iter+0x134/0x1e8
[ 758.784120] vfs_write+0x294/0x43c
[ 758.784240] ksys_write+0x70/0x108
[ 758.784368] __arm64_sys_write+0x18/0x24
[ 758.784497] invoke_syscall+0x54/0x108
[ 758.784657] el0_svc_common.constprop.0+0x40/0xe0
[ 758.784824] do_el0_svc+0x1c/0x28
[ 758.784984] el0_svc+0x38/0x1d0
[ 758.785102] el0t_64_sync_handler+0xa0/0xe4
[ 758.785233] el0t_64_sync+0x198/0x19c
[ 758.785385] Code: 97dc85dd aa1603e0 941b8dd9 f9405260 (b9400001)
[ 758.785472] ---[ end trace 0000000000000000 ]---

Maybe we need something like this:

-------8<-------

commit de54289e4a7e5b8e382b0eeecb0aef41ef780a1c (HEAD)
Author: John Garry <john.garry@arm.com>
Date:   Fri Dec 18 10:35:08 2026 +0000

     iommu: check group->default_domain under lock in 
iommu_group_store_type()

     The group->default_domain is not checked under the group mutex in
     iommu_group_store_type(). Then we deference the group->default_domain
     under the lock.

     If all devices are removed after checking the default_domain initially,
     then it becomes NULL and we get a NULL deref.

     Move the check to under the group lock.

diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index 5b2986210239..af2cd2725c80 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -3260,7 +3260,7 @@ static ssize_t iommu_group_store_type(struct 
iommu_group *group,
         if (!capable(CAP_SYS_ADMIN) || !capable(CAP_SYS_RAWIO))
                 return -EACCES;

-       if (WARN_ON(!group) || !group->default_domain)
+       if (WARN_ON(!group))
                 return -EINVAL;

         if (sysfs_streq(buf, "identity"))
@@ -3276,6 +3276,10 @@ static ssize_t iommu_group_store_type(struct 
iommu_group *group,
         msleep(200000);

         mutex_lock(&group->mutex);
+       if (!group->default_domain) {
+               ret = -EINVAL;
+               goto out_unlock;
+       }
         /* We can bring up a flush queue without tearing down the 
domain. */
         if (req_type == IOMMU_DOMAIN_DMA_FQ &&
             group->default_domain->type == IOMMU_DOMAIN_DMA) {
------->8-------

Thanks,
John
