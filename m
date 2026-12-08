Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828091;
	b=j9zECHXe5lfcQlo8i8PtpHMvscP103nsGZmlyeA+v9vcoqD/R/oCmipnVdGOEy7K29/W
	 W3GXhEVbzxKPD02YXC0TmKcN7cBUYLR6TWblM+YL6wkq78n1n5YUDaHtnOr+7Lqav3Jmk
	 quyzD+N/Vx4fIke5/DJ0t5d2FgTocRPkaxw6gGE+8PUuiLMNWi3oxKIlo2jBi3AcwTMw9
	 vN2HH5hNNRBkko5QcZao5n27e0Xs88vqSPAgtmr6Bcqr4a586kXWuENArLnxKhfs4b7rm
	 eEX164c+BT0646nG/PjoPQ69YYaJlM4SROVYV/ph7u7asCVtv3iCdqq0Szyiem58HCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828091;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=jRbDzT3VrCKSqZ4T51WvZY6ZoHr3zMnMHlzJ0wof4nk=;
	b=p2AGcJWUt3fbBYVEWBHXflWQMQCCIg5Kz5ZlKaNij5tnmKd4oKwlJYiJYXWRFm/t1npg
	 wBr2MlXKRhWBgZI7HhMheBNtoCsJorTelkYMMVOHnJH/9rkHXhjQUcoGslKqR/VVAs/pw
	 P8AVCG4fN9YJZY51zISX7y6rqsXrnuCXRu0uniUQZKdKIHcDVwcHtnklWx8mRzJpdtqRN
	 ltLmoL8PJ4V88OhoF0t9CtA0WJ5cPA+pn6if0rj9+1D8wmT1FgGCgpAwaLrAsYQTtJQGS
	 PTsil5E6f16iC4ZqCsOWt+3V276FVsylxx0hMSWieR/P71NF+Q4mDNILPklSdpEvkWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fJT645ZX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.56.23
