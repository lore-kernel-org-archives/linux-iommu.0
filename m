Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.74.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796090755;
	b=IkG/yp40jbsyHcnQO9InVg7wX432JSAYiEfLHnVl1jqWgJJ/yr3u1c37O9O3Gtwlq9pb
	 JOesAK11bjUvgngkNiw7sb403SRCFPUdlp+h9hl5QLwzI2UvXSwCUofU2sIzRjbsth5ag
	 SN8NscQTQFoqTJCpz0N0378oy2x8MASHchSJS1ah2LRDjH1jvyKTaolPCvIVTeqtxNqyf
	 fynHg8k89xdjxFU81VKO3EajANIwujLvCMBTv6kqgcjHL8DTmob0b1C7MOCjIClPOcJtl
	 qvlb1jczV8dnFhvqrflbFOof85/oWG/8U/FMgUaYF39mirHBppJBCfWpcBhltc/4rHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090755;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=n5Jv7R+rA65tjWpae54zhH4Br7I13I5yRWx2yRIWegQ=;
	b=gvxDJfFFMvDK4m7v860T4vLXi9S2jwb1cm9eK+sawbNm6N4QqW3uTCOsr6wwS1VmYhV4
	 2p87A0zkjxAjnwQtUwD97653MOkkf+OHUmdxnvyjUqw34uEjdxCJIWI8Oh0FQpZVxiwti
	 QM0+uSGRkhUdmNI035MNHLtryld5AkwDeVtTM0WVIEjsCYad9vvhuLn7OC0kRXp5Wq2i8
	 bwNSH3x4exBDmYljO4Zexl3fXGndPrRDNsjNtuwkdIQUfAmdLZygnjY4qXYEvenaXO95L
	 v+FIb0/p/LuirkQ9MAfSHuboJdYZfFHgNA0/ITEcPvIzHeXxIu02tFxSh6Vvw6uIYuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=PEUN9T6P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.74.83
