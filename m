Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123513;
	b=ws80jVxQDgqoXYOMOxK8zSMyZUcOma5WgR+jfnRgAeBIuYk/GJC6pZyFDzNXiuoilqeU
	 lR3HQEdViu5CrYZAoEczikKcMXIZPgyiwUHYnkra5P+k05sqyyqj03RadX4dQF8VJd6lp
	 rNc43DeBQBoJI5U8+M6X785iTDgm8WdFHrfAXMLcrJbjY08QzBDsEozYIZFSAYa/vs9UI
	 A4Yrk+jTq/GEEjFM2NrmJH2kxVyayXL5b4jf6LNyhfqFlUiRKJSO10N6YFuw9Fbph3wU/
	 13gX3s7urt2eRu0pbPFFATnb+iJ2SGetFH/OCe/d5OnMZ6uSrYEjdQfiot9zaOd2zJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123513;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=O1eMPMljMOQdiSYiPKRY1CGoyeHEtaqo2ZzeHHu0Qnw=;
	b=zwHKrm5TExVsPQ1N+JVtvS7DwSPyXcmedLV7ZzMl7W49pV1oXaFKIQLaEVsn+3IKRCYo
	 OBzBeJyLa4Lr339+PSl29lTM26Qh8992V8UUjyBM704QN9j8LDUbBUPUsN4Fzo7GyxZj5
	 hCQLHaZ/TnUnxqSZ1FFQfV0mWwfYWBJHcZWIvDm4oa8i2yC6seKoaUjfYYkcNrngE2Hnb
	 wqoSPJtBoWC1d0sR9QRmTKrcvNyyu7IMGk9xWPn5zCuasqVqyGSx/lGd2bzjXwjfkmiSj
	 F9DpRvOhFPcp1CHa1/HYrfSjdtYs9PM1uxnmYSV3Zsirgqf425ZKJpJEfDlou/95HLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2ffAOlAQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.52.46
