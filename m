Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.67
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796107449;
	b=meU38GsHLJR7MM73qwIBpAW+Xn7vMp1TlkWPuhO7/KdXfiEo4IDGA7G+LyMuErYAue7V
	 2Bam4U+UwqWcSBQvQNwpHwEpZ8xRr3YuehQ2azRK3BeyyB2qYjRKrXn4rt4nUwGNErgqE
	 qQGQJKWS9DiJ0Zc0yyftrmQP/qZgun0XiIqatekHvxgej7V2T4ZAwUE5j7+XuwCogyhfk
	 zeEFCYcrHcHugDWCVZad62kJ0kBTn4bULLC8760BOCFOZPja2D9GJN+Crc6SeG1Xcn11k
	 xJDOoQhyl/h3u9+z7MBmAZqoEQ2rUKHeXEPyfrw2U3CppLXxqIWRiuHn2w9Ajuj8KTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107449;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=4qZiaBODo0exiska8FPQ6hgqEBXE5xcBByvBFC2Qdbo=;
	b=oDujsb0J66r4hBS540GNj4JaWJf+NNvPCcCg/uYIKjjlSV2Zx3oaeGxY0rnVlQIi+Avy
	 nMMtStWlRGBsYWN2t2jSrVbI5xqyRJ4EvwRtsL11dlW7V3gGiwuDyllOU4YbX4EcB4uyj
	 hUg2+PUz7jp1chE6fcGtCtJAaRAbhLWokKqPnJVT0ox8CKz+la2jKZUAPpHonMUHUz8TO
	 YodWr9KKDSWEYJIK653Vv1rHmAQvMxjHXvVX27V1oDksGKZCgBUIJqpxB7/xqHq37AZOu
	 X6+H+g10eMc8tOxgmEa72+yrWFymuxjpVBdk1ODKOZoNXGvDBPm+u0Dh1avieNorNJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jd7pQm9E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.67
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010067.outbound.protection.outlook.com [52.101.56.67])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260E5606A31A;
	Tue,  1 Dec 2026 06:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 260E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=jd7pQm9E
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VIhVEcFkM/rp364pnn8eVLxwXRj0ZdWA+0nKd802Tj4psjSEpQNOL72YOW/LCkqRNGnhbmWmdFUQNZ5Qm4C9aqzE73+3REPyUd/7Js8+k/TagLnn7K+1uV2EJGZpgEgGeTX+tUJaGCtmoTBwOKMsCSnb8yjVb9uSyhpN5Q05VAVRa7ju5IQPBPz6Ps+YgFI6xpxlSTfRYKfnUqSSIp9EdLCNkmX1eyAZsjxotYUiT0IHCQGEhwh5TDrU+zOXXjMj2lP96SBcImFAvYZo0Xo+7+AN+jXkkmxYso1+uAOqEhBdhyKYhaQyiTvwRtzWTestCDDr6+EJaPvxUwnjAT6FtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4qZiaBODo0exiska8FPQ6hgqEBXE5xcBByvBFC2Qdbo=;
 b=zQBUjwfq7z62QKCHIKln3yb+F9U4LdAy25dJILVMqRfbr4CCUeuR+FmfSUi5Syn4RY7xQ+LXVhjb5GshuNG0V48HPpt6yZSg8epYCJRiDqG7Wt258F+M3PT4HP6SfOZ+WFepDsbCff/1xLqMAcpZx0d2EPHO9F7qbg3aivBHrO9vJ8cqwV8yG3sKlTBoOfL/4AJ5UBmB2y5unC4ilKpOzX9VdB5lkrMtjflofVlC9d53k+Y0bDaTZPUk3BAulEsSaHKNIeFjm60gLafpVedL//LlACh6pGBvLj30xyaIGZ2ImJdWxC/QTx8hgF6tMbE+TdV6NYEaTtVM5t42m0F3PA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4qZiaBODo0exiska8FPQ6hgqEBXE5xcBByvBFC2Qdbo=;
 b=jd7pQm9EJnk0/D8nOmT61iU813n/uHLLJ72uRuQtiNIhppvn7K8VUwM7ckOt4WsIJKoNajMTJ9elymSUm1bmewFdxP/dOBXeCNzTFrjSPLXi/YP6uyWxWHitNzJMZheN+FTz9vIKzMozhStDATj2kl4+f6c8lFNg2qlMzyWlWzY=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by IA1PR12MB9465.namprd12.prod.outlook.com (2603:10b6:208:593::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 06:44:05 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%5]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 06:44:05 +0000
