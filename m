Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.95
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222566;
	b=R69xTkhdfbBsIGL3NAMPGSlvQEZBbDRYLmIhvRoLUvrvlgHR5isq8He3c+w+ScskR/4D
	 2WnysKRKaPthIT2t2XF6O0G9i/vTLIk5wVFSkXakxN9uDnuu8NF/ZO9akRLTlpvbYKVJ+
	 fNvjMmlC1f3EvlwDS+L2UBtB4r/aeZFp5i3L4NEDXBdlN716ltpSkonPfgXwxHEnXF8H2
	 liQeLJ3EtWgA6VadbKy33wqVzIehH8D9t+GvkectxEGGdEiV2+88NrWiaQl/gquRgGC3/
	 99YPoWh6MBVqZNzUvzFv34Y1o2S51R5tT7aVKreyM4kPN3uFq0zdu8z5GzQY3sB4AXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222566;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=lvGBGX+7prbRD1bPo2upRy0/wVuwzEWHaQQYS3E3XPo=;
	b=nG5mXKP63xu94QtInuyzLz9GlUiGaj2mwHked4lLYhuOuTQ5Fw2bpfcmKWOXiAFnS2LU
	 3QrKWAkcIkq8m2r4SCIWwTBedfI5c3pB6O2v+0nSv/Ya8MPI9W8tdmZv1RFTctKQcKY6u
	 x4oNroUqYSLH49G/s8mcheRDbpgv6NqjroqCjBT7Yyt7zpjQheADqGQOGk4D+EoSQyDs/
	 Xspz8V26vkxgbIt8QF4w46Jq302h1c97g3Zx4PZbqOdMCA0mMkFl8ToozD4+J8rYELo09
	 PKWoddk9esFPh0/D5sL+l6JUP7PUAu851xTeXBBqjaQgHvYWvRZkEHQ9ulxgzuRcvDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valinux.co.jp;
	spf=pass smtp.mailfrom=valinux.co.jp;
	dkim=pass header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=gqK5JiW0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.125.95
