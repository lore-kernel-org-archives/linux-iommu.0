Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.38
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797841625;
	b=TiQSCN6RTV1pwMmS5v2edCS7nVXNsOQ2246XBGwoeNankKDqKzpTNWh24VxzJtQYXlO/
	 +xx/JTti5Qa93khybx7SSaCgxLTHXgOvGpMqg4haPneVJqeYluxNjU1IbZZ2KTwG5MJk9
	 VL8uWzEw2hZbAVWRFogtwBVJKla/YwhqSYb2501/ZzIBQLVkx1/S/te6E3ljqkSxbnCOB
	 irkqv+68XlAl+L3BThEJzqt2o2SVecwrTVgzCzr4gJVgfcScrxjX1VHSjryrC3uvNJODu
	 Rcum6b70oPod4WZscIm0U3Pi65xT3gL2kMkDX9UZEB/Xk54rpNlG8N7y8l5Ln4EsHqg==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841625;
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
	bh=pV6ial4xjUOlsV/Sj+Srp9rU13WmNoq7djq0R5aIDuo=;
	b=13sFmHgyHBSRUYyf6MXbcJNLuWppKTalg18XvzQwRsDZq83YWHkJ4/PnuYCSsF4w7+ap
	 SuaqVG/HoQcOg10HnNNMUT4dD1GF+vqdiCTfIL56m5avUV5fAhnzZe5fis844SGoCB/lE
	 6E17WtkotkKosPaTN8IqookiajZQvUY9q5F58n+UgGj/iQbAkCrEHMwGL7GDUfN+/sHdv
	 /t2e74wdUiVCN2rDPWQ4Jd31RtPZMrDn6Cr0ro9qFM0f2v9N4QLOrlGByRqaS8+tm8Sl/
	 COl6oKXvCrNlTFmgeNhiEgv0RXof400Y5QAXJiJsFat4KI8X34wAPdmWcznMGKtu/ZQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=goAbhIAr;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=goAbhIAr;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.84.38
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010038.outbound.protection.outlook.com [52.101.84.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 265AF606A31A
	for <iommu@lists.linux.dev>; Mon, 21 Dec 2026 08:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 265AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=goAbhIAr;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=goAbhIAr
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=igKsSW59Vj4mMoeecoyqxTHAdEi3u7GtquSHfJiDjEpuXfoV7wwgBvdCIJpID6lAq85gSyVGjlqZX0UPoWRrpHqcdyft652G1mfnyQuVAsfSh+Hjz2OOlJefSCLknENKhFOegCty1emDK+DxpTeru9z6dGFLWZQSONTvX72vrdUhX+zQmIOqiyBkjINXqJDquH+EdSil+CmRSHSGCPz6s2nicyo0w5CuNUMdQSGYPuoSgIcnklmwQRUrvgSaGykHiW7YBwWF6cLVV6q0CEpDxyIQ9jnrGBChl1ILdZ9xIBNGjl5+SiGo5x1nr6K3C5rTo29Nh/OAwLYOpuqwmAFWmA==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pV6ial4xjUOlsV/Sj+Srp9rU13WmNoq7djq0R5aIDuo=;
 b=pN/e2zLwzKl+32ybdp3f+ynCUUh7USduZaeAFoBNccr+2suuZ4XKEaVaVs2/Qj77VKOUoQARdwKCW92vLDIYxaPIN+FsPr5oIQmGWejVxzSF3jkdgQ1qVcgJKLNLoQIIVOo7CS/rVax/mHoFcVNTbYIl2u1MBU3viONmhaarQZVNbohQq3Lw+HCkRz3BHJakU+UXFz89w1+5Q9bbq81u74BlmATYj/IAb6NtiglevjJj36JYgJjLhk2NUkQasGOT7NEwUzSoBt4K8YEY+2PEhxmUZkkQZfbqCqicBrEL9Krxg4jiSB0L+0LhEdZqPz3HCeZoJNvsfRSG4s5gfEqtwA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=linux.microsoft.com smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pV6ial4xjUOlsV/Sj+Srp9rU13WmNoq7djq0R5aIDuo=;
 b=goAbhIAr1g8h5ViGV0+tqYCV9ft2G7Y+QXM7rv8dvaV1kqkg67Dblc1drQfSXuRJ6wQgG4+bziKxbu81wh3sC9W8a6LNqfztNrrzgi+lumkaf6RPQLfD1rFMWJ3Xy2c33L+CdFgHaAurrXH8ep1rDZFsk8oV+cE3cnZmnDbzjAg=
Received: from AS9PR05CA0135.eurprd05.prod.outlook.com (2603:10a6:20b:497::9)
 by PAXPR08MB7441.eurprd08.prod.outlook.com (2603:10a6:102:2b9::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 08:26:58 +0000
Received: from AMS0EPF0000056C.eurprd02.prod.outlook.com
 (2603:10a6:20b:497:cafe::58) by AS9PR05CA0135.outlook.office365.com
 (2603:10a6:20b:497::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 08:26:58 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 AMS0EPF0000056C.mail.protection.outlook.com (10.167.242.122) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Mon, 21 Dec 2026 08:26:57 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vx51p+LHTaLBy/oIF6Js7AdiYhlRdcV6Yjk0OJfQWX3DaY2mmIThnYns1ulciJ09L1pJ6puXOx4uCBfjaup85u7iAPtUJN72beNBTRKgm/CGTnUhgxjgV8TpkBH9/ZstSfCNJVN+kOM8P6Xti9+9HuOuaq11YQ6JVeD34sxQvRsxdpDkV4UdlZAiVGCqCwNfZtA2KCAxSzH2w+4lDkfKCFEuHx/rk2v6HI1J4VPkZ2CS179Ds+uVcGiVq0IZff3JlmsAqP2ZM4LT8iWVFZ9hzwHfCW2VN9x7gcgTYS8NJo97p0llYqydq4yMpXjW8UMPVKdGBdtVihxL3tC0WlaiyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pV6ial4xjUOlsV/Sj+Srp9rU13WmNoq7djq0R5aIDuo=;
 b=ga+NJpsI5dTljv+9NQ4ZBkjQC2olNNE/nob9cCrfMn3dRcX2aPWvnHhtlWRPrE5Mu6J5zizThDC5tclQq03z8ngTzcGV1uSI9V8bxurXT/Qw0WcfzckYCxxw63JSwUHvuZnBYt8rL2kXaHzVGdfPmzx+M9BC8zwAwRMMrHkl11ciBVBnfhfCuCAnwmO5pC0G0TQS+Eaz9vQsESreGGbkWUj1bHmtpmsLws5xZgE9gtqJlLu1Hc2mm/G5LlTD8IhJfECIKYoU0DIdqaGo73/f6XSxa/HdzCPgmyE0ZZh6WKOLCYx8j86Oy0e/1FTJxN/uMZShMdRDfQKytuFroBWj5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pV6ial4xjUOlsV/Sj+Srp9rU13WmNoq7djq0R5aIDuo=;
 b=goAbhIAr1g8h5ViGV0+tqYCV9ft2G7Y+QXM7rv8dvaV1kqkg67Dblc1drQfSXuRJ6wQgG4+bziKxbu81wh3sC9W8a6LNqfztNrrzgi+lumkaf6RPQLfD1rFMWJ3Xy2c33L+CdFgHaAurrXH8ep1rDZFsk8oV+cE3cnZmnDbzjAg=
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
Received: from PAWPR08MB8959.eurprd08.prod.outlook.com (2603:10a6:102:33f::15)
 by AS1PR08MB7404.eurprd08.prod.outlook.com with HTTP via P2P; Mon, 21 Dec
 2026 08:26:24 +0000
Received: from PAWPR08MB8959.eurprd08.prod.outlook.com
 ([fe80::71d3:7b21:3594:e33f]) by PAWPR08MB8959.eurprd08.prod.outlook.com
 ([fe80::71d3:7b21:3594:e33f%7]) with mapi id 15.21.0709.015; Mon, 21 Dec 2026
 08:26:22 +0000
Message-ID: <2eb6a02c-b2a7-417f-93fd-992975952929@arm.com>
Date: Mon, 21 Dec 2026 08:26:21 +0000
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
 <11c8a7d3-a9a2-4eb4-8ef9-dbfe25353b84@arm.com>
 <20261218101445.00007ec6@linux.microsoft.com>
Content-Language: en-US
From: John Garry <john.garry@arm.com>
In-Reply-To: <20261218101445.00007ec6@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: LN2PEPF00020248.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:608:1::52b) To PAWPR08MB8959.eurprd08.prod.outlook.com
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
	PAWPR08MB8959:EE_|AS1PR08MB7404:EE_|AMS0EPF0000056C:EE_|PAXPR08MB7441:EE_
client-request-id: 1ffc0cfa-922b-4f0d-8b47-aef04837c20a
request-id: 89cacd58-63f4-494a-40de-08df5f3c1817
X-MS-Office365-Filtering-Correlation-Id: 6a3f8c42-f32f-42e9-adc7-08df5f3c2dc8
x-checkrecipientrouted: true
NoDisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|10067099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|11063799006|56012099006|4143699003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info-Original:
 B4GW0vp4112oE1wrZRxPlj6qS53kRa+bAdZ+rySLubOtxY51ZDJ+EPq+Xb6z78dDU6zFE4p6jY5Q8V20fXJaK8n7Zj5bbf2Tfs6dem4CFy38mgk2tEBrgGzMj5rLBJmpjVDgyGEKhW6ww0Aosnyze5DORtr/lmgVz6joMFLYuxA0h4ygMsK2yWgnlMp/v7qz75RyVdTJiPW5bRhseyKjAfEMOS9RurZTMIxEXefdHnsgb785xc8IJ6pjGsCH/Q8h8KU4+IniuY/tpPnRZ+xZsICsDCAG4TnzzxZRmYZ011eXeBQXe6rXKbiv2U4kp1V8kY6qH7FuQC4vnys7Mu+47R281jzL6tBvUn37tmt5UOqqraseoxxTlNBda/1X1x6Qp3rg2lmqVU8ZL62xFOI9wZLlkhGfU8jxTZbwNC9XjOvDDiF83eBZpxes841qp1jZkrWpA5JPcmGz7so6IuhrQLX2rov99B8hoop015brb1NM8KghIie6FCkR/v8877oTxS6MxwtxYJyrprJ3L3c1S2/XdbRuOMyEOSW/x22OyPG1RyMNIGWK2VLq9gbdtLFxFMKBHbhY9gItd4Dxv0eBjfTi6t9uUE+nzAlo4nnGnYo/2pZXCSEwD8I87EBF/1Ja6sl56Hzv91IYOi1lyxeAGHiLG4PFQiDEaz7jRKSH+Yw=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(11063799006)(56012099006)(4143699003)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-Exchange-RoutingPolicyChecked:
 U0LjklZ866eDl8U1rE9x4npt2K+ksrSZJr8NtZ/XIzM5/CygENjgHLlYloqoFINOltLSmfm3PdrbNS9AYQclFRh2M6V82EWCyEUa6KQMGC8EDUPJgCBOsPcD9NEILY+rGdhOk7aY3fw8FykQ22gMHZcpqLBU+QBEFWDUVg4qIfzFDqCRRFjQPoXt07+xT5ZXlDbKBxlyc8dWjTvfa+4dsndb1he23YGMnBhmJ5zTKb/0HUG0cut01uJWVz9by9F4wvDcw9Uyav9nQ37w57NIGF3frjfqw0q7rlqdn31EnA4s84HJEfQ7AxB5baJXexs+eDFWZXUO5xy1aYa2R5Urcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS1PR08MB7404
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 AMS0EPF0000056C.eurprd02.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	89cacd58-63f4-494a-40de-08df5f3c1817
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|14060799003|376014|82310400026|35042699022|22082099003|18002099003|10067099003|261028144727099003|261026121527099003|261022105027099003|261026140227099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	DANlHM3m93o24F/ksas63dmpWyCijKVpBW3Cy+3qIWkIBRWKsqFPqlztB2pLf/vMQ6mz8y7ix4vl19IqHVq8O/+5eUA+C5FODlNCjfqOZxq9MNzV9689w4/Nkwty2GnR6eToRKvAIzFO74UuP4B9p0b7/UUpxd5Ow0VZe6DVP4Sc0bXN8rt2JGyducQbogaMPHE4+FWT4zc9ki8CdJcSrGCSFnmwLC0kVScjhSyS3M09I12E88QI48AMe7565UXYZwsN34jWzZN3bx0Ye5dmVJslDEqV+5tHqE23Zj1g1vYoKXcdSt3POILKyBinx4r4N3tfxfsbWs7VtjZ8jUmPA8RsBcjXrSlJQgamPza5YmZR+ggmjVd5rI8d7zh6jEoFav31HScslevXguQ9/lS+LDMzO7sJ708LRVjBNU95ryZJ0J1ApxrWC7Sm2DcUFBlx4MgQkxGNZ25K+Yom4uhQU6mmk2U9X5TScLq9fa3pSqzuGza7ZDDpQ/tbKljWjImijaxqvRolINXg1ZoEi1cI9cwowbAFHrKzgkNPFWvPjkP9zPs0RHhuY0fvENlk/WF/D5jf3sqCneBIx5wdrMWmgDW5U0GhuHaRmf7SCu92sOxtXgNjTwlKsy+mmU29Sab+BxNfhQ2Jy46jcIsdNoJwRaNIftxvRNGlTEMaOthYsjzJFLhUVWUcKlwQzvph1La4
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(14060799003)(376014)(82310400026)(35042699022)(22082099003)(18002099003)(10067099003)(261028144727099003)(261026121527099003)(261022105027099003)(261026140227099003)(56012099006)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	tEP/RkqhvaJaWLn7v3SjaZCmrwkvvvdJ6ac2L4fYnlqZgLnZoUeCTR32FTJboLihU3TaXztBUOp2FjoysPq6wNdISKk3esPK48gDfue5WuqVBJMMkWBXhuY7CwmtgmE9oNLcQWrHAkVeKRxP2H9r9bjIQiaG8bopCPy6vZhyq7KguLxdLHmkg4hSYniaNHYhgMXfdiOefBud5+WfS3QcxVC3FiFaUElwGa1aD3WVNTgNP9BVExeW6ilw5SKTz3dRtT/Lo7tltcW1YgosX6Yg1eLVCBmR+kQlbh8Hg2o6PWHkzRg8grJ8t2UzXVSA/Apd/7mWn61oVCVTBGFkB5EIBFObbhAhtbUFN4eXfHI10x0H/BxWMo41YBKhdZGFuVaEhBU+YgHB/0C1t7UxnADBZhmClEAM4AqOlZ6ABumLi+X9V7UMU/cwyDbahP8q1Nut
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 08:26:57.9777
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a3f8c42-f32f-42e9-adc7-08df5f3c2dc8
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS0EPF0000056C.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR08MB7441

On 12/18/26 18:14, Jacob Pan wrote:
>> -       if (WARN_ON(!group) || !group->default_domain)
>> +       if (WARN_ON(!group))
>>                   return -EINVAL;
>>
>>           if (sysfs_streq(buf, "identity"))
>> @@ -3276,6 +3276,10 @@ static ssize_t iommu_group_store_type(struct
>> iommu_group *group,
>>           msleep(200000);
>>
>>           mutex_lock(&group->mutex);
>> +       if (!group->default_domain) {
>> +               ret = -EINVAL;
>> +               goto out_unlock;
>> +       }
> looks good to me, moving the default_domain check inside the mutex will
> fix the race with deinit.
> 
> This is a separate bug fix patch, right?

Yes, I'll post this fix separately if you don't mind.

Thanks,
John