Received: from BL2PR02CU003.outbound.protection.outlook.com (mail-eastusazon11011046.outbound.protection.outlook.com [52.101.52.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF7C606A325;
	Tue,  1 Dec 2026 11:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDF7C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=2ffAOlAQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q17iAIM7OslWiMXLPuEvM6XEiyDHAH5UO7HKSxkTuyBUlR27jq+AejNLCBjmbpx41h9aidQM3bxYQCiHSdUq+hlz+xBKSFLlsF8sErrxT4FMVPCPZdKPC59fgnM1Vxz5JW4//ktxDaD4nQio1VgT6ZamzGYJSrNzhxhRXOQmHTrTP/q47U6Q/zgSQNAFsBJrLBzhAHZ54IYRr7G1d+0URttX+s4Xs56SI7x71CG/+z9W0oXo1CW9W4kPbJoDjEn7RUigm5Nh5xRN3izlh03R198XGzdwbd83AjN0lB1qqE7Vjqj5W2MDwTVTD2y9TWxApTqrgpnwiXEjAVq/6Eg3NQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O1eMPMljMOQdiSYiPKRY1CGoyeHEtaqo2ZzeHHu0Qnw=;
 b=D6/JmVE5xmqrG4hPxleVkTESpu1p5NVmpw7WYZ3pO64mCpZZ1khCBUkx/2L24Bu1r6PEh4dr7OA2vxFdZrAry+mqNZ++1pipIGFuMqBYazbMeOMJE++ynDbkTY+6huKabM291EMyjuVFB+R8vqrKuiRVyNIXwWufkcwoILk0HBaD6vl2BwmY2zHgESu1g4/qPnZWZlSvd3VVlFrllWQ/q+A4nXri95HLEnd9vSfPQzjq/B4NiKybsGWpxQysnluJaSAWw+RQ7EUVHt3i5wxwbwtnaDsD8Sbhz+ZLktVbqqzibB2H0lNv48L4sY7wX/cXmBmnT5b/R9BJSPyTY7svqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O1eMPMljMOQdiSYiPKRY1CGoyeHEtaqo2ZzeHHu0Qnw=;
 b=2ffAOlAQuxeW4OaDDu1wA+G8KsDTxmvJC38HDUmsguxII+YGuwrd0DoFc6iXoM8TnYK6UCdpZSDzYmQsx/tpXL9c3lOTeZ+BgwQeT/iKhM/C5QcjpLdv97pIrDebPupGxK9RJeQahsM4yZCDpfa2cNs3iriw2jkxSj85n1E1Hew=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10) by SA1PR12MB8888.namprd12.prod.outlook.com
 (2603:10b6:806:38a::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 11:11:47 +0000
Received: from SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3]) by SA1PR12MB999228.namprd12.prod.outlook.com
 ([fe80::4dba:119e:8e7c:37b3%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:11:47 +0000
Message-ID: <1ef0e056-779f-4ac4-9346-b38de6419d50@amd.com>
Date: Tue, 1 Dec 2026 22:11:29 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 21/33] driver core: Introduce a generic device trust
 level
To: Leon Romanovsky <leon@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
 Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, "David S. Miller" <davem@davemloft.net>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Johannes Berg <johannes@sipsolutions.net>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, Bjorn Helgaas <bhelgaas@google.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Vasant Hegde <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, David Woodhouse <dwmw2@infradead.org>,
 Lu Baolu <baolu.lu@linux.intel.com>, Johan Hovold <johan@kernel.org>,
 Eric Dumazet <edumazet@kernel.org>, Marcel Holtmann <marcel@holtmann.org>,
 Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
 Nipun Gupta <nipun.gupta@amd.com>, Nikhil Agarwal <nikhil.agarwal@amd.com>,
 Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
 Chris Lu <chris.lu@mediatek.com>, Mans Rullgard <mans@mansr.com>,
 Alan Stern <stern@rowland.harvard.edu>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, Andrew Morton <akpm@linux-foundation.org>,
 Cornelia Huck <cornelia.huck@de.ibm.com>, Andrew Morton <akpm@osdl.org>,
 Jeff Garzik <jeff@garzik.org>, "Rafael J. Wysocki"
 <rafael.j.wysocki@intel.com>, Bart Van Assche <bvanassche@acm.org>,
 Alexander Duyck <alexander.h.duyck@linux.intel.com>,
 Dan Williams <djbw@kernel.org>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
 linux-input@vger.kernel.org, netdev@vger.kernel.org,
 linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-pci@vger.kernel.org, iommu@lists.linux.dev,
 linux-coco@lists.linux.dev, Luiz Augusto von Dentz
 <luiz.von.dentz@intel.com>, Greg Kroah-Hartman <gregkh@suse.de>,
 linux-sound@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
References: <20261124-device-trust-core-v4-0-037eb0d17b1f@nvidia.com>
 <20261124-device-trust-core-v4-21-037eb0d17b1f@nvidia.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261124-device-trust-core-v4-21-037eb0d17b1f@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0098.ausprd01.prod.outlook.com
 (2603:10c6:10:111::13) To SA1PR12MB999228.namprd12.prod.outlook.com
 (2603:10b6:806:4db::10)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SA1PR12MB999228:EE_|SA1PR12MB8888:EE_
X-MS-Office365-Filtering-Correlation-Id: 1f5b03f6-f6a8-403d-ca7b-08df4f9be3b5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|921020|56012099006|10067099003|261026140227099003|261026121527099003|261022075727099003|261028144727099003|261021123027099003|261102123227099003|261021121427099003|261022105027099003|261102130727099003|261009220027099003|261009221727099003|261009223027099003|261009221227099003|261009223327099003|21046099003|18002099003|22082099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	r9JBpTX9MXmHDXKTwDBndSnHG/Ya1rTZx+Tmfa7OzT7z7IHVF17bgA1KWXVoDmy9hXRbs2kVq+e6cWlqP7ifBMva73uCVgvgWdKHGvbP7ItiUlO2uDFPU9++FnlEEogYWtq3J8LlZo9rb0Wn1m3s+RtRm0ARVef+5behyqPQPztpOZ/fAqbMO661UzGduM8VIuE1zaAsvddInd/PMli0eRW5R837aEfDwxQzKUM5Tm8R0395ij90Rbi7EcvQcyoRH3qN7oYfYGzelTmERodIP1h+Jt3Jkhqsj1RpCEcmllwKZt0bL/qo5QHW3123c+4PkFUlgLXC3FNAGQ32+G68EeDWfn/0B9OrTD1XVm1XK5ZFOvoAkXb0ecJdpY2RA2cNAtgVZDI+CV7ZxiZ9WIYAo8BOj3Xa7JnI7GJy1nZiQl+RpUu/0OksghioP3XodUarwAHilQCOBTBwker6qa+i5hxMLwiN8BU36NzMRgYXSf35P/uhV+gnn5ft2G99IR4WKcRg6TdtThnm4FnLV2Xpv+iMa7bz+nX5yOd5vzNKOVS1ShW9RJSpk4/mlbJby0+iIjm6L58Pkg9mMCFiAobnPWC3zblpln4B1qk+nGwjoGYctl8wunRCOBT9ink65DlAM/5LibpWLvJsIuikC+K9PhtHMduCL90YH8ufyz6Aj+zzL+d5omf1samJKn6bCCS8mtCi0IFC81WFh1pK1ChtFw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB999228.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(921020)(56012099006)(10067099003)(261026140227099003)(261026121527099003)(261022075727099003)(261028144727099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261102130727099003)(261009220027099003)(261009221727099003)(261009223027099003)(261009221227099003)(261009223327099003)(21046099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WmNKQW9UdFM4UGNWZXYrNC9GVVZ6MXNkaUpSSzcrU1VySElYMmpnK0Z0anVu?=
 =?utf-8?B?c0RiYzRpSS9LVitYZWdxS01RSG5jUkVhSlZhVEQxUkJWT3hxcFdKQmdDWUVt?=
 =?utf-8?B?VXlFbmt6UDJ2OWx1TUdlendTQ3k3a3dwL2k0eFBlUWhFK3BjdjdJRTgxTUM5?=
 =?utf-8?B?RTczRm9PMkdyTnhranRxNFRHU015YVdwTlUwaEkvSEZyeTgxUEFiUUNNeFlN?=
 =?utf-8?B?dmhEK01RdnZhYVlHZ0ZaV3hMdVhuc0dLT1ZpalZFMXdrekdtVEFlMWtCTG4v?=
 =?utf-8?B?cnVPMllwSGlmY2VuSE5ieHNTMmZidWNTMkx0TmFwY2JnNjg5L203VXN5THlj?=
 =?utf-8?B?ZDM3MHNZMVJmc28za0d0cnNQWXcvTHpndW1tSU94OUJHaDFFcW8vWEpnV0hl?=
 =?utf-8?B?NW9WWksyejluSVBQRFNUVkFHbk0zYzdVZHdUVEdmblplbkxnSHRoUGdWcnYw?=
 =?utf-8?B?aktQOG00d0J6ajRwT0xJczRsYTdvOU5wOGRySWFXaUlvQnJ6NGFsRmFUdWZ4?=
 =?utf-8?B?OFVFeE80MVBsUVUxSXBqKzc1OXlVUWlLdkJLSlhsQ0xzelNPVUpaVi9DV1BT?=
 =?utf-8?B?dnJoS0pWTkFLN0xKekVRWDZTTjlUSE5DQkpmNHg5MGNpT0ZPRnRFMWpVM2Zv?=
 =?utf-8?B?VWkxOVl2VGhWcmlEeGtkN1hVTWtwVEU2UC9NQmVaK1ZRUHpUajJlc1JLK0sv?=
 =?utf-8?B?SWw1TGJ4S3AwZWI1SEgwWHBqanQ5M2tsdEc3OWpZU05yUEQ1SHBCbjIwclVG?=
 =?utf-8?B?L1VmR2oxVzlZR0dlNXpmbWRRam1Fb1k4SzhndjVaVUZVM2hjTGRHTzAxMnVy?=
 =?utf-8?B?eCtNcU1OOHgwNTJUZjNCdzltUEU1SjNHN2E0N21CSjRQbXBhN0EzV1lnVjNU?=
 =?utf-8?B?STFtWTJIWmlmYTE0RmR4UURxcitDekoxcFk0NWlleVUvU3B5UmZPSzd6NWlk?=
 =?utf-8?B?eFVIZk5sYm5KOWRSRmtzNUVKU2ZCdE5EWmt0TjRnMWxRL3dXSjc5RjJTQ3U5?=
 =?utf-8?B?RExuTnhUbkdkU1Y4TlpLaElqNEhtMFRsaWpBQUdSVkY2ZFBNUmJEdHZETXdv?=
 =?utf-8?B?TER1WnpLMW5heUl6TEJROU1scWlpbEJQaEk0anRHRlNKRllhMG5TQmUvdUk5?=
 =?utf-8?B?bHRjL1RvOTRld005TWxnK2pOb09jeTRmZWNIVXNxYnkvaS80cm5SQVZSQjlt?=
 =?utf-8?B?aHJRUEhKNDB3bjlxZmlvSFpEYms3YVdTeEVEU3VhNXhhU0I5T2l4UEowd2Nr?=
 =?utf-8?B?eWFDdXk1cnZkMm03RXdvRWNBekFHSVJaVG9Nc1FoRGx3T0tab09qRXN0R3FB?=
 =?utf-8?B?SnFOUG5HdlJ0STNmaVV5dkNadHBKY3QzaWlGY0ZiTWlMWUZpWjk5NkJQOVBD?=
 =?utf-8?B?WjNNZ1VBcG5jVlZiSHFCSzJpdVRlUmNVT2pLMCtJSGtnUWp4bXVVZVNZNGdQ?=
 =?utf-8?B?SEVpam9jamhVWEhSQTR1Wm5HT1Z2VnFOUWtXSUxYUDZKRExxb0ZkZ1Z6MXE3?=
 =?utf-8?B?NFFZbFg2MFl0enNBaUJXYi9oYWdQUktxVlRGeTR0TjlRcVpEM0oyYVZzOExz?=
 =?utf-8?B?Z1lhRlhDb05TU3plVWR0RGNDSHIzTjVjcEQ3dW5ya1ppSDBzdnhTL1JRbDVi?=
 =?utf-8?B?WkM3RXhvb2NSVERISlhDWTAxVDYyQ0ZkVWt6R0MvVnhYWXlwbEkwdE1WZ0NQ?=
 =?utf-8?B?NXhpL21zdUJUbExDSG5ZbUZUNlhNRUo5KzlwNldsYzVZS3g0NnZtMmhuZFBM?=
 =?utf-8?B?ME9lTnczZ3NUeTkvNmNQbldDaGpSNUxvZ0c3cENHakptdHRxK2xZaW5TanlB?=
 =?utf-8?B?YzFxNjI1eWlIUjYrWmRQOE8zU21mejJmS3V0OTQvbWl5MGEzWnNsR3E0dkRq?=
 =?utf-8?B?QS9BTFkzOHZTdmFSSFZhQnBYM09MeTduWDVlR3NJK3JGcmV6NitmSDIrMU4y?=
 =?utf-8?B?RVVkTWdPNnVtQVBFUjk5ZFB6d1N4WVdEL1d4QThoa3VtRmdNUjNqL1JZZklR?=
 =?utf-8?B?TmorNnJ1TkVDaVZiRUJ3NVRjbmpjaWZJbU5VcU5FSmtrcnNQcmttT3ZUNmVt?=
 =?utf-8?B?YWtNa2djb1E3eGRjTW5YLytoSzFsdGc0cnZqMVVpTDFTOVdWRktsTzdnM0pM?=
 =?utf-8?B?MXVhODYyUFdtK1F1dit3WjFWcWYzSkRXcG5JV3FFUlFSZFg2UzF5MWxYTTFM?=
 =?utf-8?B?Q2IzVk50ODhhV3NHdXE0RUwwTHRBMWdPcXdNeTFpRTFUYjhVbnhEOXBaUlUy?=
 =?utf-8?B?OTZiWmh5ckxqZUJ4Y3JWUUpjZHJaUXh4L0ZTekFoV2RrU0J2b3ZsN09oMmZu?=
 =?utf-8?Q?ahDT/oDtewUWBLKx5N?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1f5b03f6-f6a8-403d-ca7b-08df4f9be3b5
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 11:11:47.0099
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: B9gYJueRk/tvVu5El0XQg/HcWVnICsOq9bT+DDFCoqdBqJncOdIMUEuimSFvs0z9Ysz1YNjcyriDjhdK/jiknw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8888

On 24/11/26 20:43, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> Attestation needs to hold devices before driver probing and DMA setup.
> Authorization on individual buses does not provide a common policy that
> drivers and infrastructure can use.
> 
> Introduce a shared admission policy and operating trust level. Keep the
> accepted level fixed for the device's lifetime because unbind or failed
> setup does not necessarily undo hardware configuration. Retain active trust
> through teardown so cleanup uses the same assumptions as setup. Preserve
> existing behavior when no trust boot options are supplied.
> 
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>


Reviewed-by: Alexey Kardashevskiy <aik@amd.com>

Some minor nits below. Sorry it is taking a while - I am trying to make the recent ~200 patches work with my hw, takes some time.


> ---
>   Documentation/admin-guide/kernel-parameters.txt |  14 ++
>   drivers/base/Makefile                           |   2 +-
>   drivers/base/base.h                             |  31 ++++
>   drivers/base/core.c                             |   5 +-
>   drivers/base/dd.c                               |  47 +++++-
>   drivers/base/trust.c                            | 187 ++++++++++++++++++++++++
>   drivers/usb/core/driver.c                       |   8 +
>   drivers/usb/core/message.c                      |   5 +
>   include/linux/device.h                          |   8 +
>   include/linux/device/bus.h                      |  10 ++
>   include/linux/device/trust.h                    |  49 +++++++
>   11 files changed, 361 insertions(+), 5 deletions(-)
> 
> diff --git a/Documentation/admin-guide/kernel-parameters.txt b/Documentation/admin-guide/kernel-parameters.txt
> index 0b3c140babd94..8a94482f0b19b 100644
> --- a/Documentation/admin-guide/kernel-parameters.txt
> +++ b/Documentation/admin-guide/kernel-parameters.txt
> @@ -1259,6 +1259,20 @@ Kernel parameters
>   	dell_smm_hwmon.fan_max=
>   			[HW] Maximum configurable fan speed.
>   
> +	device_trust	[KNL]
> +			Enable device trust with blocked as the implicit default.
> +
> +	device_trust.default=
> +			[KNL] Set initial trust policy for all devices, including
> +			hotplugged devices.
> +			Format: { default | blocked | adversarial | unrestricted }
> +			No trust options selects legacy unrestricted mode, preserving
> +			bus policy and existing authorization. Otherwise blocked is the
> +			implicit default. An explicit value wins regardless of option
> +			order. default preserves bus policy; other values replace it.
> +			unrestricted disables runtime policy changes.
> +			See Documentation/driver-api/driver-model/device-trust.rst.
> +
>   	dfltcc=		[HW,S390]
>   			Format: { on | off | def_only | inf_only | always }
>   			on:       s390 zlib hardware support for compression on
> diff --git a/drivers/base/Makefile b/drivers/base/Makefile
> index 435710f643a5c..cb3bd5fa2287a 100644
> --- a/drivers/base/Makefile
> +++ b/drivers/base/Makefile
> @@ -3,7 +3,7 @@
>   
>   obj-y			:= component.o core.o bus.o dd.o syscore.o \
>   			   driver.o class.o platform.o \
> -			   cpu.o firmware.o init.o map.o devres.o \
> +			   cpu.o firmware.o init.o map.o devres.o trust.o \
>   			   attribute_container.o transport_class.o \
>   			   topology.o container.o property.o cacheinfo.o \
>   			   swnode.o faux.o
> diff --git a/drivers/base/base.h b/drivers/base/base.h
> index 61f49fc142f45..87e098790d099 100644
> --- a/drivers/base/base.h
> +++ b/drivers/base/base.h
> @@ -10,6 +10,7 @@
>    * shared outside of the drivers/base/ directory.
>    *
>    */
> +#include <linux/device/trust.h>
>   #include <linux/notifier.h>
>   
>   /**
> @@ -88,6 +89,27 @@ struct driver_private {
>   };
>   #define to_driver(obj) container_of(obj, struct driver_private, kobj)
>   
> +/**
> + * enum device_trust_state - Device trust authorization and commitment
> + * @DEVICE_TRUST_SELECTABLE: No authorization or commitment. When runtime
> + *	policy changes are enabled, any policy can be selected. Selecting
> + *	blocked enters %DEVICE_TRUST_WAITING.
> + * @DEVICE_TRUST_WAITING: Blocked policy without commitment. Runtime
> + *	authorization requires adversarial or unrestricted and enters
> + *	%DEVICE_TRUST_AUTHORIZED; selecting default is rejected.
> + * @DEVICE_TRUST_AUTHORIZED: Adversarial or unrestricted selected from
> + *	%DEVICE_TRUST_WAITING. Policy is fixed, but no operating level has
> + *	been committed.
> + * @DEVICE_TRUST_COMMITTED: Policy and operating level accepted before
> + *	driver setup. Both remain fixed through setup failure and unbind.


My AI says that binding a driver is possible in all of them except WAITING so it is quite exceptional but the name is not. Dunno, may be add the note about drivers binding in this comment.


> + */
> +enum device_trust_state {
> +	DEVICE_TRUST_SELECTABLE,
> +	DEVICE_TRUST_WAITING,
> +	DEVICE_TRUST_AUTHORIZED,
> +	DEVICE_TRUST_COMMITTED,
> +};
> +
>   /**
>    * struct device_private - structure to hold the private to the driver core
>    *			   portions of the device structure.
> @@ -106,6 +128,7 @@ struct driver_private {
>    * @device: pointer back to the struct device that this structure is
>    *	    associated with.
>    * @driver_lock: serializes binding and removal, including compatibility attach
> + * @trust_state: policy admission state
>    * @dead: This device is currently either in the process of or has been
>    *	  removed from the system. Any asynchronous events scheduled for this
>    *	  device should exit without taking any action.
> @@ -124,6 +147,7 @@ struct device_private {
>   	struct device *device;
>   	/* Taken after the device mutex, except by compatibility attach. */
>   	struct mutex driver_lock;
> +	enum device_trust_state trust_state;
>   	u8 dead:1;
>   };
>   #define to_device_private_parent(obj)	\
> @@ -169,6 +193,13 @@ void bus_remove_driver(struct device_driver *drv);
>   void device_release_driver_internal(struct device *dev, const struct device_driver *drv,
>   				    struct device *parent);
>   
> +int device_private_init(struct device *dev);
> +
> +/* Unrestricted-only manual attachment uses the caller's subsystem serialization. */
> +void device_trust_init_state(struct device *dev);
> +int device_trust_prepare_unrestricted(struct device *dev,
> +				      const struct device_driver *drv);
> +
>   void driver_detach(const struct device_driver *drv);
>   void driver_deferred_probe_del(struct device *dev);
>   void device_set_deferred_probe_reason(const struct device *dev, struct va_format *vaf);
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index 92d25bf4f8632..c0006b3aa38f7 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -3613,7 +3613,7 @@ static void device_remove_sys_dev_entry(struct device *dev)
>   	}
>   }
>   
> -static int device_private_init(struct device *dev)
> +int device_private_init(struct device *dev)
>   {
>   	dev->p = kzalloc_obj(*dev->p);
>   	if (!dev->p)
> @@ -3694,6 +3694,9 @@ int device_add(struct device *dev)
>   	if (error)
>   		goto name_error;
>   
> +	device_trust_init(dev);
> +	device_trust_init_state(dev);
> +
>   	pr_debug("device: '%s': %s\n", dev_name(dev), __func__);
>   
>   	parent = get_device(dev->parent);
> diff --git a/drivers/base/dd.c b/drivers/base/dd.c
> index 6ac1486b9fbb5..4c4723384dc66 100644
> --- a/drivers/base/dd.c
> +++ b/drivers/base/dd.c
> @@ -541,6 +541,25 @@ static int __device_bind_driver(struct device *dev)
>   	return 0;
>   }
>   
> +static int device_bind_driver_locked(struct device *dev)
> +{
> +	bool admitted = dev->trust_level != DEVICE_TRUST_BLOCKED;
> +	int ret;
> +
> +	if (dev->bus && dev->bus->trust_resolve)
> +		return -EOPNOTSUPP;
> +
> +	ret = device_trust_prepare(dev, dev->driver);
> +	if (ret)
> +		return ret;
> +
> +	ret = __device_bind_driver(dev);
> +	/* An early claimant remains active until its bus finishes cleanup. */
> +	if (ret && !admitted)
> +		device_trust_clear(dev);
> +	return ret;
> +}
> +
>   /**
>    * device_bind_driver - bind a driver to one device.
>    * @dev: device.
> @@ -561,14 +580,14 @@ int device_bind_driver(struct device *dev)
>   	int ret;
>   
>   	mutex_lock(&dev->p->driver_lock);
> -	ret = __device_bind_driver(dev);
> +	ret = device_bind_driver_locked(dev);
>   	mutex_unlock(&dev->p->driver_lock);
>   	return ret;
>   }
>   EXPORT_SYMBOL_GPL(device_bind_driver);
>   
>   /**
> - * device_driver_attach_unrestricted - attach a driver using subsystem serialization
> + * device_driver_attach_unrestricted - attach under a fixed unrestricted policy
>    * @drv: driver to attach
>    * @dev: device to attach it to
>    *
> @@ -583,6 +602,12 @@ EXPORT_SYMBOL_GPL(device_bind_driver);
>    * It calls the bus or driver probe callback and publishes the binding without
>    * performing the normal driver-core DMA, pinctrl or power-domain setup.
>    *
> + * Requires an unrestricted operating level and either no device trust boot options
> + * or device_trust.default=unrestricted. Changes through trust_policy are disabled
> + * in both modes. The caller must exclude bus-specific policy changes.
> + * When driver boot rules exist, an explicit device boot rule must exclude
> + * them for @dev. Buses with a trust resolver must use device_driver_attach().
> + *
>    * Return: 0 on success, -EAGAIN if registration or probing must be retried,
>    * or another negative error before binding.
>    */
> @@ -608,6 +633,10 @@ int device_driver_attach_unrestricted(const struct device_driver *drv,
>   		goto unlock;
>   	}
>   
> +	ret = device_trust_prepare_unrestricted(dev, drv);
> +	if (ret)
> +		goto unlock;
> +
>   	device_set_driver(dev, drv);
>   	if (dev->bus->probe)
>   		ret = dev->bus->probe(dev);
> @@ -632,6 +661,7 @@ int device_driver_attach_unrestricted(const struct device_driver *drv,
>   	devres_release_all(dev);
>   	device_set_driver(dev, NULL);
>   	dev_set_drvdata(dev, NULL);
> +	WRITE_ONCE(dev->trust_level, DEVICE_TRUST_BLOCKED);
>   	if (ret == -EPROBE_DEFER)
>   		ret = -EAGAIN;
>   unlock:
> @@ -763,6 +793,14 @@ static int really_probe(struct device *dev, const struct device_driver *drv)
>   	}
>   
>   re_probe:
> +	ret = device_trust_prepare(dev, drv);
> +	if (ret) {
> +		device_links_no_driver(dev);
> +		/* Report it like a probe error so a scan tries the next driver. */
> +		ret = -ret;
> +		goto done;
> +	}
> +
>   	device_set_driver(dev, drv);
>   
>   	/* If using pinctrl, bind pins now before probing */
> @@ -829,6 +867,7 @@ static int really_probe(struct device *dev, const struct device_driver *drv)
>   		if (dev->bus && dev->bus->dma_cleanup)
>   			dev->bus->dma_cleanup(dev);
>   		device_unbind_cleanup(dev);
> +		device_trust_clear(dev);
>   
>   		goto re_probe;
>   	}
> @@ -855,6 +894,7 @@ static int really_probe(struct device *dev, const struct device_driver *drv)
>   pinctrl_bind_failed:
>   	device_links_no_driver(dev);
>   	device_unbind_cleanup(dev);
> +	device_trust_clear(dev);
>   done:
>   	return ret;
>   }
> @@ -1196,7 +1236,7 @@ static int __device_attach(struct device *dev, bool allow_async)
>   			ret = 1;
>   			goto out_unlock;
>   		}
> -		ret = __device_bind_driver(dev);
> +		ret = device_bind_driver_locked(dev);
>   		if (ret == 0)
>   			ret = 1;
>   		else {
> @@ -1448,6 +1488,7 @@ static void __device_release_driver(struct device *dev, struct device *parent)
>   			dev->bus->dma_cleanup(dev);
>   
>   		device_unbind_cleanup(dev);
> +		device_trust_clear(dev);
>   		device_links_driver_cleanup(dev);
>   
>   		klist_remove(&dev->p->knode_driver);
> diff --git a/drivers/base/trust.c b/drivers/base/trust.c
> new file mode 100644
> index 0000000000000..57f0fcbe1f716
> --- /dev/null
> +++ b/drivers/base/trust.c
> @@ -0,0 +1,187 @@
> +// SPDX-License-Identifier: GPL-2.0
> +
> +#include <linux/device.h>
> +#include <linux/errno.h>
> +#include <linux/export.h>
> +#include <linux/init.h>
> +#include <linux/string.h>
> +
> +#include "base.h"
> +
> +static enum device_trust_policy device_trust_default_policy __ro_after_init =
> +	DEVICE_TRUST_POLICY_UNRESTRICTED;
> +static bool device_trust_configured __ro_after_init;
> +
> +static void __init device_trust_configure(void)
> +{
> +	if (device_trust_configured)
> +		return;
> +
> +	device_trust_default_policy = DEVICE_TRUST_POLICY_BLOCKED;
> +	device_trust_configured = true;
> +}
> +
> +static int __init device_trust_detect_setup(char *str)
> +{
> +	if (!*str || *str == '=' || *str == '.')
> +		device_trust_configure();
> +	return !*str;
> +}
> +__setup("device_trust", device_trust_detect_setup);
> +
> +void device_trust_init_state(struct device *dev)
> +{
> +	if (dev->trust_committed_level != DEVICE_TRUST_BLOCKED)
> +		dev->p->trust_state = DEVICE_TRUST_COMMITTED;
> +	else
> +		dev->p->trust_state = dev->trust_policy == DEVICE_TRUST_POLICY_BLOCKED ?
> +			DEVICE_TRUST_WAITING : DEVICE_TRUST_SELECTABLE;
> +}
> +
> +static int __device_trust_prepare(struct device *dev,
> +				  const struct device_driver *drv, bool unrestricted_only)
> +{
> +	enum device_trust_policy policy;
> +	enum device_trust_level level;
> +	int ret;
> +
> +	policy = dev->trust_policy;
> +
> +	if (policy == DEVICE_TRUST_POLICY_BLOCKED)
> +		return -EPERM;
> +	if (dev->bus && dev->bus->trust_resolve) {
> +		ret = dev->bus->trust_resolve(dev, drv, policy, &level);
> +		if (ret)
> +			return ret;
> +	} else {
> +		level = policy == DEVICE_TRUST_POLICY_ADVERSARIAL ?
> +			DEVICE_TRUST_ADVERSARIAL : DEVICE_TRUST_UNRESTRICTED;
> +	}
> +	if (level == DEVICE_TRUST_BLOCKED)
> +		return -EPERM;
> +	if (unrestricted_only && level != DEVICE_TRUST_UNRESTRICTED)
> +		return -EPERM;
> +	if (dev->p->trust_state == DEVICE_TRUST_COMMITTED &&
> +	    dev->trust_committed_level != level)
> +		return -EINVAL;
> +
> +	WRITE_ONCE(dev->trust_committed_level, level);
> +	dev->p->trust_state = DEVICE_TRUST_COMMITTED;
> +	WRITE_ONCE(dev->trust_level, level);
> +	return 0;
> +}
> +
> +/**
> + * device_trust_prepare - Admit a driver before operating a device
> + * @dev: initialized device with its bus, name and initial policy set
> + * @drv: driver claiming or probing the device
> + *
> + * The caller must hold the device lock. Buses may admit a claim before
> + * device_add(); registration preserves the resulting policy and commitment.
> + * Clear the active level after the driver has stopped operating the device.
> + *
> + * Return: 0 on admission, or a negative error before driver setup.
> + */
> +int device_trust_prepare(struct device *dev, const struct device_driver *drv)
> +{
> +	int ret;
> +
> +	device_lock_assert(dev);
> +	if (!dev->p) {
> +		ret = device_private_init(dev);
> +		if (ret)
> +			return ret;
> +		device_trust_init(dev);
> +		device_trust_init_state(dev);
> +	}
> +	return __device_trust_prepare(dev, drv, false);
> +}
> +EXPORT_SYMBOL_GPL(device_trust_prepare);
> +
> +int device_trust_prepare_unrestricted(struct device *dev,
> +				      const struct device_driver *drv)
> +{
> +	if (device_trust_default_policy != DEVICE_TRUST_POLICY_UNRESTRICTED)
> +		return -EPERM;
> +
> +	return __device_trust_prepare(dev, drv, true);
> +}
> +
> +/**
> + * device_trust_clear - End a device's active operating level
> + * @dev: device whose driver setup and cleanup have finished
> + *
> + * The caller must hold the device lock. Lifetime commitment is retained.
> + */
> +void device_trust_clear(struct device *dev)
> +{
> +	device_lock_assert(dev);
> +	WRITE_ONCE(dev->trust_level, DEVICE_TRUST_BLOCKED);
> +}
> +EXPORT_SYMBOL_GPL(device_trust_clear);
> +
> +/**
> + * device_get_trust_level - Return a device's active trust level
> + * @dev: device to inspect
> + *
> + * The value is stable from the start of DMA configuration through the end of
> + * DMA cleanup. An unbound device has %DEVICE_TRUST_BLOCKED as its active
> + * trust level.
> + *
> + * Return: The active trust level for the current bind transaction.
> + */
> +enum device_trust_level device_get_trust_level(const struct device *dev)
> +{
> +	return READ_ONCE(dev->trust_level);
> +}
> +EXPORT_SYMBOL_GPL(device_get_trust_level);
> +
> +/**
> + * device_is_adversarial - Test whether a device is operated as an adversary
> + * @dev: device to inspect
> + *
> + * Return: True when the active trust level is %DEVICE_TRUST_ADVERSARIAL.
> + */
> +bool device_is_adversarial(const struct device *dev)
> +{
> +	return device_get_trust_level(dev) == DEVICE_TRUST_ADVERSARIAL;
> +}
> +EXPORT_SYMBOL_GPL(device_is_adversarial);

Can be static inline.

> +
> +static const char * const device_trust_policy_names[] = {
> +	[DEVICE_TRUST_POLICY_DEFAULT] = "default",

This "default" is a bus-specific default? I'd probably call it "bus":

device_trust.default=bus


Seeing device_trust.default=default makes my brain explode :) Thanks,


> +	[DEVICE_TRUST_POLICY_BLOCKED] = "blocked",
> +	[DEVICE_TRUST_POLICY_ADVERSARIAL] = "adversarial",
> +	[DEVICE_TRUST_POLICY_UNRESTRICTED] = "unrestricted",
> +};
> +
> +static int __init device_trust_default_setup(char *str)
> +{
> +	int policy = match_string(device_trust_policy_names,
> +				  ARRAY_SIZE(device_trust_policy_names), str);
> +
> +	device_trust_configure();
> +	if (policy < 0) {
> +		pr_warn("device_trust: ignoring invalid default policy '%s'\n", str);
> +		return 1;
> +	}
> +
> +	device_trust_default_policy = policy;
> +	return 1;
> +}
> +__setup("device_trust.default=", device_trust_default_setup);
> +
> +/**
> + * device_trust_init - Apply global boot policy before registration
> + * @dev: unregistered device with its initial policy set
> + */
> +void device_trust_init(struct device *dev)
> +{
> +	if (dev->trust_committed_level != DEVICE_TRUST_BLOCKED)
> +		return;
> +
> +	if (device_trust_configured &&
> +	    device_trust_default_policy != DEVICE_TRUST_POLICY_DEFAULT)
> +		dev->trust_policy = device_trust_default_policy;
> +}
> +EXPORT_SYMBOL_GPL(device_trust_init);
> diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
> index 9dd022c1ca151..1d488111a70fb 100644
> --- a/drivers/usb/core/driver.c
> +++ b/drivers/usb/core/driver.c
> @@ -582,6 +582,12 @@ int usb_driver_claim_interface(struct usb_driver *driver,
>   		iface->claim_owner = driver->driver.owner;
>   	}
>   
> +	retval = device_trust_prepare(dev, &driver->driver);
> +	if (retval) {
> +		usb_put_claim_owner(iface);
> +		goto unlock;
> +	}
> +
>   	dev->driver = &driver->driver;
>   	usb_set_intfdata(iface, data);
>   	iface->needs_binding = 0;
> @@ -619,6 +625,7 @@ int usb_driver_claim_interface(struct usb_driver *driver,
>   		if (driver->supports_autosuspend)
>   			pm_runtime_disable(dev);
>   		pm_runtime_set_suspended(dev);
> +		device_trust_clear(dev);
>   	}
>   
>   unlock:
> @@ -634,6 +641,7 @@ static void usb_unbind_claim(struct usb_interface *iface)
>   	usb_unbind_interface(dev);
>   	dev_set_drvdata(dev, NULL);
>   	dev->driver = NULL;
> +	device_trust_clear(dev);
>   	usb_put_claim_owner(iface);
>   }
>   
> diff --git a/drivers/usb/core/message.c b/drivers/usb/core/message.c
> index e7a23e406f8a2..ca6976e266f02 100644
> --- a/drivers/usb/core/message.c
> +++ b/drivers/usb/core/message.c
> @@ -2237,6 +2237,8 @@ int usb_set_configuration(struct usb_device *dev, int configuration)
>   		pm_runtime_no_callbacks(&intf->dev);
>   		dev_set_name(&intf->dev, "%d-%s:%d.%d", dev->bus->busnum,
>   				dev->devpath, configuration, ifnum);
> +		/* A sibling may claim the interface before it is registered */
> +		device_trust_init(&intf->dev);
>   		/*
>   		 * Make sure the interface does not outlive its parent (e.g.
>   		 * as needed for usb_queue_reset_device() and
> @@ -2319,6 +2321,9 @@ int usb_set_configuration(struct usb_device *dev, int configuration)
>   			get_device(&intf->dev);
>   			if (unconfigure)
>   				usb_set_configuration(dev, -1);
> +			device_lock(&intf->dev);
> +			device_trust_clear(&intf->dev);
> +			device_unlock(&intf->dev);
>   			module_put(claim_owner);
>   			put_device(&intf->dev);
>   			if (unconfigure) {
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 5433b2609ab30..702eb66b81bf3 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -30,6 +30,7 @@
>   #include <linux/device/class.h>
>   #include <linux/device/devres.h>
>   #include <linux/device/driver.h>
> +#include <linux/device/trust.h>
>   #include <linux/cleanup.h>
>   #include <asm/device.h>
>   
> @@ -695,6 +696,10 @@ enum struct_device_flags {
>    * @removable:  Whether the device can be removed from the system. This
>    *              should be set by the subsystem / bus driver that discovered
>    *              the device.
> + * @trust_policy: Requested operating policy, resolved before driver probe.
> + * @trust_level: Active trust level through driver setup and cleanup, see
> + *		device_get_trust_level().
> + * @trust_committed_level: Operating level retained across bind transactions.
>    * @flags:	DEV_FLAG_XXX flags. Use atomic bitfield operations to modify.
>    *
>    * At the lowest level, every device in a Linux system is represented by an
> @@ -798,6 +803,9 @@ struct device {
>   	struct device_physical_location *physical_location;
>   
>   	enum device_removable	removable;
> +	enum device_trust_policy trust_policy;
> +	enum device_trust_level trust_level;
> +	enum device_trust_level trust_committed_level;
>   
>   	DECLARE_BITMAP(flags, DEV_FLAG_COUNT);
>   };
> diff --git a/include/linux/device/bus.h b/include/linux/device/bus.h
> index 9ef7538a9a7f2..ba2b5743a47cd 100644
> --- a/include/linux/device/bus.h
> +++ b/include/linux/device/bus.h
> @@ -17,6 +17,7 @@
>   #include <linux/kobject.h>
>   #include <linux/klist.h>
>   #include <linux/pm.h>
> +#include <linux/device/trust.h>
>   
>   struct device_driver;
>   struct fwnode_handle;
> @@ -59,6 +60,11 @@ struct fwnode_handle;
>    * @resume:	Called to bring a device on this bus out of sleep mode.
>    * @num_vf:	Called to find out how many virtual functions a device on this
>    *		bus supports.
> + * @trust_resolve: Resolve a requested trust policy to an active trust level
> + *		immediately before driver probe. The device lock is held and
> + *		@drv is the candidate driver, which dev->driver does not name
> + *		yet. Return 0 on success or a negative errno. This callback
> + *		must not enable the device.
>    * @dma_configure:	Called to setup DMA configuration on a device on
>    *			this bus.
>    * @dma_cleanup:	Called to cleanup DMA configuration on a device on
> @@ -102,6 +108,10 @@ struct bus_type {
>   
>   	int (*num_vf)(struct device *dev);
>   
> +	int (*trust_resolve)(struct device *dev,
> +			     const struct device_driver *drv,
> +			     enum device_trust_policy policy,
> +			     enum device_trust_level *level);
>   	int (*dma_configure)(struct device *dev);
>   	void (*dma_cleanup)(struct device *dev);
>   
> diff --git a/include/linux/device/trust.h b/include/linux/device/trust.h
> new file mode 100644
> index 0000000000000..ff80b7a079eb8
> --- /dev/null
> +++ b/include/linux/device/trust.h
> @@ -0,0 +1,49 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +#ifndef _DEVICE_TRUST_H_
> +#define _DEVICE_TRUST_H_
> +
> +#include <linux/types.h>
> +
> +struct device;
> +struct device_driver;
> +
> +/**
> + * enum device_trust_level - active trust level for a device
> + * @DEVICE_TRUST_BLOCKED: The device cannot be operated by a driver
> + * @DEVICE_TRUST_ADVERSARIAL: Classify the operating device as potentially malicious
> + * @DEVICE_TRUST_UNRESTRICTED: Operate the device with the usual kernel privileges
> + *
> + * Active trust levels are discrete states, not an ordered privilege scale.
> + * Adversarial classification alone adds no protections; these depend on bus,
> + * DMA and driver support.
> + */
> +enum device_trust_level {
> +	DEVICE_TRUST_BLOCKED,
> +	DEVICE_TRUST_ADVERSARIAL,
> +	DEVICE_TRUST_UNRESTRICTED,
> +};
> +
> +/**
> + * enum device_trust_policy - requested device trust policy
> + * @DEVICE_TRUST_POLICY_DEFAULT: Let the bus select the active trust level
> + * @DEVICE_TRUST_POLICY_BLOCKED: Request that the device remain blocked
> + * @DEVICE_TRUST_POLICY_ADVERSARIAL: Request adversarial classification
> + * @DEVICE_TRUST_POLICY_UNRESTRICTED: Request normal operation
> + *
> + * A requested policy is resolved to an active trust level before a driver is
> + * probed.
> + */
> +enum device_trust_policy {
> +	DEVICE_TRUST_POLICY_DEFAULT,
> +	DEVICE_TRUST_POLICY_BLOCKED,
> +	DEVICE_TRUST_POLICY_ADVERSARIAL,
> +	DEVICE_TRUST_POLICY_UNRESTRICTED,
> +};
> +
> +void device_trust_init(struct device *dev);
> +int device_trust_prepare(struct device *dev, const struct device_driver *drv);
> +void device_trust_clear(struct device *dev);
> +enum device_trust_level device_get_trust_level(const struct device *dev);
> +bool device_is_adversarial(const struct device *dev);
> +
> +#endif /* _DEVICE_TRUST_H_ */
> 

-- 
Alexey

