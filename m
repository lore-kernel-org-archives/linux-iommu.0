Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681669;
	b=2swhXA4eZQdqNE4JQdh1X0B8y76L8DuHpCHa26dmYbTIb2GPcWjgZMKnMszTh9dG2piI
	 SiftMwiEH42GKclujxhlw37AswtTLbwhk4PARMFGliPfMLK9dKCMsuFNkiwjmNoh+voU9
	 5wWRbaVMCpymhY+S0GBNuc590VmhriLDzQ1HmBJIMuHSv4juPJdRRiIc+njkHARA4kBDD
	 ux4VX0L2ufyZqSKIyEPszvaEEscJbPExpntQzqp/aJ73F+UzHZJiSU8dC/q4+fXNxhFeK
	 c1/N/wQfN1s97e7UZAM5Atvn4Bf+vQ09n3q9Bdhau90RI6FXMIjxKVFFJ/Tcxeqw7Jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:Message-ID:Date:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info;
	bh=WHbUfTXCwfOIFIlpRCHUdfDsYhBrh1Ithx2luHdxa3o=;
	b=mkNjdk6GzPFW0oAraYF+hYBoYfKEtlp4PaiBr7FF30pAGnYMXbWtXP9jstDzzebR/PnK
	 ffW/R0u4mprOyS3h9pqKbuUn2qugXhJP6Fp+oPaSIZ4b8CeQZU8+ntmKhaVxxbxLpfIyi
	 co87MH8zQ6oqtVaCfTR8ggSs/Vs7Dfcsa5ecyJbXJ+9g/DeujFg/Cq2R7dVzJugCtfshA
	 qi6o17kjOUZR5P+0bcLzbN8eXcg2+T9m9rRQXd7qmE4rLw0wZZLTYJ54u+/ilEJ6bAgLs
	 af7dtQ7pkmsuf4AnhAvZdiwnGyJxcbi2KfaiwxbkHfBtjkhdvJbHDHwBe4wJ8iDCz2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=nDpj41vs;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CuoB8mt8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2117E606A32D
	for <iommu@lists.linux.dev>; Mon,  7 Dec 2026 22:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2117E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=nDpj41vs;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CuoB8mt8
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7J77TQ1670983;
	Mon, 7 Dec 2026 22:13:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=WHbUfTXCwfOIFIlpRCHUdfDsYhBrh1Ithx2luHdxa3o=; b=
	nDpj41vs9EqcftHMSRR1iBwO920Hs0MeTSFgPoIsa8d9v6b5wekQC9hr8sE9jkRl
	RxV3iXrJFSxBDZIT7e4+6u688DamGvBEIAEB3XxFBQ40SWDajIziCLMpkjvNaY90
	lMtdHMmfcMj8Nor6EAyuwGPm+rdvvlWmfji6Dvo6YSCeg9q+FMFSZicDTOMxapGT
	oVJ5O/tc9zTrd11HcBXa5QahOvBN80CqZyAMqNR1ZFPr+16ipV75f7pUD6t3ca1f
	71ITMx3SenrTpioDlJFVPRpJMrXVL5zDhicwH0zKGJ5w+b9P3Fbz29VRWsr7eZeg
	Q48kye3fv1cpcJ6JGY+e9g==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc91abpjb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Mon, 07 Dec 2026 22:13:50 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7KJff02656686;
	Mon, 7 Dec 2026 22:13:49 GMT
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11010023.outbound.protection.outlook.com [52.101.46.23])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4je3r5k5ur-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Mon, 07 Dec 2026 22:13:49 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EgS7UAXLQ3aF0TH8DXc9+eXwUsrVg+4NNt8m7LzMV34MzNQ628qpXm1C1XLb15XMSnCXXRYWbQYp1mfCSvmRVSKcjgbuCqvjZmIffT8ONGgENPnenOsm2py27UM4hzqOIYZDtYt6ZR+ZpETCJzQuTTnji0BFVBdGeHSccU20sH+D7ykbxVzIw5W3PrJf1AtxycDn6DJIU88Xo4pBGqfw3W0DCWtSmahmzXvDpbuceSy/n6GwKL10qUHK5dabAPOdOApx1krvD/4pe5cNYRJ2vPzL/WoN/zm0e0yPmuqI6yr7XiG0ZXgFG62TfAIlbOx/QObDcI2Q5pUXyogOQe3A0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WHbUfTXCwfOIFIlpRCHUdfDsYhBrh1Ithx2luHdxa3o=;
 b=YUVHccLq250uKdt2q9AyVEZCIxus8pbzfamDeED7BLkZJLWHAjPvwoZ4MToXVW862MtDk3FPURc4EBlJEughpdkHCF/+VdKT/9H9Qky49vsJC5uJOhKvYqdtl+c0eYExTxujEUghHsk16VCdthgoz2j47/+4dZohhy7I34NojsJLQ3bBJ0q3mBiuQafmfHykS1EPmMqtuk2hMlCYXir+M2NbQcDr0XR1Q7tXLaP3csbwCOLGP+wAOB/05vISuYgIwQLXS8mbO7FXNdW5jYraUsGTodJ8N7IJWAgDG2UY47/2ErV9rtygMpymHFMoesx+9/sGoAA0LWz58L2F5jGO+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=WHbUfTXCwfOIFIlpRCHUdfDsYhBrh1Ithx2luHdxa3o=;
 b=CuoB8mt8b0tfSj/WeGsMUC//w0uuwTfQrzJCAFFpNpqVE9c4kxCR5mF6qINMemVHZfOxx1ToLUu8cdmAjPxDDMjW3fpSw950RdmUAB44NCT1Xiz/J/4EeEHa/v9abkT7pmd03TP6HpwJrNPFsr2tFqXvyyfKHh5bH/xuinjB0/4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SA1PR10MB5510.namprd10.prod.outlook.com (2603:10b6:806:1e5::6)
 by IA3PR10MB8251.namprd10.prod.outlook.com (2603:10b6:208:570::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 22:13:42 +0000
Received: from SA1PR10MB5510.namprd10.prod.outlook.com
 ([fe80::a9a8:cb4:1056:5d96]) by SA1PR10MB5510.namprd10.prod.outlook.com
 ([fe80::a9a8:cb4:1056:5d96%5]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 22:13:42 +0000
Message-ID: <909fc945-2114-47df-bd99-49469ffa035b@oracle.com>
Date: Mon, 7 Dec 2026 14:13:40 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 04/18] iommupt: Implement preserve/unpreserve/restore
 callbacks
To: Samiullah Khawaja <skhawaja@google.com>
Cc: David Woodhouse <dwmw2@infradead.org>, Jason Gunthorpe <jgg@ziepe.ca>,
        Lu Baolu <baolu.lu@linux.intel.com>, Will Deacon <will@kernel.org>,
        Joerg Roedel <joro@8bytes.org>, Ankit Soni <Ankit.Soni@amd.com>,
        Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>,
        Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        kvm@vger.kernel.org, Pratyush Yadav <pratyush@kernel.org>,
        Pasha Tatashin <pasha.tatashin@soleen.com>,
        David Matlack <dmatlack@google.com>,
        Andrew Morton <akpm@linux-foundation.org>,
        Pranjal Shrivastava <praan@google.com>,
        Vipin Sharma <vipinsh@google.com>, Nicolin Chen <nicolinc@nvidia.com>,
        John Starks <dev@jstarks.net>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-5-skhawaja@google.com>
 <7bbf2c5f-b938-4ab7-ac9b-2d2e8726488f@oracle.com>
 <axCRQUmx4Y1_g88s@google.com>
Content-Language: en-US
From: Dongli Zhang <dongli.zhang@oracle.com>
In-Reply-To: <axCRQUmx4Y1_g88s@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SA9PR13CA0075.namprd13.prod.outlook.com
 (2603:10b6:806:23::20) To SA1PR10MB5510.namprd10.prod.outlook.com
 (2603:10b6:806:1e5::6)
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
X-MS-TrafficTypeDiagnostic: SA1PR10MB5510:EE_|IA3PR10MB8251:EE_
X-MS-Office365-Filtering-Correlation-Id: a66b1df3-f302-4f58-b4b4-08df54af5a50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|376014|7416014|23010399003|1800799024|261009223027099003|10067099003|56012099006|4143699003|261021121427099003|261028144727099003|261022075727099003|261026140227099003|261022105027099003|261026121527099003|261102123227099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info:
	ZQhgYOC4X/cgC/IFY5Yck2UNcKGpFH3hFgDI3g1oSEKfREzXGRalhbq8/FaqHKQwS0KrdJLsFZckLg9E7pfSUVFSj5uUHgnJYJzEf36hVYPhcnsyc4UEiR7D8yjfwhtL0oUa0Wbia0UsIDLYZ6jIJ7o5S29lqnqeMbPCNiUgCeXcjNC/weSPZYIeT31vBEeFSzpch7jeu6xm3cIMKqyLRw2J/r8DeJZKbCdGPhiEmkSFp2884YntOS4uhOhUdB1nSEb+cHKEqm3TaGuVJOwcQQm/zEt0evAo/ycsU4z7Tf0C0j4ehWYEBsLLLD+ct/TxRi6IDhoz1SdbHdYrhMOTjwK7seTCkhddKxzyZswYuIwf8AJ2V7sN1/mLVMDJtu9v3JjZqwu40cBlR5kHOddJRP2foTqtCL3jTDZFNse0xOXqXMSj8iCbBd400fvDrC8yybJFvknIFdvhxBGdvMDd3jI1jMj3sE9Cjv/H3wZgcw5FK5QJJKhcfxlxNhvnBBhSbBk+Rhft+OQ+rpZwnTWzip3pLuScB6Pt3J38QMK+Z6yeykrXOTrBEbvsDfCRRr2v6qUtAaiikMGolrC7CHwQFOxbXJtFKBa0t3dheSImnMgEJOJbq1htJPIB9/A37T/j
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR10MB5510.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(376014)(7416014)(23010399003)(1800799024)(261009223027099003)(10067099003)(56012099006)(4143699003)(261021121427099003)(261028144727099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cytweHBvVHRFSFNtNkxFT1E0TW1XeVVnZjQ5RHN6c1hNdmJKSFN6RHBWSldP?=
 =?utf-8?B?QkJkYmZVQXk3bDc4bW9FSllaTEFSRkswZGxTa2V5MWpqVitzbkRBRnkzN2Iw?=
 =?utf-8?B?S1FHYjNDUzk3Njk5VkY0NW9xaStyNnh2OTZrZzdidC9STjZyYnNUK1FrWUNy?=
 =?utf-8?B?UTB0RTZxM1MwMFZpQ3ZSS21USTI0aVlmcUt6WkNBTFlUaDlqeXlka0svcVVJ?=
 =?utf-8?B?UmtsMTk1K2VyVXhRL1JZd09VMHZ6cXZPQlc5eG5LMm9xeERkVSs2Mk5waHVv?=
 =?utf-8?B?L0VyQ0tCMUNqNlNleXdwU0tVYmw2MUlTYXhydDVtWUxZSTJyK0dsUEtBaDEv?=
 =?utf-8?B?blpiNWVCaTdUNkdiSUszR0FwdWM0eWh3TDRhd0ZwRmNpMDJTcGhYYWkxby9U?=
 =?utf-8?B?aXY3QjFuNHVwQzE3MEN2eldqUWZEbjAzSUM1OXZ0ZldUL2xSM0dHQmNKSUNp?=
 =?utf-8?B?djJGeUJmQ2ZnWEc3cHJCUC82Tk53bXl3L2JIV20vb2FZMWthdlRQZlRaRytY?=
 =?utf-8?B?NEVlWVlBaVBqaWJqcm1rUi9JQWVjQmN4NHoxbE1Qdy9yUThqTy9vR2grVFNi?=
 =?utf-8?B?S1pIUzJwTTZpcFdoUXBqNGQ4RnRrV1o4dnRuZU5VSFpkenp2TEFSN1A4OFR2?=
 =?utf-8?B?cDNsVmJ1ZVlIRTRMbUtDQnZoZ09VKzZUWVRjbWtqM3haSThJelNGWG9NMU12?=
 =?utf-8?B?aTlqWVZTc1hjOXM4aFdBZjMzYTlyU2YycE9BOVZBaXpiaXBxZk92YjVGbjMw?=
 =?utf-8?B?bWs2UmNyRmxnVzZFVnIwM0VHV1ArVGhvclBpcEZJVEVQR3BVZHU4Z1YvcG1I?=
 =?utf-8?B?Rk5ldjNOM0JFdWpNSVZMK0R1N2lBZVNEZE52N3Fwa0NxNERoNndvNmppU0xt?=
 =?utf-8?B?WkU4dTVtMzN6L3dmbitOakQzR09MN01iUXZvUFM3SS9Ebi94aWJGNVhiSUhW?=
 =?utf-8?B?SVc5K2gwQ25IU2VCK1gvKzRrNVNhcWM4WWgzSWxZdnR4SzF4b0MxaHhTWmVT?=
 =?utf-8?B?UnpvdnZlOS9EaXVxVXRHbUJna0RXbWdaSUppTEQyekRkU1lkWklmc011NFFl?=
 =?utf-8?B?Wm0wRjhiMXdjN2ZyS2xSWi9JL05sNFYyUFg4TDIxMEF3a0VQQmJRbmNQaTNT?=
 =?utf-8?B?NFBsTXJYNVZBWjFsWXROQzZWeU5OK1ZGMDEzTkYybmZwRUsxME9BL05CNDJu?=
 =?utf-8?B?UnV6U3htc3N4YS9LcFNmMkphbWhOSlRYMEo3YzRTOFpRN3NUMzhtRXRoYi91?=
 =?utf-8?B?bUF5S1VUOTIzd3dURGVJVlhnVUw3LzJRV2pDaWdYZWgzYzhTckk4WUcyaUpm?=
 =?utf-8?B?YVFTdVNVcCtjN2JvMnNoMkVUREt4M2c3b05ON2FSM21FL1RQaHc5Q3ptdExl?=
 =?utf-8?B?b3NpU01XMkpwVkFpTzhJRnRLdUFXZG1OdExaWGx2MFNKMjZtMDRBYjhYR3Vu?=
 =?utf-8?B?VDJ0SmhzRE1PVFhYdlVJSEJIWUJMMTdYcFlFVVhsTEZLRG9RUXMySktnTXBk?=
 =?utf-8?B?QUZzOWpWOUpjUFZvZTRZbmkzUk9QRDlZKzZNQ0NFdmd5ejM0SjlCdTU4M3lX?=
 =?utf-8?B?RWl5M01hWDZ1alpLbHlPYlNGekhGNVNmd1R2a0FPQjA5YnlVTjBHN2wyN09p?=
 =?utf-8?B?ZURkb2hNVWlpWUhsdmw0Yk9meGpFODZaeGY5ZmtZaGhFVkl6MmVYZitGTUE1?=
 =?utf-8?B?c1pQNHhHSkp5WVJaUHoybFhmeE9ieWluaG96akpzSThBWS90eFpqVXJvTERw?=
 =?utf-8?B?N3VFeHRxTVdldDBUTWRnVEsvOE1yMWo2cGhPK3c2MFhBVDRQWjZyV3pCK1c5?=
 =?utf-8?B?SFVNeVdqRmtQMlI5Z0l2RFI2eldjRWt1MzY2cElBdVFCOC9nZzFFN0szZUFX?=
 =?utf-8?B?dWp2c3BvQ2EzK3lxeWo4bXBNOG1DREJYUU5EU29PUHYvYXNmRWpLeUc5RkJr?=
 =?utf-8?B?WG54emtUUUhJbW5Oc0s1R09zTTBVZWVUZFhOS3ZNVGx2MzVGb1BBcTBRVm9a?=
 =?utf-8?B?V1BwUzhLYi8zeWFFLytHTkNsdTFSSmR2WlFsT2dlWkh3Slo0Z1ROL2c1d1hO?=
 =?utf-8?B?bzU3T1VtNENnUDlDNmtyMFN0dWZhRGxJbDNmakRVUUs5UTdyYVZIUVRLWXQr?=
 =?utf-8?B?VVg0V2RZaE1VcWR5K2JQOXg2R3Npbk9kZ3NiVGRSc0dDK0dUa2VqZElDNTZX?=
 =?utf-8?B?RUNvdlNrZndNbytEcjJQQ3lkYng3M0NXWUxjN2pNb2YrWUxCbTgvcHJmZWR1?=
 =?utf-8?B?T1BxYnBPVklCYkRoQndrcytPUjIrUUYxVGtueGlCNkU4NGVBeDZPT3FDTzRD?=
 =?utf-8?B?NmM0R0R3dDNzdUowR2pvK0VpM05IRENBaGFzZWFrbityclQ4QlZxUT09?=
X-Exchange-RoutingPolicyChecked:
	Wl3WDuJZDI21royrCIWc4S9LmjcfpIxH6PLyBlcQ9qLnW6TFevkl7BI21kh8e8SYjhE6D8obD/z8eGyP6zhleSNYW9pvsBmsohRLnijrxWIIL6cRZ46q7QnxH6JCNoXzHqRN0pPrTbRVS790EaCs9cev+KqVutPYwGo1PKIqdtGQEEUcdqVjKDeBlYahojVDcDU8GjcFwJXlRqt0zV6LBHFSsoxvMJ76QItc2ZhmZYH46x/chWgNyMICvC++8kqfsikAUdGUBNcWl7X+xIk3900jJt6NIEH5wDdU+sw8Hfuz2e84zTvu9p6F7dTp5lJKbWrGGjeErGTgOa5BfOvaVg==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ztk+Zp0KtbLPjUJ0C5bJRpmESIh0EvQRJ/4tuNNqy5Nk/K4fGmTNSPK5vdGQau5ZYF0InP47bx6sl7UlRDU2PpbUnBGpbm/+JOJwOdddWBi8OKDLEdzu2y/5xKGFgkxtvIOsrE91V7Wb/zIy3cknNP+UEej07mqjtStnBedIdYJmNZXQyMm2KxA7boClA+TkaAshOG2FgYHIk5AYQVPDu7qTAaSNP0rHBtxm6D/jQZdWfhOf+25f84WRy641n0/Rs67NEiFgbNvsv4/ht3xD/5jsBNHgzrFHeVDOCxIOy4x/wE4ycxBeZWGhaOnVOtuSTODcm1B3Q4poH9N688yEWI8/X87DuZgOX7N4rZjSXMOvoz3AnkrBQV0PsAcY79m7IBH0GlyBbCaICZz2BLHvn6za5/C5/lbPVtBncNzs4xF7DWXs0/lo1JRXK5tgUzIAj0AVxNUxvodCIhDJ0RGwkOQceURHpQVHDubuaBumas7YfhluXbi6RQ/dzb5U0FeHTxH88g7AavUUhKrYmqMccdNhLnUJuraOiQKTC6rfcZEp+iNZMzPHb/KHC+abhn2RITrL5rVjmPqV25NLtDi1EDzB+xwexnLROaorgg61qn8=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a66b1df3-f302-4f58-b4b4-08df54af5a50
X-MS-Exchange-CrossTenant-AuthSource: SA1PR10MB5510.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:13:42.2221
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AHCsYHqzwWymLDZeQ+g/qDn2W2wx8E/8c+pzESxSXxkp6LXaU/CQTRwNoy4zbn2W+mqjykG9mJsz1m2M/41axQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR10MB8251
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 adultscore=0 suspectscore=0 mlxscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070078
X-Proofpoint-GUID: o_XC5JY1u5YSUnDfB5IYFN3VxbxTzY3y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfX+Te00S0qIhHU
 8QeN3WPGtoAPB4/UpUlwElrSqe54hFp8kl9tFV7l5fmLhacKbKDimWNAUGIVIN8aisc9lwofR4v
 zMg2A0eEttle4iXgxRvvAfXwZvnVYCyv/nEsPn710drMW9JvPwM8/opLn1QwPZV7is14agKurv6
 S9JOZ7MILaQOaD0PBzH/FvqbxCOGz6YZLThk1lZ6neUrA33pVyPPteoFl3G5cMQmvLrNsT7ISPH
 eUo8aI/ZcRxiSDsCBNsOj6Pw0G4JbIlHWhIlSQRcvvgNLMkl57HoTwkJ3GPbqo/iYWrvARDXxUm
 eUQcnxaNPcPMSaC33gxaY8EFI1uU+M7onMuJgMgaW42Ezu1gBMcGCSCipaC3cinsPZcLABgpozn
 LI0MxZBd3aJ8vRvEnUbyQs1TN56/+3POMgAHvpDabJM8xBTy6C2FWa0jrtdGsLPrxRwZzDZTfTM
 H0vqbL8SwFde5atIhFA==
X-Proofpoint-ORIG-GUID: o_XC5JY1u5YSUnDfB5IYFN3VxbxTzY3y
X-Authority-Analysis: v=2.4 cv=eYCo7LEH c=1 sm=1 tr=0 ts=6b172f9e b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=jiCTI4zE5U7BLdzWsZGv:22 a=x4eqshVgHu-cdnggieHk:22 a=OGjWj8McAAAA:8
 a=VwQbUJbxAAAA:8 a=1XWaLZrsAAAA:8 a=yPCof4ZbAAAA:8 a=JCM5Y7zDHs-aOFCHkOsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=WmVTiCyuxqgg3mnwYu6p:22
 a=UYjydHh6ynBBc6_pBLvz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3OCBTYWx0ZWRfXzfsKDbZS2cyZ
 BU9f3HlDaS4cw/dRIIQyGjHpWBX4k9WLsxwFVg9wBox9bYiG19tJqKECzxgloob9TZO1UM9xsDJ
 K/akiB/5RP2+B5V4RLrohsiD/ptMxH1XzJPi37T6gJkRyHDDZXib



On Wed, Dec 2, 2026 1:51:21PM -0800, Samiullah Khawaja wrote:
> On Mon, Nov 30, 2026 at 09: 06: 10AM -0800, Dongli Zhang wrote: > > >On Sun, Nov
> 22, 2026 8: 49: 35PM -0800, Samiullah Khawaja wrote: >> Add iommupt ops for
> preservation, unpreservation and restoration of iommu >> page tables
> 
> On Mon, Nov 30, 2026 at 09:06:10AM -0800, Dongli Zhang wrote:
>>
>>
>>On Sun, Nov 22, 2026 8:49:35PM -0800, Samiullah Khawaja wrote:
>>> Add iommupt ops for preservation, unpreservation and restoration of iommu
>>> page tables for liveupdate. Use the existing page walker to preserve the
>>> ioptdesc of the top_table and the lower tables.
>>>
>>> Preserve top_level, VASZ and FEAT Sign Extended to restore the domain in
>>> the next kernel. On restore, the domain has only the preserved features
>>> enabled and all the other features are zeroed. This is ok since the
>>> restored domain is made immutable and can only be freed. A kunit test is
>>
>>Can I ask a basic design question?
>>
>>Would you mind helping me confirm that the plan is not to reuse the preserved
>>DMA tables long term after kexec?
>>
>>So the DMA tables are preserved and used during kexec and until the new DMA
>>tables are available?
> 
> Yes this is correct.
>>
>>Based on the LPC 2025 talk, can I assume the plan is not to reuse the old DMA
>>tables long term, but to put more effort into replacing them quickly?
>>
>>https://lpc.events/event/19/contributions/2046/
>>
>>Taking a VM as an example, that means the below?
>>
>>1. Preserve the old tables.
>>2. Run kexec.
>>3. Use the old tables until the new VM is set up.
>>4. Build the new tables.
>>5. Quickly switch to the new tables.
> 
> Yes the steps you mentioned are correct. I sent out an RFC for replacing
> these tables in a hitless way:
> https://lore.kernel.org/all/20260925011308.3381953-1-skhawaja@google.com/
> 
Thank you very much!

I am asking because I am trying to take advantage of PCI/IOMMU/VFIO preservation
and retrieval in my QEMU implementation.

https://lore.kernel.org/all/20261012235727.398133-1-dongli.zhang@oracle.com/

Can I ask another basic question? Suppose we could reduce kexec downtime to one
second. Which option do you think would be better, especially for a VM with a
large amount of memory, (1) or (2)?

1. Tear down the old DMA table during a fast switch.

2. Do more housekeeping to keep the DMA table unchanged.

Thank you very much!

Dongli Zhang