Received: from TYVP286CU001.outbound.protection.outlook.com (mail-japaneastazon11021095.outbound.protection.outlook.com [52.101.125.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ED3606A32E
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 14:42:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7ED3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valinux.co.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=valinux.co.jp header.i=@valinux.co.jp header.a=rsa-sha256 header.s=selector1 header.b=gqK5JiW0
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X3fLvK+rSPz7DFiC48leb5i0ZhjcoZZdeiKtu6I4jDf19m3uwc4+xEyueeHWo26a0pKJUgQL8grUtaPXBJaHwbVUbd8YY5oWzsNSdFSOUiz1yYb4HR3wmQrrRVoLJmPXvAsWK7RFxy03aY42p1Fd1N3z3HnwMQDzytGK/doNAOFu9NpqgpI3nt9TCSNZKvMEtDpuoBOneC/YjczqaRwuYWl/V5Qgg7VrNtRX37b/p9V9DpVU7olBb3/nWXTql+w/GO8Fhx5LTuSXR06sk2/4RlQa92fNi9c2wf+Xfz/5gUfSmxIzBTu98s/eQq8MD9Og7FPPRroGHoszuRSGX8a0Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lvGBGX+7prbRD1bPo2upRy0/wVuwzEWHaQQYS3E3XPo=;
 b=XbnN+4H1E8MnvhzCuDc2yX95COSEqm/ShVJbfrVuytnczEJFsq6BXPI+xXAXNalpEDiM7ovcooA0kZVcjOMwo+H7Nt2ZrZqihGeHJEARmXnqnDO0PGHNzYr5RoEQErAGLnDkvGZMu+CxkWsh0QZs6w+YMcFsKbZRn5WlesoTLUTEw5k8bYoUCrKzu+XxPqvsm9QeqLDZGfpYtg2/xnwXCf2z7S0kRrAv+MAWO9gUCz4NuwnVuOXNp4dFycaSZw/2p0P1pt3LIH0zgzIeN9NGgCjDKwFPqS06yCHdOf+XexZfVBG0/nUqB19WL/3UvwzzCCney/qS4xC7+dbwIyIaVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=valinux.co.jp; dmarc=pass action=none
 header.from=valinux.co.jp; dkim=pass header.d=valinux.co.jp; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=valinux.co.jp;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lvGBGX+7prbRD1bPo2upRy0/wVuwzEWHaQQYS3E3XPo=;
 b=gqK5JiW04h577YjDVZS44DrFZkCKyc6iODSSnkikATGdgC9dYugS6vrpjAVjy/OnvM1Kn4DVdHLyGS4xTPMQzycDNpf3LQlFxmQMivlpqsHV4FWaJufV4JkfrqVi5qayUbQY7dUSUGI+OIV7Yf8aagOihq44KGyQxrMd6mG1I2s=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=valinux.co.jp;
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM (2603:1096:405:325::11)
 by OSOP286MB7993.JPNP286.PROD.OUTLOOK.COM (2603:1096:604:477::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:42:40 +0000
Received: from TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9]) by TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 ([fe80::cce5:2aa8:53f9:dba9%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 14:42:40 +0000
Date: Wed, 2 Dec 2026 23:42:39 +0900
From: Koichiro Den <den@valinux.co.jp>
To: Robin Murphy <robin.murphy@arm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
	Magnus Damm <damm+renesas@opensource.se>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Lu Baolu <baolu.lu@linux.intel.com>, Geert Uytterhoeven <geert+renesas@glider.be>, 
	Marek Vasut <marek.vasut@mailbox.org>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	iommu@lists.linux.dev, linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled
 while in use
Message-ID: <axAq5U8sGCMvflzj@z790sl>
References: <20261105024910.1879230-1-den@valinux.co.jp>
 <aw_TgBABUBI3r-GE@z790sl>
 <6ffb6f55-c224-4c1f-941d-48b518a19c0b@arm.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6ffb6f55-c224-4c1f-941d-48b518a19c0b@arm.com>
X-ClientProxiedBy: TYCP286CA0096.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b4::12) To TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:405:325::11)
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
X-MS-TrafficTypeDiagnostic: TY7P286MB6866:EE_|OSOP286MB7993:EE_
X-MS-Office365-Filtering-Correlation-Id: e3f7dd1d-f5aa-4159-acb4-08df50828447
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|10070799003|5023799004|4143699003|6133799003|261009223027099003|22082099003|18002099003|56012099006|10067099003|261021121427099003|261021123027099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|261026135527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	buJwUDlDAcz0+THlR92w2R3HTLFbxhYXHoqBsPdYC/6sY9HB5pOX5zh1PBj5OUrSVj2D2nSqdSsfBF1LPoKWqQHpDcz5DKr+AnPwqV+Jz1Dc4qxIDWfs7Vlcj8zAHp49PUIrX1kRqhJr6nXRze1xx4Y36IsoRXcFvd3Bml74qRsNsfUwU4Vbxyg4EnEzsOurwzMwsQH4xb0NR4cKQMNnirs5WVqwCkaDi/WQbPDBxAuKOQPlufb3gRkQJcpC3ZgFkAEaTNkkugFwd1uhNBNHB4F/KLnbgmPvFqYxj1nlV06SOU1hgMv/0ok4ZFnrVKhpL4hMiDLnAkmBnFXt7x96wphMjPcvhr/MPbUFXR9utA2AOH7OUECe8ekhi/6nF+6Vdouz/B4TI+BjKmY42uhfR/QIGCi4heeij4rB7w5W9bEKb1OSB6WStqmbBvAWkzoZTiteqm7SHmCMANY+O7fUJQ3Pnr30EzVmTP/1fSTK2+u7P0NJ4qcxiMG5cjRrPBgB+zNZkZqYBQ4z15z08cmICavWsjgCRWk1jGN8KBHDo5SGEGb0pjV+5D8gHYNzNcOslRnNxgkCUI1o5ysh7rVduyFu73zVNIXg4gZCYFxCoBYyOZI0mr81DcInbHIsPmIe
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(10070799003)(5023799004)(4143699003)(6133799003)(261009223027099003)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026135527099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?9o9gX8sG7/Qh0nPjpe77hvGIpQu4M70ckRyHJgZ1ipcl5WkED8XdXIATArHb?=
 =?us-ascii?Q?XIXM4ZN8bsGSOujR2jqu1vvgLeDpMY4SgL1xJ77LVnuqeZW15eT2/2JMHrI0?=
 =?us-ascii?Q?UY+mwJkubEWEOhMi5ga8ubey/gzZYITlT4eAocG2efLwJlMsDC59zpVf9Igx?=
 =?us-ascii?Q?cSkJ8OZTSxwjMvua46wpFqhCXhh+3jkm0CZpJAp85wSMayvwbz8mU3FYAZ4U?=
 =?us-ascii?Q?jRFv/mpQGNc4dYwW/lEHicSOZEOSmuX+3/woLTrLTOlGTGnYYVs557BmDVQQ?=
 =?us-ascii?Q?TzaG/ePKtiEeTyniQj21FD4uVKxU45uoUh99blCg6FLVgjFuNwA6gnel/4EE?=
 =?us-ascii?Q?375V5qZqmMBWXGpBahleu/6HK7C1WJ5zLmwniTu7W61Rj7tqu8mIgcoComnW?=
 =?us-ascii?Q?KbUsOscsMqZNLl3LYMFI7TROReQYhd0r14eGNTjswkYXjjX4UH88qtvvOPo0?=
 =?us-ascii?Q?8gFGJCxp70lNiJmDQfSrtTIjFMmqEZzvLgE/pQs2uNUpzedzDKCUM7/t0SAb?=
 =?us-ascii?Q?jRLRDAisa4SuF6eZx/T0hF9AggymnUZ55kOM7m32bAOszPaQPcq6Skby9Y9P?=
 =?us-ascii?Q?5S0LIbEi6OeurNdvJnZNO54seQSMXp0nY3CITSpbNcjMmPRnCSNsclqt1h+V?=
 =?us-ascii?Q?lrW8mUPkzM63jMj3P7YZEpsPsWn8DZO83P0ANnoZmXKkaJyzojzZ85ktwm25?=
 =?us-ascii?Q?4FRwsSApD1DVfa0q9nQ10VMlr0XkEJ1MVjoDVyJlQQelSA0aC79PZwDEGXKz?=
 =?us-ascii?Q?F+O6YuQWcFlNNttzg6kxkhSHyEk/hdkJ14+Ztc5Rurf5rv95mEkOUXtnTEbt?=
 =?us-ascii?Q?+JgNeqwh3V5jKWzKsCzvwzDnnB467OqFdcpHf71DX4NLci6TDbFrKHvQFVJ2?=
 =?us-ascii?Q?EG6AV+lxFHm4LddXB54KspKaqyIu4XvWOfDYjo65yqQL8PuObq44XJlLu2hE?=
 =?us-ascii?Q?SUcP0SITjCjxtVbQlzV+6UxF8bzYKt5nmzVc1MqhUyNj6fk+Pid8980WLfyL?=
 =?us-ascii?Q?hXCdTKmgWRmM9b6tCi/zxi44TfRjD/63lNsU9NMrSkCNY7UyaBHDxq4L6iQ8?=
 =?us-ascii?Q?QVU9mPTjNhs6y2/TT88HzLoVp4SwS3CrwlNPo+Ua9EgfHdo1NASTVppQxvCL?=
 =?us-ascii?Q?QMxnWnbv1VyBgmH8n2GbxjyXWGoi31fdazb75AdCumFoBFgoV2W4NjrE4556?=
 =?us-ascii?Q?hcURLm7SFXjeUW1nDd4Q7mQYPJZYvPPMi7RIEXYblAnoiV2bQqSnpZjupLee?=
 =?us-ascii?Q?DNmm4YvCoZdkeWAtm10nodTFCH9lAgMzQXuVw2lL3pbv7pWaIByOqxkBEECJ?=
 =?us-ascii?Q?DHnpfQBOpEadSptGJrs6IVya5wEAEskhn87qxhgLF6iHA+nXUR04z8b4S9J3?=
 =?us-ascii?Q?ftJBlFFUn+i1bTwfMBRFPt8siEyr+L3fc3OR2fS8AqxYlch2utq4ECj/6Jq8?=
 =?us-ascii?Q?B0J16XjvqTeVshLwbTC5TZQD1+jFhPfwpAKT03OXXIMqNRacT+5exd+K7FZ0?=
 =?us-ascii?Q?bwvtZLbjQNOIwofRRn5uZVZ7ZEtxECENTXvWV3SsLDrg5/3fNNsiWqhEvPk0?=
 =?us-ascii?Q?wN4gDDXnVvBe4t9YDMw0i6R1ixrb+5lxeERhSnCQDQEDJJu2U+F0t+zW0KfT?=
 =?us-ascii?Q?ONlqWg0DxgMiUwK+pwC04KK4bKQZGMmchLC9zpc9TrvEu7u278rV/EWGUJpn?=
 =?us-ascii?Q?NiUnn1BLDZaEL6WFECEgd01ATQpLLrt91sKTvmdQgViPX2B4BZSZ4joK/JkE?=
 =?us-ascii?Q?sSnr9rV1exO6XA04ccZjULd+SOE9ywoMySysGZe8pd8pXEPgozei?=
X-OriginatorOrg: valinux.co.jp
X-MS-Exchange-CrossTenant-Network-Message-Id: e3f7dd1d-f5aa-4159-acb4-08df50828447
X-MS-Exchange-CrossTenant-AuthSource: TY7P286MB6866.JPNP286.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:42:40.6602
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 7a57bee8-f73d-4c5f-a4f7-d72c91c8c111
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xxAJx8UAs5+HF0puDwN4CQ885QGPZeLkjOuI9eUaT9iiuWDbMV+imZLf6ZnR4NO7tULZ8b4yBnNlf3v+PCkv2Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSOP286MB7993

On Wed, Dec 02, 2026 at 02:00:49PM +0000, Robin Murphy wrote:
> On 02/12/2026 1:24 pm, Koichiro Den wrote:
> > On Thu, Nov 05, 2026 at 11:49:08AM +0900, Koichiro Den wrote:
> > > Hi,
> > > 
> > > Removing one PCI function can disable the micro-TLB still used by other
> > > functions, causing their DMA to bypass the IOMMU. This series leaves
> > > shared micro-TLBs unchanged on device release and cleans them up when
> > > their domain's context is destroyed.
> > > 
> > > v2 was retested in the same manner as v1 (with the Linux PCI endpoint
> > > framework exposing two functions to an R-Car S4 Spider host, by removing
> > > an unused function that shares a micro-TLB with the remaining function.)
> > 
> > Hi Joerg, Robin,
> > 
> > If it looks fine, could you please queue this on renesas/ipmmu for 7.5-rc1?
> 
> Ah, indeed I had looked and thought "yeah, that looks pretty neat now", but
> it probably helps if I transmit that thought beyond the inside of my head...
> 
> Reviewed-by: Robin Murphy <robin.murphy@arm.com>

Thanks a lot for the quick response and review.
(I feel a bit awkward as it might look like I'm chasing people up, to be honest,
esp. in these hectic(?) days for maintainers, but I'm glad I did this time :)
thank you)

Best regards,
Koichiro

> 
> > 
> > Best regards,
> > Koichiro Den
> > 
> > > 
> > > Best regards,
> > > Koichiro Den
> > > ---
> > > v1->v2 changes:
> > >    - Move micro-TLB cleanup from device release to context destruction,
> > >      drop per-device reference counting. (Robin)
> > >    - Drop v1 patch 2, as it is no longer needed.
> > > 
> > > v1: https://lore.kernel.org/r/20261104162251.1749998-1-den@valinux.co.jp/
> > > 
> > > 
> > > Koichiro Den (2):
> > >    iommu/ipmmu-vmsa: Propagate errors from iommu_fwspec_add_ids()
> > >    iommu/ipmmu-vmsa: Keep shared micro-TLBs enabled while in use
> > > 
> > >   drivers/iommu/ipmmu-vmsa.c | 42 ++++++++++++++++----------------------
> > >   1 file changed, 18 insertions(+), 24 deletions(-)
> > > 
> > > 
> > > base-commit: 528280c12a26c9da2449c42c5ab4a5c4fe6dbb9c
> > > -- 
> > > 2.54.0
> > > 
> 