Received: from SEYPR02CU001.outbound.protection.outlook.com (mail-koreacentralazolkn19013083.outbound.protection.outlook.com [52.103.74.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF015606A31A;
	Tue,  1 Dec 2026 02:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF015606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=PEUN9T6P
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IYxXpHm0t3RR6hT3l4WNANRcdLrYj60HZqRC0hcuhEHzaVW6BQ1sq2K6vpKXRYqqp03gFNI0BapDYplOvdoD4alUm+p8l71DpuwYWiKi6KpSsYJ04cpRm7qtNDej463oozR9OeIo1gj/fc3U8zyAu4kCz35iYVo562PZZxtJGsrQaGciISmMLgqZRb12bJIs+A2uQuMghDq/6iQJZUIj78nFiqhVBr1vSN0KIh55JLiOCXyDp3FfakxDMpWPngr0WITs15NeC9dRvzpgb/mdU2w10J0AWZCiQZ8nMrDoC+x6T7JQ3Fjo69f18FYTiVWQRIvBg68INS/5Wqs3nyestg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n5Jv7R+rA65tjWpae54zhH4Br7I13I5yRWx2yRIWegQ=;
 b=rLweCroyLkjc5V8Z56h1NsV/VTUc0GU6bjqUTzCWDFLitsM864PGLI4lIBY7AQtlBgwhf3FzETBbvn7aav69bc8+jrgi9zkh3lSABQBfYBlPvUQTECqmfLMROWRl4taBoFJSbma7Act2cDznwxr/s2Dj/zgfW5bbikrkEwWCJCCLf1MOublliatCaQo2bku/GINBGp8cxIXG/c8cI8IuDkLUfDCDZrhrmK0EOVa1RSKPhRcYAGCZN0F/kFLSFxdDyTuzdN0Eg3EPGfx511h5mvDMlNyQIMMDm75tPKFagABZyF8x/eKcEEkJmWszlwrh/w6EtAm5C70bqXYB6QpOIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n5Jv7R+rA65tjWpae54zhH4Br7I13I5yRWx2yRIWegQ=;
 b=PEUN9T6PGAcK7ra+jKx8t1PrdPX7OX1FDwrHKoSZTsloECyUZgme0WTMqMDuBZrXAQU5imQ/NEzHQdqqlG8i2ybXMlmskt+wB7cXg8PpoSof5Y645vdqrkK+1U+t+IcdI8K3puYxBv7EQq6Dbtqi9ov5zXPJMEzIhKTMmAb4WskG4akz5zEJv25XGQHsYJdvnBwJ0GwbZZDKoJhPJcZwRWf/gwTPRBydBOXF2hvdw5yPvBu8mFoj5q7oXhDMM1P1NTDASzBU3UZtIGS/18J1p+dqE01AgU0ZPLDy+/egCYyUhaZrpQ7KNTeB9XixbAr+GB7TKCf0BZBVnVADWpCn7w==
Received: from JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 (2603:1096:990:49::9) by SG2PR01MB4313.apcprd01.prod.exchangelabs.com with
 HTTP via P2P; Tue, 1 Dec 2026 02:05:50 +0000
Received: from JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 ([fe80::1d17:30a3:e2ff:4f45]) by JH0PR01MB5779.apcprd01.prod.exchangelabs.com
 ([fe80::1d17:30a3:e2ff:4f45%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 02:05:47 +0000
Message-ID:
 <JH0PR01MB5779412F0C7B6D02B65DDD69DC4D2@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
Date: Tue, 1 Dec 2026 10:05:42 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Commit 16f52863b2ec broke the IOAPIC check in ESXi
 guests
To: Artem Anisimov <artem.anisimov.255@gmail.com>,
 regressions@lists.linux.dev, "iommu@lists.linux.dev" <iommu@lists.linux.dev>
Cc: vasant.hegde@amd.com, joerg.roedel@amd.com
References: <d5646630-9f56-4b29-b0e5-56f5052f9f75@gmail.com>
 <TY0PR01MB57633CCFDFBB06DAB5B9DFB4DC4E2@TY0PR01MB5763.apcprd01.prod.exchangelabs.com>
 <9e670a11-7068-44a8-aaeb-d1b71559a766@gmail.com>
Content-Language: en-US
From: Wei Wang <wei.w.wang@hotmail.com>
In-Reply-To: <9e670a11-7068-44a8-aaeb-d1b71559a766@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TP0P295CA0041.TWNP295.PROD.OUTLOOK.COM (2603:1096:910:4::7)
 To JH0PR01MB5779.apcprd01.prod.exchangelabs.com (2603:1096:990:49::9)
X-Microsoft-Original-Message-ID:
 <516fc81e-254a-452c-adfa-9494255aa3e3@hotmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: JH0PR01MB5779:EE_|SG2PR01MB4313:EE_
X-MS-PublicTrafficType: Email
client-request-id: b96f596f-ec92-4802-a6cd-9d74221399c7
request-id: c5d20d24-eede-4ac1-b203-08df4f4f9cc9
X-MS-Office365-Filtering-Correlation-Id: c5d20d24-eede-4ac1-b203-08df4f4f9cc9
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|51005399006|19101099003|19110799012|12121999013|8060799015|55001999006|37011999003|15080799012|41001999006|5072599009|23021999003|6090799003|40105399003|440099028|3412199025;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?NGErdGNSSzU1VzVvdVdvbS8xTFc1bE5Ib0pJQjBxYzYvZHRJWXhLbGJLM20r?=
 =?utf-8?B?aU5FQkZNYWVDUFNVcHUxUTVPVGVMNHZiN3I3OVJKWldnRHVFTHo5cDdpbjJK?=
 =?utf-8?B?SjFMWEQzTDNEMXRPcytHSWd3Q0x2bVhTSjBCYmRteitBOGRzQXNCMUJ4VGFU?=
 =?utf-8?B?aERaQk1reHFLWTdROWlQbUdtMmJKSFV3OUpNQ0JrWE1KZStUYWljb2VEeVcx?=
 =?utf-8?B?WVJZVU9veVR1b1RxTjhSWjM0bmRCWVJhN1FtRksxeDAxUzQ1VlJnMDhXazBZ?=
 =?utf-8?B?cXlERTNoQUh2VlA1NCtkU1lkeFltNE5aRDdKOTloNFpLdW80a2Niby9pMzJt?=
 =?utf-8?B?MERwOTB0cDloS2pnYWVwc3B5dDVwY2YrWkZ6c1NYU0NTTGZTRzhkKzFoQzE4?=
 =?utf-8?B?U0ZXZjlQamdDTkFTOVRzd213RlVKbXFTa25vaTZub2JEVFcxSGkxZjJzMlZD?=
 =?utf-8?B?MXkvNUtTZ2twaGE2SU0rQVZlcFlOOFpPZ0EyU1hadUNRaDN0K3RGTDFPMkdQ?=
 =?utf-8?B?MWxSKzdpcXVzRUxoRlJxT1JJT2g0WlRNMWxaWjAyWFRNeERTL3lTTWU5dHVp?=
 =?utf-8?B?OEVyOXpmWjBrRUtnKzE4TFBobXo3ZWplbXltSGUrY0JaSE9DQkZYUnFtSUdl?=
 =?utf-8?B?ZjNDa0hGSjhiRVVsZmtKUzFDTUw4aWJKbDBFa0F1cVlhMW1xVWZlUTU5MjRK?=
 =?utf-8?B?aEU1STYxSkE1VUFMR0JxdDZtdkJkcTlQVmxqZkcybW1kbkdIZkdncUdTejBV?=
 =?utf-8?B?Y3lJcVc5cG9YUVJLanNOaXlWWWdOaHZQcDZWZHhRc1VEN2lTOWtDVWJHNmIx?=
 =?utf-8?B?R1RyaFBydnhuLzJGRlg1b0JvcStqMnU2Vml0Vk9XVldtZW5tVExHQVZyL0J5?=
 =?utf-8?B?dUZhRkFEdUplN0hLU2EzaFYyY2xWRmhMSG9nTVhwRWN0cmtGb0kyVG4zMjFE?=
 =?utf-8?B?a2tHM1lOa0pER1JxeWVYaHZrMnlOQ3QzaUdhUUdsTmRqamEvMWZudGFWNWJJ?=
 =?utf-8?B?YmFqTzdEc1B5ZlVBby9PK0QrU3BtdDJEWkI2SjlhcEIvZUxGK0pjS2ZRdEEz?=
 =?utf-8?B?N2xhWWt5VUNRd0hzbWpHeTRrVWtaY0VkanBFY01ZQWtad3V1bTY1cUx6WG1v?=
 =?utf-8?B?ZWQ3UkNLRHlDSDVwM0FZc2lpc3BpbEpqN2FzQ1QwVURlcVFUSjh2QWsxazZs?=
 =?utf-8?B?dWFTOG91QXJYRnlEMnVYbmVVK0J0TWVyaFpTQWtRdElQYlRrcjRqMmt1RWgw?=
 =?utf-8?B?bmEwYmVmeHl3SHN3TUtCeXB2M2JyOTdFUDAxR2dWZFl0VWx6Vk1zNU5Da2dm?=
 =?utf-8?B?VlgrclZteGFMSUxMWEJOeENVWERRaGhEdzVIZmFraDlKczMrRU5zcmYrRFFC?=
 =?utf-8?B?YnlGZndMZ3g4UEZMc1lKL2JhNzBQdGROZnpTOG5odmRWc2JTOTcwRE5nY1Ba?=
 =?utf-8?B?WjhuanRMV1lGZ21TRGhySzRYMVRyNmNaN1NKdktTblJaS1V5QUtjNjR1T204?=
 =?utf-8?Q?jbw4iA=3D?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?enhmVkJBQXJJRnVDaEw1b01xM2hLaDJSRVNyVHcxa1pQOHRGajRNcnJENE5E?=
 =?utf-8?B?cU5zdzM1bWliajdEdXJ1bjBGOE93bjA1aldnUFhwSGJWN1c2NWN2TkQvN21p?=
 =?utf-8?B?TnowSFl3QWZVbHdCVDFwazVMWHpDcU1YNEZMOHJZVmxOSGhIaTlBdWMrQit6?=
 =?utf-8?B?amI0WHRKUXYvYThibDZnMGhOK3ljdlNmN2hvME1Ma09kTmFHQXUybS8zcnpV?=
 =?utf-8?B?K1BxUFkyUXFBREpuSk44WldZQ3oxdU14dGoyTTJqWStpVTRtMHFCZVJ6TzB3?=
 =?utf-8?B?WDg4L0lyZTNHNmFadkowR0FWWHd0VHliL2RlcW1WZDhYSmRpMkd2OUZzZUxr?=
 =?utf-8?B?R1hLUGQ0QXk2a1BHTDhtQkZmZ1BWNVl2R2dPWW50VlhpcVJVMW01UWZOTTFC?=
 =?utf-8?B?TnZSWDU5dkRNOVZIckJmZzBEaXVuYWxPZEFNNXVlaklFT004N1dTckFqc3V6?=
 =?utf-8?B?RERXc0pFUEgrWFhsNmIwTzB5SXdrWmFQQ0FFcVlYMUJSQlZxanVNdTZWcnVE?=
 =?utf-8?B?bmRzOVJ2UDdFaExOdzdXandtbTM3dmUzUHVHdE9iNlYyZEpFc0p5c0FPWEpp?=
 =?utf-8?B?TzNvWk9BazkrNnZGczZHbmMxTFhFaHlhOFhIcTVXVHFnOEREb0hZWEpJSktx?=
 =?utf-8?B?bGp6ZWtLUURxWXRDWDk1NmhiYnRiZnU4bVRsMmFVaHZhUmNMcmZ0WDhRSmpH?=
 =?utf-8?B?WGs5Q0pTV3hHRmowdGlzaExmeXBoTVZNNGtDcnFwSm1MbXRnTUpxNkVKK1hq?=
 =?utf-8?B?STV0NFh5eHRPaHJGQ2ZWM0dmYTRYMlFWZFlWZm1ydEZ3QldteitBcytXMFZs?=
 =?utf-8?B?WDNUckt3amZWVXZKNmNVMmFBais2aGVGeVdDTlVLUGVrbncxdzlBNmdoT0FC?=
 =?utf-8?B?V2I4NlM5Z2puVUQyRFRRMkhnOE1vVDVyaHhpYmM2WmQ3eXhxcmhOT1l2TDh3?=
 =?utf-8?B?UFFFMjhtSEQweW1RbGcvM3pnZXRvQ1luaWRYQkpQMXlEbXNDeWtjMjFheHRr?=
 =?utf-8?B?R2E2OUhvSmlvMUNUSTJNNWFXRG1CczB0aExkakcvcFRmaWorMVhKUDN6OUIx?=
 =?utf-8?B?NTR5TXpVRVhDUGxhZUdRN3JVREJlTVRrcm1RVnNBeXIzSEkvQS9VYjdHT2sw?=
 =?utf-8?B?V2QvcXEzcHpmQlBPVFpwTmRGRzhlbVVOcVdBNlovSnRlUUNFNUppUnl4VU9l?=
 =?utf-8?B?ZnVIR0hubnIwbDRad3NSM1M5Wkk5ekJ3YVRDRy96VnU3UnROMVNpeE1PMEJG?=
 =?utf-8?B?V3RBajl6VDY2YmMrcFd1RWtHYTNhN1hoZXJHUnZjVGFUS0tIU2xNU21ZMVla?=
 =?utf-8?B?L21UM29sSXRGZVpEMEo4eG9CYXhLSDM1a0cyRE51UFlPSkRVRFNKcHZCVGdN?=
 =?utf-8?B?L0NVampsSnhESlo2Q00ycGc3Rlk2TXgzalpBZGdwa2kzMDMxaHprQzJ0ek1v?=
 =?utf-8?B?UWQ2ZUJpcjBPQXVYL0FoYzZtMEtraUpBdFRZNWdhd3BQYUVJVzVmSStHelJK?=
 =?utf-8?B?STFBMndLQXNEWUNKVlJtU1Z0MlA3eG9Xd0Y1WmZyWmZIb0hVZ0N3TVJNZmlr?=
 =?utf-8?B?TkJZd3ZCQVJhdEloM05WNkNibXZtakRIVWRjQlVuOExRb3Q3ZnYwZFhQVEZF?=
 =?utf-8?B?bDlWTTg2OFFSc08rcTNDSm5XMEJZNVZNeWswNEdhWEUwZHJiRHhmb3VTZVpw?=
 =?utf-8?B?QmlLWENPNnFUZkxDUkI5b3RMd2UxNlpnaEFwdDNBcnJGNzZCbjI5TEloSk52?=
 =?utf-8?B?Y0NxajlVaVNTbUhna094UlplZGZQUm1EdWpvdUlDOWN4M0ZpeHBMMyt0eFNl?=
 =?utf-8?B?RHJ1VHIrK04yK01LejJmRVhwTFg0QklNV2VVTHo5aTNMbWNLR3RkZ1N1OWY2?=
 =?utf-8?Q?mBDMXtlB2pDHd?=
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-3e488.templateTenant
X-MS-Exchange-CrossTenant-Network-Message-Id: c5d20d24-eede-4ac1-b203-08df4f4f9cc9
X-MS-Exchange-CrossTenant-AuthSource: JH0PR01MB5779.apcprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 02:05:46.9573
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SG2PR01MB4313

On 2026/12/01 3:58, Artem Anisimov wrote:
> Hi Wei,
> 
> Thanks for the patch. 7.3.0 + the patch boots with IOMMU enabled in the VM config.
> 
> Dmesg reads:
> 
> [    0.057909] AMD-Vi: Using global IVHD EFR:0x400000000084, EFR2:0x0
> [    0.057961] AMD-Vi: SB IOAPIC source 0000:00:14.0, PCI class 0xffff
> [    0.275278] AMD-Vi: Extended features (0x400000000084, 0x0): X2APIC GA
> [    0.275282] AMD-Vi: Interrupt remapping enabled
> [    0.275282] AMD-Vi: X2APIC enabled
> 

OK. Thanks Artem for testing. This confirms the PCI class read at 00:14.0 returns
0xffff on your guest, and that the VM boots with interrupt remapping enabled when
we skip the class check.

I’ll send the fix patch.


> Best regards,
> Artem.
> 
> On 30/11/2026 17:35, Wei Wang wrote:
>> On 2026/11/29 5:15, Artem Anisimov wrote:
>>> Hi all,
>>>
>>> Since 7.3.0, my Debian VM on ESXi 7.0U3 gets stuck when booting. It can be fixed by disabling IOMMU in the VM's settings.
>>>
>>> I've tracked this down to commit 16f52863b2ec. I've built 7.3.0 with this commit reverted, and it boots fine both with IOMMU disabled and IOMMU enabled.
>>>
>>> My ESXi host has a Ryzen 3950x CPU. The dmesg is attached to the email. If you need any further data, please provide an instruction how to collect it.
>>>
>>> #regzbot introduced: 16f52863b2ec
>>>
>>
>>
>> Hi Artem,
>>
>> Thanks for tracking this down. I suspect the IVRS on ESXi lists the
>> IOAPIC under a source ID with no PCI function behind it.
>>
>> Could you apply the test patch below on top of plain 7.3.0, boot with
>> the IOMMU enabled in the VM settings, and send:
>>
>>    - whether it boots
>>    - the output of: dmesg | grep AMD-Vi
>>
>> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
>> index 69f38ca8ff87..1f3a16bf48cd 100644
>> --- a/drivers/iommu/amd/init.c
>> +++ b/drivers/iommu/amd/init.c
>> @@ -3211,6 +3211,16 @@ static bool __init check_sb_ioapic(int devid)
>>          val = read_pci_config_16(bus, PCI_SLOT(devfn), PCI_FUNC(devfn),
>>                                   PCI_CLASS_DEVICE);
>>
>> +       pr_info("SB IOAPIC source %04x:%02x:%02x.%u, PCI class %#06x\n",
>> +               devid >> 16, bus, PCI_SLOT(devfn), PCI_FUNC(devfn), val);
>> +       /*
>> +        * A virtual IOAPIC may use a source ID with no corresponding PCI
>> +        * function. Skip the PCI class check in guests and accept the source
>> +        * ID from IVRS.
>> +        */
>> +       if (boot_cpu_has(X86_FEATURE_HYPERVISOR))
>> +               return true;
>> +
>>          /*
>>           * The SB IOAPIC is integrated into the FCH (Southbridge), which is
>>           * exposed as an SMBus or ISA bridge in PCI config space.
> 

