Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.49
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797408584;
	b=FE9aRchry4dObPAG2qBo6kYdB/upVwAHIgNAO/zFgOteGUb4xccDTZkHmAFjUiu7U0yu
	 9RzyYWGsTtIgUCI6PzvtsUnSZ/oKTvDDzm8Hd7I6UhCWkkBxf5+dpmkkn8/I85Qgia/NA
	 vZJnhtjzAFsSW65Y2FERmLTcS3fxPrRSbEbllRHgVXmse6+czYDXG9U+lcwSCcbbH6TZK
	 MByJ/m2hi6n+5HDgDTf2MK2NoVfakKbWzFb76KfUIIXKCU/H6zl52XDwjaYz/4qZ8c0RQ
	 qDdoxklYeDs8HaxrDokaqdSXefgbatFj1kqFKkDeoDylgTJPLwLBiQUGus1Zeeotq7A==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408584;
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
	bh=/H3UB4mgS0HMD3LU+yw7inD9z94wC4MxciS6gQizfMk=;
	b=szclUeJyaiXe3659CBM3reZWeZImvlfcyhozj2yYNwB7cXbisyROdZvD4lygvdMW9WBu
	 qH8+9LUlivx0JtXo98kgWyKz4+vNjBGN3aYgkvtfIFSGaj60c9gUDBAhNirIhatQVOWTu
	 LgKJQiv5aEobR1I3k7f96wpJgn7Veeik4dxxN6557Hr6998mIFEPCuuBMK3VT0Qrp0EdL
	 pW6W2AXAC8PpcN3nTYYHg/9fQy7MuMCF0CeLw5J1Mg4rnUntO4idVZqUEU67ZW1K/MVRe
	 evVFQr/QOvBANJeQV1BY+R6YXjgT6F30pWdk+8FEZduRSDq+9+L9LBYoJVL6bNWSPWQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dEpTsn4N;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dEpTsn4N;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.72.49
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013049.outbound.protection.outlook.com [52.101.72.49])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47340606A31F
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 08:09:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47340606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dEpTsn4N;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dEpTsn4N
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=p5DzahBciG4zjyQSm2AwqVMno1MUxa1PCd2++Z8TPAQ6r+5YNprYabyiJLLhpj0yf7y3087WE2tHHljAJimx/YfW1cLArZXYSHsSNhLLOEL/FjQTe8NeTFj+ppvSG+DYtPZ3F8gV5q6TJNfdaTIB4ggc89R/319y2LJ5tDvq5sic2IJoQxvr1CVHAjqRr2tS4je4+ZUZZhLiVW6CpJhjoqoysf6mHTcqLz/nDIz5qMp516SO7CKItdqjCO1ntLxyehtf86X17ZlW8qm5oqmtUDhWSiaGyCfbeUjoWefn/K8glWmT6a4hsan5X/M6+qozkBa/zrogZrmUT5QWyyCvrw==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/H3UB4mgS0HMD3LU+yw7inD9z94wC4MxciS6gQizfMk=;
 b=PXS4/H34wxEQUAGHSn3wrVp7OhdKBRCTT+hEsbz6uhfTFk4hQ1IyshLVKwrzBFAahaq3NAVyjtbNxkhBUKVECGvt+qj4sZ/9ZBC2ENSLiitPF+7ozVI/nvDhEE0JlmOFLZCEf8zkjWGzq38uLgNu1QgiAqwBrpvPkC6XwPkBt4TmkqzzEtZkIE6WdG9BxGPSyfwG0sWoNNUqC0Ap5CtRm+3FSkNIxBp6sjjXOTdzpss+N3fqTJI4jvNNa+QlhxoX4zZT6ul2GrL/YQRHIkDSkRfy9+5T5SJwsqUDaaOZ8SBqtc56aa7U1AtymDbYase/hyYuh0nQPyngBSmL4K92SA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=linux.microsoft.com smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/H3UB4mgS0HMD3LU+yw7inD9z94wC4MxciS6gQizfMk=;
 b=dEpTsn4NiUnWA1FtSmdgYPSa/t4keYMXzvnRysazgNzI4llAhBAcUziDvPn/d2CKFr2HUzL7eFomGOf6NKWVgmpMewXOotKL8o/vB3Lv5ijb9wsVWmoAwlKQwdf6OwXxAcuO+v0J5h2dAPQyxByAiUeNfPaogeMCQIIRWVh50Ag=
