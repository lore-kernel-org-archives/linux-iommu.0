Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796993734;
	b=0/n+6qPSdI0oZS2nRyFoq54dKbi+CBfutEMByKzjtXw5jXN9bfhJbEonxCjkmr+p2bQQ
	 cSK8vtaKB8dhnVfb6bORbM1q6gFbdgZ/YZffZjYuNqeUC53eb7pNWXOyrOjWgbIi/lxdG
	 QFreMuOYSYtMxVkdyu1Q/N6SCFtYZBnxAV2H393rnPtbXYkDNh+4iAySPv+WJl9O6qw8p
	 +lPzjMn4JSsInJA76CNKtXn7sTf0+BJKqRI7/cj+EqBOIsuJjGzdB4swXxWygmYLSyr3A
	 E5QtFgVN2H+F4QTlVFInWOkxSLU4uA1VzIABfaSceimiqYsD2KuGn5T6SuQ96Gicwtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993734;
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
	bh=2lWLyi3rRoCITuBIIV7XYjcuje8yk0CDtleKFpmPOhI=;
	b=JRbpZG4rHjk3/LOS0Txo1pLFY1xrie37zQhgFwjw/RPNY1ZomZgOeHcUuLRxeZ9E7ck3
	 RnJXkiIjcV4u9LmnurYIN4yczt5tIau4Qkak+THHqtM5wlQXkONAoK6kWo6Tn40JOlJQS
	 M45gGCqqwGTtntl7DoU261bQjARXHJA903OYN3d6B0UakEzLw66m7LnHw5FoUm3VFoNRi
	 fkRk4T/5jS77qgVwc+H6n3JPr8KmsObB5YRpiEHvxwatx2yAAyWQlKS6e+rfjWhJADurf
	 B5SRAUJlIpB/0LAkeTrbDAcCbGWgOUilyyG4U1ggBAfC3/ZCqVaayH/xMfzZKXNpArA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gvyTGf8O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.201.32