Received: from BN1PR04CU002.outbound.protection.outlook.com (mail-eastus2azon11010023.outbound.protection.outlook.com [52.101.56.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3CDF606A6AA
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:54:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3CDF606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fJT645ZX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q9LyE70sn2vc9AOlvwlfIUdKElyGclgp37Dr4iziWixAjHZW8mh0aMf5nRcPHMb25oWKap/EIRL9oA9J0Mj+8pZi9htVvRujfBCM087I4CCU3/hZA2zNkOCC8nalbKmt+rL/+9wfbWcvm8OVJZIwFzTFKYioQzzp2daJgWomblzqkit0sRzhEa5GY4g0F2QN27duIx0lB+7plIzpKhF3C2lno7qtDil1kC7o6HRem7+KnBHqk/MUqhhVKOqD0UkT2r1LdkTm9zH6PrF9PpClHfxo3dA0aAOpNXR0sJnlfWh8d+O+qkeZNa6DcovFCgE9EnkLb7Oh/C/ieI7YbaMR+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jRbDzT3VrCKSqZ4T51WvZY6ZoHr3zMnMHlzJ0wof4nk=;
 b=TfjbKt5lZnPM3syAz527pDyXjsYHYJIt7nDScb6kjMYMzWyKZf3YdIMzoEWgUf5P/WnAaMsT5e4gRlDwPpjDkD407PjbbkfVXvi6jaXo+dkwT8mY+B+TuZ7qQ9uRGNKwhFZeUSCwvyG+GEm7sH/wZ2ayiHertY4Nw8DzNupP2h/9w5sT6bkL4M7Ezc2jFFQkjPj4uLLTXCjneHh3l+151ADxZBaLT6LQqKnh3bmBWsPuanvbyaxZYqgoyUaWCKDb8onYfnnby3LDAnIh9TTqCcQvuqnWbW6Kc7NWolsv37d+lBPx1K1AOFcDRtDeyizCDQFTw2NC6u2WlmWJmzTOIQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jRbDzT3VrCKSqZ4T51WvZY6ZoHr3zMnMHlzJ0wof4nk=;
 b=fJT645ZXcx+91slQ3xFJARbMWnTP5YWXzERYpAUsKLmPlZYOzRR+AmZ6Tv0yAH1dohsBECcLcjcv0X5+ryTijxT9YZHscY7y73v2lQxSjIsRcCJZGxqHlU0Si8HurcK+/a50NPHcofXxMGBOuZLIZED+1unzhbu164E8iteA5pvvK+XbwrwXyIPdFKineI0EZggwqGBHvSPxhdf/tkoFxLqcIWVQZ4oTop7x1pHJ20N9zucMc/fVeSNyOZlsx6tdKrheB8Zjk1kee3mKEO1SPgLOqV/xseDVN1mNV7lUiGB9TRJ9G2/n5xpslocmHyuMEYii5GK4P9Y6LvP8gkwonQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by CY8PR12MB7657.namprd12.prod.outlook.com
 (2603:10b6:930:9d::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:53:34 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:53:34 +0000
From: Jason Gunthorpe <jgg@nvidia.com>
To: Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
 Qihang <q.h.hack.winter@gmail.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Baolu Lu <baolu.lu@linux.intel.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 iommu@lists.linux.dev
In-Reply-To: <179559231210.4471.14931493215349444982@gmail.com>
References: <179559231210.4471.14931493215349444982@gmail.com>
Subject: Re: [PATCH] iommufd: Validate hw_queue dependency against
 concurrent destroy
Message-Id: <179675998486.1108066.10701411299559984927.b4-ty@b4>
Date: Tue, 08 Dec 2026 15:59:44 -0400
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-ClientProxiedBy: YT4P288CA0056.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:b01:d2::13) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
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
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|CY8PR12MB7657:EE_
X-MS-Office365-Filtering-Correlation-Id: 14fdeb0f-d7c2-4e23-9c9b-08df560432a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|18002099003|22082099003|261026140227099003|261022105027099003|261028144727099003|10067099003|56012099006|261009223027099003;
X-Microsoft-Antispam-Message-Info:
	NQu1didLR2hPNkx8xxV34fxA9ZFeR8y2pAR3f/pxhittj9mcsVZGsagLXODCjDwwc9ORE9LsPofHo2zlbCpf8PulJAe+c8qOd2cCxXoXoeP36E1OekQwpuyd0VCUR7LWrlciTCzAktrI7Bv7IcH41Iar/rFqkLyGkias9bKIF5mMVK5rIAZfioL6Ae1+LooEp3+jE7m0Go6TyKxMBL7oJ/XZwj7Psy7Jqw6SSUnLNn1vjC8Xm2+ZYpsrgpp59aIhMvv/kqgIoCe5krwknbPAM4fV2T9+pxjKvvGD62/1eK7yIXbBdByzzAGV3H3LWjLfKnREm3JMMJz2czejME2y2lzORGly8r6yRx9kdQePnn619zDWF9Zs9msC8ccbkycGfV6FqJti/5y6O++gL3J/iCQiomfe2a8MdLiX8wDLIBwdzeRd8uJEZWhCp+LkzjdnPrvlK3eWcFatzIaKSHyY8xRKyXJgNv7oEv/rFn5ir3kj4kqxQU8O5+mB1ItU0BOW5XguHWt5ype/bVP/R1WQH85RYpn/V3KocRNlbkzhldfHjdFDS7299aRYvRioT9mNYaYNFixQjMMBG51P7AiKlupkmWh6wgI8BymScGoLdKiX7Wxrzok8+HUc/MWOqlXZ2M2i+AyPNtiKxQpRQXIHcQM0biYGkJQvQ8LFHLtjI5k=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003)(56012099006)(261009223027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WjNxMVhhbnJkdTZXY2FvM3poYlRMVHlwWlBXS2NXSUp0d0VWZ2l1Lzd1R01t?=
 =?utf-8?B?NWR4YXBVSjV0eGRyajlYOWplVlJZUHNvcW01RzJYOFZ6bXZTNy9lRTNaRmFF?=
 =?utf-8?B?WjNaTHZFbzMwNGtXY1RsMkdmRlY0ZWEzOTJpVHRDemR5Z29PY05SbTVRTlVV?=
 =?utf-8?B?V3ZQMnFzZExoMDlNcGZzVytCSit4YXRvdmw4S1p0dHhWV0Nzay80dDhoQ1dz?=
 =?utf-8?B?eExMQlB4dWZ2bnJnWjhMa1RKeW9DeG5Rb0NwcnYrSVFyakJjT0pKdWhRS2l6?=
 =?utf-8?B?QjJUdUZ3b1RKMkdjTkdOZmV4M1U2dElyZ25EeEVicXV4MWR2VTVmZnN5Nmhy?=
 =?utf-8?B?S1Vta04vVVJhWEJvM0kyQkdPVU5jYXUvZGpyWFVvQkdKWTFOcUtEUCtDUUEy?=
 =?utf-8?B?Uk9zMjE4QU5tbmoxaHc5ekREemNxdGVGVFlSL0RPblA3ZU5EWmlqTlVEVUV1?=
 =?utf-8?B?WEZrbitsdC8wNWxmTzE4bHhpT1ByalliWHNIV3V1a0FSUmtUV2xvWFZTYzU4?=
 =?utf-8?B?QTNFR0svZ2FQTEN6VWhLVGZpN0JsZ2JjZGorbTdURlZkTE45WGdENDFteEF3?=
 =?utf-8?B?YUNSTzV1c2pULzI0VjZFdnhVbHVvWVdKVXBnZE5JeUpRR0d6UGxQUU10T0RH?=
 =?utf-8?B?Ylo1NXZweDg0d3dsMXdQYWZBekJBOFZzWTFJTWJRUzd6OGdZVFJyOWRMRlRW?=
 =?utf-8?B?UTNWYW5RNi9za2hJNkhxY2hFWGdZWE9ySGJRZnZmUUJPbU8zVzM5TjJ2UEFF?=
 =?utf-8?B?UzVDSUN1Q1NtZVpqc291SGtXNzVLY2g5SXpER2hMUWNyb2tWem9sNEVVZmJ2?=
 =?utf-8?B?Q0JLT052Wkp1ZTZHbkZMVEpsUlBOY3JNb0xZcTljcjFkMGRXdmRadmtWZmtp?=
 =?utf-8?B?R1lwNmNiTGdOSGtlaEM0TVk3VlBsckxzN25UNkV4TlY2OEMzeGRQbWxMUTlR?=
 =?utf-8?B?VGQ2S1pxRHZseUhzb21EZ0l2KzdvQlM3YkV4UlREKzJiTjh2aENyUmtBSEtI?=
 =?utf-8?B?dE8vYlI5Q00vYm1KTTJQZlFWeWkvREZtVStjbkp1eWFoTlVzMjdYb09ZNVV6?=
 =?utf-8?B?WnlFTHMrb09xK2FqQWd3UnAvZitIN0VzeW1xSlQ4c2JXRnZqazRDOCtiSGQ2?=
 =?utf-8?B?dmJQMXR4RSt6a3p5ZVhhdFNHQ3R3V01ocXFZakdGbHhXM2s4VHAwOXJlbnJ0?=
 =?utf-8?B?dmRNQU9wZlZzenBGRzdSdlgrOXExQzJSMEhUVlVmQjJSUDVJTWlJaWhZV1FD?=
 =?utf-8?B?Ri84a3FOWXByRE15YzdTbW5wU0RzNTVrK08zc3JXTlBENktjK3dPNFVzbU9P?=
 =?utf-8?B?Ym9lZUJPZmhVam1zYjM3N1ptcjNXV29ZY0Jza094ZXRkSjNwcytWRncyS1BF?=
 =?utf-8?B?TFVwNnNBTXYveW9qSWMxNXpLSWVMNVdlb08zb3JyTUh0aUMvNUdHa0JKdkZR?=
 =?utf-8?B?V3QybEYyUm5DRzhib2FHdjRiOWR6dXQxMDJJandkTFhqQWpPdFhtaGc3MlBP?=
 =?utf-8?B?VUg3dWFNVHhCTU1aeFl5UnV4bFlhcGM2b0plcXFEeEpQRlI3UEEvZ1hkdElx?=
 =?utf-8?B?VFg2dVlGK0pPWVZRT3gyRldaMnNtK0craFRvZlI0UXk5REZrVHRXdGNIdDVq?=
 =?utf-8?B?bXA4dUZIVTdDQ2lwcS9rN3B2QldwYVhQYVFhY2VrbWJMeFJOdHJaVy9hYzdj?=
 =?utf-8?B?SG1vYi9RbW9CMGNwR3VJVFI2U1FDamw1bTF4alpqTE52YSs3b0Zya3ZVaFdX?=
 =?utf-8?B?Z0dnYkw5dE1JSEtSMDgreXp3WHcxa0ZBcVUxVjBzTFd4ZHJRSjU4ZkdQRlIy?=
 =?utf-8?B?Z1RxaGVWYmF2ZUFYT0tLTVdqN0NDOHVrYjBtSkh4NGZEcUxGbG1MQVhzM3pB?=
 =?utf-8?B?Smx2ZEw4OGtHaXBiOTBGY1dmL2tDL01LeDFmcjNSK3NwcGhvREh1QXB1V3Fa?=
 =?utf-8?B?S1VIRlIwN2Faek9wYllid1J6N2dYZnd1TlBSZEtJSldVSEt4WEFZWTZ3OXhC?=
 =?utf-8?B?Nll0Nk5hbm1MelcwM3RyWmJySXdyOTlZSW9YOEo4VldYU21kZnVyVTJvNE1n?=
 =?utf-8?B?OE1ZUzd3OXdxOXhrNWV5MWlxVThaS28rZExOcXJkVFBIUFRDL3RtVFVySnRl?=
 =?utf-8?B?UGxMSC93S0I1SFIzZTBmVEY0MnBqV1gyWjJxUU1IU0U2STJIVGt0WGNhNTZF?=
 =?utf-8?B?SnIyN1E1RHpwSGZwSXBQV2JWTFBJQ3BsakNFRW9OeDRnVHNTNVdLMGIyMjBE?=
 =?utf-8?B?TWhoWXpIeWIrWG5tV0E5QURnMDRrNERvaDZ1dGtVUFFVdXc5NEtUeUlXNkZG?=
 =?utf-8?Q?M22bCuPxS53vOFPXFb?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14fdeb0f-d7c2-4e23-9c9b-08df560432a6
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:53:34.0767
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ddM8YnTDeZFHWWXkOsilWjhgrdx/hVkX++qT9WfbaWLsAn57bT2KJMZX7uftC762
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB7657


On Tue, 24 Nov 2026 17:03:22 +0800, Qihang wrote:
> iommufd: Validate hw_queue dependency against concurrent destroy

Applied, thanks!

[1/1] iommufd: Validate hw_queue dependency against concurrent destroy
      https://git.kernel.org/pub/scm/linux/kernel/git/jgg/iommufd.git/commit/?id=114ea395d96b6c524c48c32045a470b42c1d81b1

Best regards,
-- 
Jason