Received: from DU2PR04CA0194.eurprd04.prod.outlook.com (2603:10a6:10:28d::19)
 by GV1PR08MB8283.eurprd08.prod.outlook.com (2603:10a6:150:a4::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Wed, 16 Dec
 2026 08:09:38 +0000
Received: from MAD0EPF000008B6.eurprd04.prod.outlook.com
 (2603:10a6:10:28d:cafe::50) by DU2PR04CA0194.outlook.office365.com
 (2603:10a6:10:28d::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 16 Dec 2026 08:09:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MAD0EPF000008B6.mail.protection.outlook.com (10.167.241.138) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Wed, 16 Dec 2026 08:09:38 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qsUVBxMmaT+6BKsA2om+MYRwzSMP+lu3o682ABhFZj+jaquNzllaAi2YcGikMldOuhf2hgA4zJI3L4PjJcwHKH3Aecg3sjHnGsmfFjLY0q3uw6TmGhuSEthLFMTDztOABXwe4ZwnmrvOYz/spW0BNTa5YmzUst1uQh5h9WUbYePosIf4Tlnjlgc4aq6hmpDnTygW3bl3B9mNdQcePXPpt39uI8gvf562UpoO1WrwdcUIVD7fkMTD4czng7VDz10n8la6NwuCYn8ZPTht0tR2o6bnNjzc+T36Z7ub9L6lkhRUa/9CedFk8e+PHzXlKmhodCcDl6mHuUr0rUfn3jqpqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/H3UB4mgS0HMD3LU+yw7inD9z94wC4MxciS6gQizfMk=;
 b=aN7gYP40wq0qgGP06A/s2b9eQc0bkO8DeGfzjyKYYydpC6xtYwXGPdvRmdLqMZe7xhBSIoeQjQhVX6yZ7UUikNZpPqzYnaSEaRCMX8QQrLZK18ffmL08s21j5GqrvEmjAv+y46g1+HF0KEL/jZVIZ26EOroF+gElPK9db1G/aIjrkmJMi5OOHltkUfY4eETla+Qk1TpPpzXlbtQhelTqeIsj6yCGJaelB1Ic1ZQ+ktQLDj7IsgNVPR4Yp4UiPoeBjOGbHppn1c7MyN1atoELoRURnDVDSMYAHGT3ip+4eT+s8vgHQHC4ItW5N32qbFCzfRiMkoEJ3EiVQC++IUzEvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/H3UB4mgS0HMD3LU+yw7inD9z94wC4MxciS6gQizfMk=;
 b=dEpTsn4NiUnWA1FtSmdgYPSa/t4keYMXzvnRysazgNzI4llAhBAcUziDvPn/d2CKFr2HUzL7eFomGOf6NKWVgmpMewXOotKL8o/vB3Lv5ijb9wsVWmoAwlKQwdf6OwXxAcuO+v0J5h2dAPQyxByAiUeNfPaogeMCQIIRWVh50Ag=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from PAWPR08MB8959.eurprd08.prod.outlook.com (2603:10a6:102:33f::15)
 by PAXPR08MB6496.eurprd08.prod.outlook.com with HTTP via P2P; Wed, 16 Dec
 2026 08:09:02 +0000
Received: from PAWPR08MB8959.eurprd08.prod.outlook.com
 ([fe80::71d3:7b21:3594:e33f]) by PAWPR08MB8959.eurprd08.prod.outlook.com
 ([fe80::71d3:7b21:3594:e33f%7]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 08:09:01 +0000
Message-ID: <8b743f47-180f-4d0d-8402-46a3cba2d586@arm.com>
Date: Wed, 16 Dec 2026 08:08:59 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
To: Jacob Pan <jacob.pan@linux.microsoft.com>,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Jason Gunthorpe <jgg@nvidia.com>
Cc: jroedel@suse.de, mrathor@linux.microsoft.com,
 Zhang Yu <zhangyu1@linux.microsoft.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
Content-Language: en-US
From: John Garry <john.garry@arm.com>
In-Reply-To: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LO4P123CA0589.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:295::17) To PAWPR08MB8959.eurprd08.prod.outlook.com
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
	PAWPR08MB8959:EE_|PAXPR08MB6496:EE_|MAD0EPF000008B6:EE_|GV1PR08MB8283:EE_
client-request-id: db7c3a35-3755-4b31-aaf6-7c1d0efb48b3
request-id: 9baa32d4-78e4-4b7d-b47c-08df5b4bd7d4
X-MS-Office365-Filtering-Correlation-Id: bad041b4-9a80-409a-3b4a-08df5b4bee20
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261026121527099003|261022105027099003|261026140227099003|22082099003|18002099003|56012099006|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 1rwakPnXOWPzBmoWWHAIGCZsYdhkp75YQIM64soUStn248fItFFFVPeiQCHK6mDO/T08IZsiHa2dYVUe3U8KzN5SNMGQymfVZ/AxeFdbt31grU5tEpwHvhBG2latTjzPRXML2is4pktFlPrMxO/kNn4XvCq+zH14xuZVIkXCJxG37yOQg5KcJ/vbC7S34cxKnqMtgH1EvMRceCmJwaJmlGYS82alAElid8+Zc+50Ovci0dIkFLW3XpjqRwANGFik4/F/VToapq3mNAIURteaNhfAh/pgtrUkJB6ek0uY7Q+mp4zE+CxZTE8R5Tl1AuhAx7ocPynDDJ4njCbd23j2QX/znzrkYGPifLhHdmlz+waJ/8xYO70CElWz9HlI2Zjbgd6bIRUjeHBh8Zm1fSCg7QnWlGbI8VAhnllePREgWCYTDq3vrDiQxi9bbaOxFTpUV0FKzSuubHHgvc3yxJBrZgHm0mNHAZK45TO1AYz+axqceShA2O5xT7lvIsoLNEtIHz/hO+/SeS4VsEWlBwJxjrxu8/qdU49B3R3PmfBOiIDmi6g5os+ZJ2ziEB6/TZoSLyZqbmdyNSA1ESjmDeIPCrSM71Lc3eq//muJ/GmN6xgmYQx48fUIZWnI4LXjEpnI8vdlrQIiiOa7VhIjx1R+tklxkg8/ya4J/Xuo17HqT5A=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261026121527099003)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 D9KSnGLKDpDJsaMbvOfG9rI6N2M1aArMXoViIPSia0dHvm66dHqLeJDvXitrdtDZQK7pWIh+RVC/3kpGTHGyEIUiU4+U75yxnoHnmg7CQqINcK613WsABdjpviATvm3gIngXLYPsOUZNCcGdvXmNOaTvWWXFK+qdnBtoKnqrRVcwBpx/deBrrwGwDmP4Mx9mYAvG7N5moY9CbjY08mubzMlzy9TUfi2otiHffGctXHSIAgGfJ3FZWTRdHRbsSn6l6u4NUcVxcU4UiTUn55D2J5OsNzUKq9q4VSb3HuJDyjbnPgB+BV913xChY3ZpyQLUqQl9DfdfsGCsW4Gt6rl4wQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB6496
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MAD0EPF000008B6.eurprd04.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	9baa32d4-78e4-4b7d-b47c-08df5b4bd7d4
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|35042699022|376014|1800799024|14060799003|82310400026|18002099003|22082099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	lixZddZsCMdGwFJ2H23I5DMjt1wUr5plBkY+dQGEluaHzChiseKnPBGlBYeSnYQvCNxhhIju/tFb3Rq5bTes2sgUcCzkbNaL5Hpebu8RJB49FvPxhjAeX03k/pPOjnkbEEHYtZxcCK/E0ODwhAjYpV6yOU5ZjDSO9W90LzvzFsEhBQCszlhw2e82JdTplt2/E+E4hO/a1RUqbJdJjWXF8R2Nna6QZVFLIgkJO3f4xZWOV1i10MhUByM3esixOS5nRqL9NBdrTkl7MYTB5N4Xh4VQ0oJ9Skq411PpasFCgGTpENahvl8yqKw3cYnbbUOpgH9WOn+6V2TXB16Z9YKkUySL91nXezEJzGD8Wgsqo2GZzwABj5jk7lfjcyqnej+D8eRLzE1QW/kcY6kPNlIhBReDx8ybYGgIiAQHscNQ67h5aVZ8sRV04c46MqXq3F+U3mxQc4BSOoycRRY+cI9tt92zS5CR4PGtAVvq6JR0q25kRo/vzPfpRzZ5eSVtG6yA8KRMlID3SHUd/VtosVgsGWNzmKophjyhudyEZq7BD7gUAmUDCR//6ME6g5onZpVoljWLMx2L9wqIly6tHhfrvVTRiRUSmX4sfWfp4SPiyRKiNhIENu0DvMMBY3dyDx177wVUtPB4HmGDr42CPghghi2tCirHEOuQEyqE+tSxZMsfYzA1ZZNKf31Gt3zpnXq0ZuK7zkrs3ekar2MVyAD3+w==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(35042699022)(376014)(1800799024)(14060799003)(82310400026)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	25TlKknTs5Flta+H0bFFy0DdnBNNGrvU/MRtGB6ycrRLFEyoFQCZwbBZbTZgze7pVnoltA+LaVeo9+14UpGHgw2Jqn0RntdmtuM6oNKWvvIbS8UOCEW2TOw0iTkfsbTq2Nu3Lr8RXqZW+llDeOT4k6kn1RW1kFL5wlUG+KxfsKmAwOZQbyGWPYD8vY35q8RUjgfccJexkL5J1maT55M21n4dUSAFz1+xI9CDggh2OPOeyU3s+Cm2nyp3//WMJeP1doGDa54KNo9TpQEzj3Fxv+Bu264rgFfdKLhOgkAfl7aH/QLm0ArFQOeSFBV9skzlwIwGn0Oo/VAcXincAQZ7GS1AFCwKyYOEMU662GjXMoV0PeoPMwouF1pomcqnXo2jIEgOz+GAAMTNfbxhDPamMXVBD+fTeKEC3QVsMQY7NwAJGliTE1AlovMl3aa0uXSF
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 08:09:38.4036
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bad041b4-9a80-409a-3b4a-08df5b4bee20
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MAD0EPF000008B6.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV1PR08MB8283

On 12/14/26 21:58, Jacob Pan wrote:
>   	return -EINVAL;
>   }
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index b486b8bbd1fc..15fb580609ad 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -3277,7 +3277,9 @@ static ssize_t iommu_group_store_type(struct iommu_group *group,
>   	/* We can bring up a flush queue without tearing down the domain. */
>   	if (req_type == IOMMU_DOMAIN_DMA_FQ &&
>   	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
> -		ret = iommu_dma_init_fq(group->default_domain);
> +		gdev = list_first_entry(&group->devices,
> +					struct group_device, list);

There is a later check for no devices in the group when we don't do this 
special transistion:

/* Otherwise, ensure that device exists and no driver is bound. */
if (list_empty(&group->devices) || group->owner_cnt) {

Please check that.

> +		ret = iommu_dma_init_fq(group->default_domain, gdev->dev);
>   		if (ret)
>   			goto out_unlock;
>   
> -- 