Message-ID: <ef59dbb7-5de3-46ff-be92-c76904171ff2@amd.com>
Date: Tue, 1 Dec 2026 12:13:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Commit 16f52863b2ec broke the IOAPIC check in ESXi
 guests
To: Wei Wang <wei.w.wang@hotmail.com>,
 Artem Anisimov <artem.anisimov.255@gmail.com>, regressions@lists.linux.dev,
 "iommu@lists.linux.dev" <iommu@lists.linux.dev>
Cc: joerg.roedel@amd.com
References: <d5646630-9f56-4b29-b0e5-56f5052f9f75@gmail.com>
 <TY0PR01MB57633CCFDFBB06DAB5B9DFB4DC4E2@TY0PR01MB5763.apcprd01.prod.exchangelabs.com>
 <9e670a11-7068-44a8-aaeb-d1b71559a766@gmail.com>
 <JH0PR01MB5779412F0C7B6D02B65DDD69DC4D2@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <JH0PR01MB5779412F0C7B6D02B65DDD69DC4D2@JH0PR01MB5779.apcprd01.prod.exchangelabs.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0072.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::19) To BL4PR12MB9505.namprd12.prod.outlook.com
 (2603:10b6:208:591::16)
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|IA1PR12MB9465:EE_
X-MS-Office365-Filtering-Correlation-Id: 3fea6a4c-0cf0-4077-4de6-08df4f767e40
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|56012099006|11063799006|261026140227099003|261022105027099003|261028144727099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	/hI2NLONhQimxNRSPRWeUxCrc8Tleb7C705GRPZoXuKZl2gQ0COLMrG+ZRhYUoZHCNag59kJkAv9ZSN3omblj7J5uYnyNZG/pQzfW3lW1Aha06F5y1VOTlN/W/yd0VvTkT8XdQFsNpLm8HWZc4oP0W04QM+4hzFYqwIatcvKpDUUh30mhGrwxgS5gzM3xg9xTvyyyGlddEbbXfOxsvHbkCSKc0tAJwQ9Krgy1T2RPiF54JIkzWcscpJDkFHWCRM9u1T2cFaKXRgncqnCDWpg/6P9rcFeheXiaQasOXBIMjFuz920skmyUMq99aGlRAySrMdB5uwzFr02CkkRFknNsAbHLiH4MQBBnnAZxkooGXMgjRH9/4KpzI33B2kjYnWyqIOGOfkusdnkB2w2BN6bO+1kiZhJaRT8EWCITY1kvZxoaaYuuVAH28IdmnRMC0oDrgD/4bMx2bvVGphSP4Y56BrM/tjuxCntSqJqCOhQLyx9bICURQ+KAat4MbirnPMia19rhPLRaWbBaERJokR+eDfNqQLIRRWbNzXr1vBpTxMdMmhmURD8yJnhtSG4wyk8diX9qPFMv9KyzyHxaUdjGNaKLT8KWlbaHb5w8eBxH3jGKbXpd5fGOCZV6X8voeHkQcbvo8MjvqbE6NxIkAa9DRyTIBN9hyvN8ztpcgCni44=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(56012099006)(11063799006)(261026140227099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?bW16ZFFRcmFPQTlWT2t3SDEwaFoySlZTQkErVjJaT2FWMnJ3TjRsTUZGMUdn?=
 =?utf-8?B?ZSs1U1NpZGFraUFQcVNyTFd2SFRtUUhVT2ROOWFSaFRoWGNvL1M0eFhmb1Fa?=
 =?utf-8?B?V1hMcnk5SmRmaWVoSGwrUklDNW4yU01VYWxNd1dGNzV6ZTVBT01Ic3ZUS1Bu?=
 =?utf-8?B?WHBXMVJmYWVyR3VYdFZYZ0JXa1BVZlJ4VjRiWHJvbTdsYWRKZytVa0dsbE1w?=
 =?utf-8?B?cy9DQ2RxdVp4cklKY1RVajUyY2hUbGo1ejJENTFCY3RDem0wQTNrY1BCbjJn?=
 =?utf-8?B?bUUwdlBFd2UvQy9FUHdtZ1hBYVcxNEo5Z1pneW9ybXVRNVM0YWhWcU5ieGk5?=
 =?utf-8?B?OWNBaWxQbW1wSW16Nk90L1Fhem5rT3h1TjlVdGs0YnBOOTU0TU8vSGptaDBq?=
 =?utf-8?B?dE9sWFA0cXpwNHo0TGMwWGJkcTFMbnhvR21KbzlTTDBtOFUrakFiN1pJczhj?=
 =?utf-8?B?aFJxVmZFcFptTGdlYVI2bTVlT0p2R3BLQ1pmOXpGVUM3VUZ0OG9VblNBZjNo?=
 =?utf-8?B?WGtNWEUrakROUHcyQnpDVEFaTWNEdDZhZ2NGcitpaXRneEtvb1RPUVZWRm5P?=
 =?utf-8?B?eVRlZ0dWWHBEMjZvV2VyKzBLQmtlbHhKeGY4ZmFqaXZodllxNE5BQnJUdTVt?=
 =?utf-8?B?TlJzaG9WNVoraDZZb2VpZG1LdDl0UTZVRHRLYXB1NWZzT0JoYWwrMjJXaWJp?=
 =?utf-8?B?SVZ5QlNydXQ3cFNweDRtdjdsOUswRi9ZV2o4bVBmeERSdEpWc0c3SFIzWTVJ?=
 =?utf-8?B?eTd1Vk5KZ3M4WW93VWdkYmMvbStvcURndnhGZHJzUXJmMzNvaDJ5cDNwV3Np?=
 =?utf-8?B?WTRha3JDaGxHNTlSLzJGNE1XQi9WOXFzWUU1dVRSekV5UmMrcFB5Wk9qTmxq?=
 =?utf-8?B?NXJILzBPRSt3RnhRSFBnNVlnYVB3MURFUnZBVmF4VFcwTmppOE5PS0J2Tnla?=
 =?utf-8?B?UzdkNE5vVkVRZmJvNE0wZ0pwRVcreStlK2F6SnJ2eUp0Ny9sQTBGcWkrSThM?=
 =?utf-8?B?T0tDWnFqdEtmSjlibzUvT1BXYXFlUmt3SVA4VXdiUE5NOGVVTDRaMTRaWEdK?=
 =?utf-8?B?bDlWeEFBVjJad2RMRlphanlSTDBXNzNwM2RoVWlvc3dQazc5QitYMUtVV0VD?=
 =?utf-8?B?NTV4MlJ5b0tTZXZudWh3NE5hSE0vSWsvaWw3dVRXQS9kazExeXAwRFZRMHIv?=
 =?utf-8?B?MU9YeWRyWldyT0RGNnk0dkxZT29kQ1JOL3d5c21qVkxjSmM4L25kSlFySTZP?=
 =?utf-8?B?SjMwd3ZEOTZkeitrREtraURCdnlvRW1DMmt2L1ZHSWNXN2lhTUtRSXpxVU9J?=
 =?utf-8?B?SWFWdlljaFhaT1hxVzQ4ekNhR2FQanRveW1VOWxHTnpwc21hbkk0cWtGZ3JV?=
 =?utf-8?B?eTA1TUducUdHdGd6OWNoYlFINTVCdGQ3SlB2SGVma0pWSnRyRXFUZTUrbFZK?=
 =?utf-8?B?d3hJZndSTEhRaFBUU2FJdzB2QThXdGhacVlPbDVURzMrMW5ZOHFsa1h3Nndj?=
 =?utf-8?B?VGd6eEhMTTFUTVVWN1FPR3VYWklwbzdTWVhaNWcvZms3Sk5KNi9qNFg0MkZN?=
 =?utf-8?B?cXBabUpZeTlhTnNweGdQS0pvYW1JdVJNdzV2ZS9ENVBDSHBCYjNCaGZ5WUpY?=
 =?utf-8?B?UkR3UCtKY1huYk1acjhrRmY1elgrQ2F2MnVXZkpoSHRCMUp4R3prc2lRLzFk?=
 =?utf-8?B?MTNyb1lUV1Z4U2VKbCtGbkVBNjNBNnZVbnZacE9XWkZ0aC9aTHY5aUg4dlIz?=
 =?utf-8?B?R3d4WE9TRjB0WkhsVXg0THVuaTFzWk95VTRLR2hobDhSWFNPd2lVNldxVlJZ?=
 =?utf-8?B?U0JndlhqeDJmZ000MVhBcWNHNHFuL2hGSVpjdXJabUR1Sit6WEtvREZQZzB4?=
 =?utf-8?B?RWVyY2hEYmpYZXNKNTUvWjdIU0l2UDczK2tUaTVEcE5tbGw5R2R6UWVQL21m?=
 =?utf-8?B?M3RBSDlwYTNGdGJtVHZjUGhBYWJOQTlyb3dxWFVzNDQwTStWekZvUnNZUk5p?=
 =?utf-8?B?TnVrU1NON1A4WXB1Y3VnM0xkZ25LeEdLWk9OckF2NDlFSkpvM2FjaDQ1ckNh?=
 =?utf-8?B?V1dHQ0cwd0xNM05pQkZxdVdLNWVXU3NjS0plNXNGV0E3UmpUYXl2cnA3VnJO?=
 =?utf-8?B?cFRyd3RveEVRTFY4RHNqaFZKMG9iYXhsMEhoS1B3Q2Y2YjhSU3ZCUVFLa253?=
 =?utf-8?B?bEhkKzdMYUtiQUlFOTR5QnM0cDh0azF2MThNbmxvWFAyWkh5aEZZZ0FFdnlw?=
 =?utf-8?B?bi9LUlF5SlczWUtPdFVmVU1XUk45bDh2RmxCOUZYVVlaOFRQNDBON2k5Z3F4?=
 =?utf-8?B?eXdydVJFTXptOXgxUXRrSTZVcjcveC9hN0NQQ1kzcC9Halp0bG5Pdz09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3fea6a4c-0cf0-4077-4de6-08df4f767e40
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 06:44:05.3691
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 27Y8JjhQWOskyAnCrxUQcgH/F3FCR1OJ0dInRHJ+MW4fNB1f0D18Ltry+4G/c++DzyBhpNKt78yMMlQoX8+Ohg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB9465



On 12/1/2026 7:35 AM, Wei Wang wrote:
> On 2026/12/01 3:58, Artem Anisimov wrote:
>> Hi Wei,
>>
>> Thanks for the patch. 7.3.0 + the patch boots with IOMMU enabled in the VM
>> config.
>>
>> Dmesg reads:
>>
>> [    0.057909] AMD-Vi: Using global IVHD EFR:0x400000000084, EFR2:0x0
>> [    0.057961] AMD-Vi: SB IOAPIC source 0000:00:14.0, PCI class 0xffff
>> [    0.275278] AMD-Vi: Extended features (0x400000000084, 0x0): X2APIC GA
>> [    0.275282] AMD-Vi: Interrupt remapping enabled
>> [    0.275282] AMD-Vi: X2APIC enabled
>>
> 
> OK. Thanks Artem for testing. This confirms the PCI class read at 00:14.0 returns
> 0xffff on your guest, and that the VM boots with interrupt remapping enabled when
> we skip the class check.
> 
> I’ll send the fix patch.


Thanks Wei and Artem. This works w/ qemu as well. Please send proper fix.


-Vasant