Received: from PH7PR06CU001.outbound.protection.outlook.com (mail-westus3azon11010032.outbound.protection.outlook.com [52.101.201.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F921606A31D;
	Fri, 11 Dec 2026 12:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F921606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=gvyTGf8O
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TydvzvwG2rpoBVlktsU6ZC/DoGAqMT8s6fC09GeA3AuAGG3OBvDNVFkBeXMVxkTyZOeavYkuHFGq0fbrv8D330gbGV+tPMSXF1SMBxlIBi2nVJ9gzHNXF9rr0/ucI5ii4X1iYE+bYOTzak3sg0fnQEsi505YYL9EWBzF2kyI6euw+wgs6p6iHSTA6gWx46qTC3I3JkzjocuTNhvFfcgHgOlJN2ffcBi0vs37SMj6VizE0ZQBe0QY6Iz0u7EJMZo1Rxkgbg823hzp7+pQTH8Btc2Sxotz4LkmZ0M2DUBuFay0IQ17yZtUrPbIPOu0n7I4ZVDdLx4wflBSe44VjuSPSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2lWLyi3rRoCITuBIIV7XYjcuje8yk0CDtleKFpmPOhI=;
 b=J4KHIZrqnvHPp8FbizhyHM+zVdn6yVhsy4ecZBGAuFXlTrkfyUE9OvInaLPXjrOYa+NsC0kxl/2KeJC+Fq/OKoUqqubsEpkV3dmNvuk2ZnIsKm3mWDMxLNxwULbY3pf7iunmob2VOiZSkjJ2BG752ih76fPjA0X+wgJrUsF4i69YPWNT8x/GdSYe4d6KEdSCLrzAOso+4DIANeoyWcryl2pYgVeU8fgjD8NUkp8l9C88U+TPGFV4VRLWpFTPyagjQoBggZz2k28b1tNpMuFT+K09JTIWJk+D15krGAed2rGth7wMQjHAtqBRswaALhq4/znHaTa9bpRJ91At8X+5uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=2lWLyi3rRoCITuBIIV7XYjcuje8yk0CDtleKFpmPOhI=;
 b=gvyTGf8OQWnBY38o9OONlY9lr0LwcopZmEy6rfAVyO5PRgVVSqnuO5LOUkzbfcJw8yF8LiosAcQkc7upeLy8t9zmFONBFFI3dByoTo2M7HiQjmRZyQC9ZlkWpNTyRqJd5ghx2gYzMqbK/RFZEPcmtivfHYtWruJu4frCxjG8gQE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CHXPR12MB999219.namprd12.prod.outlook.com
 (2603:10b6:610:2fd::8) by CH3PR12MB8330.namprd12.prod.outlook.com
 (2603:10b6:610:12c::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Fri, 11 Dec
 2026 12:55:27 +0000
Received: from CHXPR12MB999219.namprd12.prod.outlook.com
 ([fe80::da19:941f:da0c:2408]) by CHXPR12MB999219.namprd12.prod.outlook.com
 ([fe80::da19:941f:da0c:2408%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:55:27 +0000
Message-ID: <09caaddd-19a2-4422-9cfd-fb51cc3e6621@amd.com>
Date: Fri, 11 Dec 2026 23:55:00 +1100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 22/33] driver core: Expose device trust authorization
 interfaces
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
 Dan Williams <djbw@kernel.org>, Lukas Wunner <lukas@wunner.de>
Cc: linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
 linux-input@vger.kernel.org, netdev@vger.kernel.org,
 linux-wireless@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-bluetooth@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-pci@vger.kernel.org, iommu@lists.linux.dev,
 linux-coco@lists.linux.dev, Luiz Augusto von Dentz
 <luiz.von.dentz@intel.com>, Greg Kroah-Hartman <gregkh@suse.de>,
 linux-sound@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>
References: <20261203-device-trust-core-v5-0-485cc6eddd46@nvidia.com>
 <20261203-device-trust-core-v5-22-485cc6eddd46@nvidia.com>
From: Alexey Kardashevskiy <aik@amd.com>
Content-Language: en-US
In-Reply-To: <20261203-device-trust-core-v5-22-485cc6eddd46@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SY6PR01CA0006.ausprd01.prod.outlook.com
 (2603:10c6:10:e8::11) To SA1PR12MB999228.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CHXPR12MB999219:EE_|CH3PR12MB8330:EE_
X-MS-Office365-Filtering-Correlation-Id: ae3736e3-e67c-4da9-de37-08df578600cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|7416014|376014|1800799024|18002099003|22082099003|921020|261102130727099003|261026140227099003|261021123027099003|261022105027099003|261021121427099003|10067099003|261026121527099003|261028144727099003|261102123227099003|261009223027099003|21046099003|4143699003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	irGFLXriFxfRlkziQNeke6PnPDS1pAY8AqhbBpYfJ5tMvdkNGQInUDjI2jQt6bv3/ME5oXoX8LcDbCthsogV1RGbv4EVWbU+K0uI0b7C11ZzD3+iy7H+PHPBjqFuxngoniAcLSw3/5A+RvjAfz1h43lwMuqZoWHeMEOH1OGwsjJQjbiIOBwrlXjmnJPiZWYJfrk9XZ+kgQCWES5dGXyWX6diMYMvLQ5UQAWlJfhUXRD2tnW77AAkSl/33B+LKwfFkecy0pPrC46MPWJFOdzE/ob/CBCL2c3hIoAxqPEY+8Vs7qC6a9MDHN3OzRQ3k2U+ItsI7vE9JKLVQquBJHMn9f5fYASKBP9Z3dP7gE0qG98eWZID98fRjY6EEKa5Qac5uSGPQ59K3ip/Kzn3WZDI5ka4z/3HGnf1/YKrHPKWjFotfD4sOcUEUrmoaVtoyKmrJox0aNoWhcLQgl7sKEtS69bK3lWDVgA1BEHVyEKr8PGbj/c9x06airxcpJsYJzeY4sSGpKP/XjuK58wzT7dOplpSkhdY5glA6p+O1ufA0yu0u9iuPL20HEQX0b1leiLSW5iYmFDCV+AjqgR4Bq3ubdJi7vZ9dwYEmiektEqzIjDUU/oncq4d9ek+LFXBxoJ33RVHtv6JBkrydjVKvBO8XSjGxbvX2Gt+plDwXSlkmApegUBFK3jgRGlAhlybdGGJhr83BOPdZDwbbqduKd1KqQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHXPR12MB999219.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(7416014)(376014)(1800799024)(18002099003)(22082099003)(921020)(261102130727099003)(261026140227099003)(261021123027099003)(261022105027099003)(261021121427099003)(10067099003)(261026121527099003)(261028144727099003)(261102123227099003)(261009223027099003)(21046099003)(4143699003)(11063799006)(56012099006)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?a0hyblZSMnB6U3pGeGIySE85MGxPL1BpdVdpc2lqTEJHcHVFcy9qdUwraVJP?=
 =?utf-8?B?dW54RHF0MUEySkp1a25yT3gxZnBKK0wrbmN3S3I2TzBYM3h1a0ZuQmQvbDU2?=
 =?utf-8?B?VktaY2x3dzlOR1BFVTlEM3YzZTE5dlhMUDFaeDVMWlc1ZjQ3czd4Q0lCNXVF?=
 =?utf-8?B?MExCRHFBQlFxQVkwREsybEx2RFVYc1RPUGU0aEZKRi96QzFSQUtLU1pxRldP?=
 =?utf-8?B?S1drOStGMHNVbVdkMVpPQzJGUGY5b3M3VGNVL3F0aVFWKzZFa0dnTHBVOG1N?=
 =?utf-8?B?TldTRHlXUzlWQTZiblNHUko4V2dSRWR4WUNjc1V5K25meFRFRDhRaERJRzlW?=
 =?utf-8?B?L3ZyelA1UzFzL3FCanZnR25HWEFvTDMwL0RlSFVtaHc3Qm56KzdVNXM0SGNl?=
 =?utf-8?B?WFg4aEFuMWgrNnBZYU9qWnZHbURBT2lCZDhvQ1BqRitEQWV1NHVyRXlpUTlF?=
 =?utf-8?B?U1NhL0tSMGRaTS83R015aERienBYU29YVEkxeG5GR0s0V0VmNjRMcUVIR1FP?=
 =?utf-8?B?dkJlSGlETnZaWDhNR2QwUklVRlE3ZkYzcGRwdVViMGJodzljRDVsZGQxL2N1?=
 =?utf-8?B?TEFpZ3JrS0ZKV1lYWi9Gc3kxMm5mNDNmd3UvRkxQRnRTQTN2QjNhMnY2Y3ND?=
 =?utf-8?B?ZXhNWi94TGZwMTVQM3kwNzF1cU5PYk1sc2tNWnNLL3JRZUV0UmJwdCs2Mllz?=
 =?utf-8?B?OFlYUWJVTytmVnJtaU9XeGsxQzVtVGNrTWJmOURQcC93YVFvUVlBWDJVQlg3?=
 =?utf-8?B?bkU0QUNLc0VkdEpCMnBqWVBGQmY1cW1nUnE0ZVh3KzBFU2krK2ZHYVFiYnRM?=
 =?utf-8?B?NzhQbjl4RFBrRHYyZU9ERDRtWHZwbjlFdDRBT3djcW5aYkRwWThDbTYraG5B?=
 =?utf-8?B?cXBHbGYvekIzTzBQd2Iwbkw3Rnk3SzQrV0ZJZ0QyRElIQ0YvbnJNYzVud0pL?=
 =?utf-8?B?MVliNWlSVytGT0FKZHZsQVo5YS9QMnpvcVpaUjV2MHNBN2tYMmp4RlBwODlV?=
 =?utf-8?B?eG9CVGViQXlaMHRwTHZheDJhYzUyczlhKzUwaC8wbStRR3lDbGt1QWhEbVJo?=
 =?utf-8?B?UFFvTUZkQTRKeFpyVE9ONlh5SGFpbWsvR2FBK0NFaGhNZ1FRak1ZYm1Oci9C?=
 =?utf-8?B?amRQSFlRbmpXeXFhdWpYVFdxb3BUWGxNZkJtNGlQK3U4N0ZoclB0cWNuNmVV?=
 =?utf-8?B?cU5nQmhBdDFmUllNaDJ1RTRmZE43YjJIZVRaNVdNaGRtakZwNG9mQ3ZweEQ0?=
 =?utf-8?B?aVRqVEZFY1hKdnZGTjVWWllwVnVzSW15UmN4clZJNEwxb2RGQ0IweUxnYUFk?=
 =?utf-8?B?VERLenhrQWQ3aml3RVdycGQ2dDM2TzdLUC9aczZJcUg2Ym1LRVRRL1ROcnNr?=
 =?utf-8?B?R3VmNlpSOTBmSUxqT1FhZkxkWDBxTHNzOW9icTR3aHZnR0FHQzYyNHFCaDZZ?=
 =?utf-8?B?NFd3a0ozTnRPU2g4Zk05cktxV2ZkOXBmUFlGdjRsaWM1NlBCS0dJbklXQWR3?=
 =?utf-8?B?QUYxUUxVaGpZY2hMK2U1ck83ZUpGTHpTMXY5K3pQZEM0d25kSFA4a1pQTThO?=
 =?utf-8?B?WC9uaTY5eHBHdlcxYXVBMURDK1VuMGdXb20reXA2TXQ0bjRtVmYwVkliV1lt?=
 =?utf-8?B?Z2QwTTg3Z1p1MzB2RkJSZzJMRisrRkVhRXozTHRVSkUrU2lXVHRNSGhnOFFX?=
 =?utf-8?B?K25wamNhWTNNT1AraElPM3dwZ0JSVU56ZnU0T3ljOHpVb3JDZUJrYWRTdVNo?=
 =?utf-8?B?QUFaNC83K0oxVHlQQ0FxcDNEaEY2SllPYjJ6VTlWWFNITUhjTHlXQUc4d0Jj?=
 =?utf-8?B?WG5iRjc2SUJkTXZxZ1l2RnVoY3pSNmhmdHpmeTdMVmwrdVZpS2x3TENBdURT?=
 =?utf-8?B?MmVPR1BCblVJKzZxWUdrc2NzVzYxWWk1Z3l5WXdxR3VwQVduUk5NVGVQSU1r?=
 =?utf-8?B?MVZXaXFNeTlnMlpaUmJYSWtLTzhncm50dzJyd0NNNkdXNWp3ZXpHc3hET3VK?=
 =?utf-8?B?V0pCSDRrS0pGTnJPdEF6RjRnL1VrYnJkWW9GVUdVd0hFb0l5cFlFSkRNVGhz?=
 =?utf-8?B?SmNmSkpjMGdSSnM1U05HelBHYnhoaGZ5dlVXMndqelNSYkNXT1o3MlN5NW12?=
 =?utf-8?B?RVZDRC96UWJmQWtQQ3BaNHB0YXJyVEgrWEthYTExdmJRUEZVQXBqOStkRzdi?=
 =?utf-8?B?eTE2bUlxMmV2UTFkRzNieDVQdnRKWDQyU0ptRnRiWlAvUEt0aDRSUGgvVHAr?=
 =?utf-8?B?OFFGQjI3Ri94VWJrOE9Rbzc1TEZqZkg3WjJrVGlReUp6OVc1RXNXNVVNZldi?=
 =?utf-8?B?RWpsWDM5S1FJZU1MeWhsMThtVnJCT1hhMG9mWVRicWNYSmZJVGd0Zz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ae3736e3-e67c-4da9-de37-08df578600cb
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB999228.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:55:27.4540
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZAi7tfi3E2o273aQjc6txXkhSb4DNBLYn81DG0XbMsJVR1GGgYIwjqw0PMVUYELVYdGVqRecNHIBccUL3pgm7Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR12MB8330

On 3/12/26 23:03, Leon Romanovsky wrote:
> From: Leon Romanovsky <leonro@nvidia.com>
> 
> An initrd must be able to authorize a blocked device after attestation and
> distinguish that permission from a successful driver binding. Existing bus
> authorization interfaces also need a way to grant access without bypassing
> the common policy.
> 
> Expose policy and active trust through sysfs, with shared authorization
> rules for bus callers. Authorizing a blocked device fixes the choice for
> its lifetime, so a failed probe cannot reopen the decision. Require boot
> opt-in for the new writable interface to preserve legacy attachment
> assumptions.
> 
> Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
> ---
>   Documentation/ABI/testing/sysfs-devices-trust |  32 +++++++
>   MAINTAINERS                                   |   1 +
>   drivers/base/base.h                           |   2 +
>   drivers/base/core.c                           |  15 ++-
>   drivers/base/trust.c                          | 129 ++++++++++++++++++++++++++
>   include/linux/device.h                        |   5 +
>   include/linux/device/trust.h                  |   3 +
>   7 files changed, 186 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-devices-trust b/Documentation/ABI/testing/sysfs-devices-trust
> new file mode 100644
> index 000000000000..54feb26ce135
> --- /dev/null
> +++ b/Documentation/ABI/testing/sysfs-devices-trust
> @@ -0,0 +1,32 @@
> +What:		/sys/devices/.../trust
> +Date:		September 2026
> +Contact:	driver-core@lists.linux.dev
> +Description:
> +		(RO) The active trust level for the device. The values are
> +		"blocked", "adversarial", and "unrestricted". Driver core
> +		resolves the level before driver setup and retains it through
> +		DMA cleanup. It is "blocked" outside a binding transaction.
> +
> +What:		/sys/devices/.../trust_policy
> +Date:		September 2026
> +Contact:	driver-core@lists.linux.dev
> +Description:
> +		(RW) The requested trust policy for the device. The initial
> +		value may be selected by the bus before the device is
> +		registered; otherwise it is "bus". The policy is resolved
> +		to an active trust level before the device is probed.
> +
> +		Changes through this attribute require an explicit device
> +		trust boot option. Any such option selects an implicit
> +		blocked default; use device_trust.default=bus to
> +		enable them while preserving bus policy. Without one,
> +		only writing the current policy succeeds. Existing bus
> +		authorization interfaces remain available. Explicit unrestricted
> +		policy disables runtime policy changes.
> +
> +		The values are "bus", "blocked", "adversarial", and
> +		"unrestricted". "bus" lets the bus select the operating level.
> +		"blocked" prevents driver binding. "adversarial" requests
> +		classification as potentially malicious. "unrestricted" requests
> +		normal operation. Adversarial protections depend on bus, DMA,
> +		and driver support; classification alone adds none.
> diff --git a/MAINTAINERS b/MAINTAINERS
> index b726344362b4..a145aaaca2ef 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -8150,6 +8150,7 @@ L:	driver-core@lists.linux.dev
>   S:	Supported
>   T:	git git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git
>   F:	Documentation/ABI/testing/sysfs-bus-drivers-probe
> +F:	Documentation/ABI/testing/sysfs-devices-trust
>   F:	Documentation/core-api/kobject.rst
>   F:	Documentation/driver-api/driver-model/
>   F:	drivers/base/
> diff --git a/drivers/base/base.h b/drivers/base/base.h
> index 87e098790d09..e51637ed3719 100644
> --- a/drivers/base/base.h
> +++ b/drivers/base/base.h
> @@ -195,6 +195,8 @@ void device_release_driver_internal(struct device *dev, const struct device_driv
>   
>   int device_private_init(struct device *dev);
>   
> +extern const struct attribute_group device_trust_attr_group;
> +
>   /* Unrestricted-only manual attachment uses the caller's subsystem serialization. */
>   void device_trust_init_state(struct device *dev);
>   int device_trust_prepare_unrestricted(struct device *dev,
> diff --git a/drivers/base/core.c b/drivers/base/core.c
> index c0006b3aa38f..e72424618d62 100644
> --- a/drivers/base/core.c
> +++ b/drivers/base/core.c
> @@ -2999,10 +2999,14 @@ static int device_add_attrs(struct device *dev)
>   	if (error)
>   		goto err_remove_type_groups;
>   
> +	error = device_add_group(dev, &device_trust_attr_group);
> +	if (error)
> +		goto err_remove_dev_groups;
> +
>   	if (device_supports_offline(dev) && !dev_offline_disabled(dev)) {
>   		error = device_create_file(dev, &dev_attr_online);
>   		if (error)
> -			goto err_remove_dev_groups;
> +			goto err_remove_dev_trust_group;
>   	}
>   
>   	if (fw_devlink_flags && !fw_devlink_is_permissive() && dev->fwnode) {
> @@ -3032,6 +3036,8 @@ static int device_add_attrs(struct device *dev)
>   	device_remove_file(dev, &dev_attr_waiting_for_supplier);
>    err_remove_dev_online:
>   	device_remove_file(dev, &dev_attr_online);
> + err_remove_dev_trust_group:
> +	device_remove_group(dev, &device_trust_attr_group);
>    err_remove_dev_groups:
>   	device_remove_groups(dev, dev->groups);
>    err_remove_type_groups:
> @@ -3057,6 +3063,7 @@ static void device_remove_attrs(struct device *dev)
>   	device_remove_file(dev, &dev_attr_removable);
>   	device_remove_file(dev, &dev_attr_waiting_for_supplier);
>   	device_remove_file(dev, &dev_attr_online);
> +	device_remove_group(dev, &device_trust_attr_group);
>   	device_remove_groups(dev, dev->groups);
>   
>   	if (type)
> @@ -4809,6 +4816,12 @@ static int device_attrs_change_owner(struct device *dev, kuid_t kuid,
>   	if (error)
>   		return error;
>   
> +	/* Change the trust attributes of @dev to @kuid/@kgid. */
> +	error = sysfs_group_change_owner(kobj, &device_trust_attr_group, kuid,
> +					 kgid);
> +	if (error)
> +		return error;
> +
>   	if (device_supports_offline(dev) && !dev_offline_disabled(dev)) {
>   		/* Change online device attributes of @dev to @kuid/@kgid. */
>   		error = sysfs_file_change_owner(kobj, dev_attr_online.attr.name,
> diff --git a/drivers/base/trust.c b/drivers/base/trust.c
> index 01e7dfc9c6f3..684a6a7c1d8b 100644
> --- a/drivers/base/trust.c
> +++ b/drivers/base/trust.c
> @@ -5,6 +5,7 @@
>   #include <linux/export.h>
>   #include <linux/init.h>
>   #include <linux/string.h>
> +#include <linux/sysfs.h>
>   
>   #include "base.h"
>   
> @@ -155,6 +156,134 @@ static const char * const device_trust_policy_names[] = {
>   	[DEVICE_TRUST_POLICY_UNRESTRICTED] = "unrestricted",
>   };
>   
> +static const char * const device_trust_level_names[] = {
> +	[DEVICE_TRUST_BLOCKED] = "blocked",
> +	[DEVICE_TRUST_ADVERSARIAL] = "adversarial",
> +	[DEVICE_TRUST_UNRESTRICTED] = "unrestricted",
> +};
> +
> +static ssize_t trust_show(struct device *dev,
> +			  const struct device_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%s\n",
> +			  device_trust_level_names[device_get_trust_level(dev)]);
> +}
> +static DEVICE_ATTR_RO(trust);
> +
> +static ssize_t trust_policy_show(struct device *dev,
> +				 const struct device_attribute *attr, char *buf)
> +{
> +	return sysfs_emit(buf, "%s\n",
> +			  device_trust_policy_names[READ_ONCE(dev->trust_policy)]);
> +}
> +
> +static bool device_trust_policy_frozen(void)
> +{
> +	return device_trust_configured &&
> +		device_trust_default_policy == DEVICE_TRUST_POLICY_UNRESTRICTED;
> +}
> +
> +/**
> + * device_trust_set_policy_locked - Request policy with the device locked
> + * @dev: registered device
> + * @policy: requested policy
> + *
> + * Apply the admission rules while the caller holds the device lock.
> + *
> + * Return: 0 on success, -EBUSY if the policy can no longer change, or
> + * -ENODEV if the device is being removed outside explicit unrestricted mode.
> + */
> +int device_trust_set_policy_locked(struct device *dev,
> +				   enum device_trust_policy policy)
> +{
> +	device_lock_assert(dev);
> +	if (device_trust_policy_frozen())

a nit: "frozen" confused me, sounds more like "immutable" or "explicit_unrestricted".

> +		return policy == dev->trust_policy ? 0 : -EBUSY;

a nit: EBUSY gives some hope that it is going to allow things some time later but this is not the case here. EPERM?



Tested-by: Alexey Kardashevskiy <aik@amd.com>
Reviewed-by: Alexey Kardashevskiy <aik@amd.com>

thanks,

> +	if (dev->p->dead)
> +		return -ENODEV;
> +	if (policy == dev->trust_policy)
> +		goto set_policy;
> +
> +	if (dev->driver)
> +		return -EBUSY;
> +
> +	switch (dev->p->trust_state) {
> +	case DEVICE_TRUST_SELECTABLE:
> +		if (policy == DEVICE_TRUST_POLICY_BLOCKED)
> +			dev->p->trust_state = DEVICE_TRUST_WAITING;
> +		break;
> +	case DEVICE_TRUST_WAITING:
> +		if (policy != DEVICE_TRUST_POLICY_ADVERSARIAL &&
> +		    policy != DEVICE_TRUST_POLICY_UNRESTRICTED)
> +			return -EBUSY;
> +		dev->p->trust_state = DEVICE_TRUST_AUTHORIZED;
> +		break;
> +	default:
> +		return -EBUSY;
> +	}
> +set_policy:
> +	WRITE_ONCE(dev->trust_policy, policy);
> +	return 0;
> +}
> +EXPORT_SYMBOL_GPL(device_trust_set_policy_locked);
> +
> +/**
> + * device_trust_set_policy - Request a trust policy for a device
> + * @dev: registered device
> + * @policy: requested policy
> + *
> + * Apply admission rules, including on legacy boots where trust_policy writes
> + * are unavailable. Buses with their own authorization interfaces may use this
> + * API. Callers of device_driver_attach_unrestricted() must preserve its invariants.
> + *
> + * Takes the device lock except in explicit unrestricted mode, where a same-policy
> + * request is a no-op and does not override a pending driver boot rule.
> + *
> + * Return: 0 on success, -EBUSY if the policy can no longer change, or
> + * -ENODEV if the device is being removed outside explicit unrestricted mode.
> + */
> +int device_trust_set_policy(struct device *dev, enum device_trust_policy policy)
> +{
> +	int ret;
> +
> +	if (device_trust_policy_frozen())
> +		return policy == READ_ONCE(dev->trust_policy) ? 0 : -EBUSY;
> +
> +	device_lock(dev);
> +	ret = device_trust_set_policy_locked(dev, policy);
> +	device_unlock(dev);
> +	return ret;
> +}
> +EXPORT_SYMBOL_GPL(device_trust_set_policy);
> +
> +static ssize_t trust_policy_store(struct device *dev,
> +				  const struct device_attribute *attr,
> +				  const char *buf, size_t count)
> +{
> +	int policy, ret;
> +
> +	policy = sysfs_match_string(device_trust_policy_names, buf);
> +	if (policy < 0)
> +		return policy;
> +
> +	if (!device_trust_configured)
> +		return policy == READ_ONCE(dev->trust_policy) ? count : -EBUSY;
> +
> +	ret = device_trust_set_policy(dev, policy);
> +
> +	return ret ? ret : count;
> +}
> +static DEVICE_ATTR_RW(trust_policy);
> +
> +static struct attribute *device_trust_attrs[] = {
> +	&dev_attr_trust.attr,
> +	&dev_attr_trust_policy.attr,
> +	NULL,
> +};
> +
> +const struct attribute_group device_trust_attr_group = {
> +	.attrs = device_trust_attrs,
> +};
>   static int __init device_trust_default_setup(char *str)
>   {
>   	int policy = match_string(device_trust_policy_names,
> diff --git a/include/linux/device.h b/include/linux/device.h
> index 702eb66b81bf..2914b7191d34 100644
> --- a/include/linux/device.h
> +++ b/include/linux/device.h
> @@ -933,6 +933,11 @@ static inline bool device_iommu_mapped(struct device *dev)
>   	return (dev->iommu_group != NULL);
>   }
>   
> +static inline bool device_policy_is_blocked(const struct device *dev)
> +{
> +	return READ_ONCE(dev->trust_policy) == DEVICE_TRUST_POLICY_BLOCKED;
> +}
> +
>   /* Get the wakeup routines, which depend on struct device */
>   #include <linux/pm_wakeup.h>
>   
> diff --git a/include/linux/device/trust.h b/include/linux/device/trust.h
> index f6f8e58a2e2b..6ce0fcd00caf 100644
> --- a/include/linux/device/trust.h
> +++ b/include/linux/device/trust.h
> @@ -43,6 +43,9 @@ enum device_trust_policy {
>   void device_trust_init(struct device *dev);
>   int device_trust_prepare(struct device *dev, const struct device_driver *drv);
>   void device_trust_clear(struct device *dev);
> +int device_trust_set_policy_locked(struct device *dev,
> +				   enum device_trust_policy policy);
> +int device_trust_set_policy(struct device *dev, enum device_trust_policy policy);
>   enum device_trust_level device_get_trust_level(const struct device *dev);
>   bool device_is_adversarial(const struct device *dev);
>   
> 

-- 
Alexey

