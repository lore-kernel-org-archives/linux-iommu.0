Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797511559;
	b=J7jlYZYD0xGg8I5/xLQ3gBMMRRKX1YpG/LudU6e0pCmVgAxEfnMucbMNAaw53FvZm1SE
	 M7o9D//VS0n3lg/TsPNeGh2YVvB6h6M2nmwM/QqV8oylpUTqjRPiQigrxOCH5JJxi25We
	 zr9PivvpuLouwjC6QZujfX6q3PnkrbB4c3BJtBw+6JGV1GDIXTp55Ii99JW4UsdREWkkv
	 d/xqcClpEy0rfjEzlMjJHZ8QpO17FBWGCXqXAvmZTcw51lLv0NIUccS8D9FFjtCAzvq/F
	 DHKlG5TDe60+YWM3TJ+5U/UbjD0xflK14gdIX+por+xzBmDo1dIKApKMkK63KIrC3mw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511559;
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
	bh=QYBZgdn/pKiYbnZGwSB1xsjO7JBpyNzd4BMfo0Tn5Lk=;
	b=oz5m+l7T/8EnlxTq9kFX5GkHbEVoWkD2SeHpKDl3oyARDNt1nkqERrCdUROsyYM0wwZO
	 t1G7y649A/xdRQdye8FmvA+Vp/SOTaYS54j7ZVF9b3ZYbjOeP2l4EJTJEMNtBunpL5Gtq
	 dVojMEx6xxm54P5cwgvU/FV3C42JLiT8mDfQUlxGlsegaGwJ2jGOCgZcIu7W1uARetTFR
	 DJcUKjVmZ00gHJrAkEq1AIyl89Dlm+HsjEkfhTnonUXyfmMLeVrcnssCvJYwC3kwe+6K/
	 8rufnIxBM2I2PEZQ1QhJnVoj6CXUZfvGSAfagPV/aD5LR838DBWc33eLP7yQvslt0aA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cUrS6gpM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.85.69
Received: from BYAPR05CU005.outbound.protection.outlook.com (mail-westusazon11010069.outbound.protection.outlook.com [52.101.85.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59AA2606A31D
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 12:45:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59AA2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=cUrS6gpM
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KnVPEkuBU25NvNNMfMFzDvOv2RmbCY0+APt6ALJ4fxveUlknEPyysIRYWgJVaKjptegrpbVax0nfpBhEydY3o1ZOQ7uXrfH8vJzkOIpXr1CjE4YMA2JqddlRSO+VS99s4EaspMncUS17ZATTIYTzpRByRJDyj0n7kLbU78TmQWTiM72otTITGNn2k2z95WGTt+4VrGdSg/9Bx1cR3FrCDVwXwy0gylyTgXeUbKsTHu/YVMuU9ziZyVkY8Sv1lA5hQtu8oRqtUUsu9Tv5EbxMqGzJ9eAF15/QHaMiIayi7xsunbJUrWBVP9Dmcr+eEO4xoWvUfJIPxjbyUGhB0Zf8wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QYBZgdn/pKiYbnZGwSB1xsjO7JBpyNzd4BMfo0Tn5Lk=;
 b=Vc1U2DnkyOPcX+zJSUOhBbJZsgo54x+nV6TAbfiCGQU8+Dr+RKUWmq2r/NjzkyJj8r8wG3JitCsBENYwUs12a1r9de/xwOb5wTb+5vADaMEA+6DVfA0+EaTnKM1rfXqEqrWnS/MwJFKg4kptGV4McXICqG06Hu3I0gUyKxF9Nx1IX36hyqNxDVFqFY1HlYSzjf5g33/FDEVNDbUsZrAlkeilBbv08V2EbPw/81r1vgYSsBgSB+EROkvk6BFm/0N4BIqusf2dQPB3xuVFPkNlxf90Zj6Bos9BFVzfMViDMtxHqQ91PLN9uoMAWf3qezPuAAeNPYcl24+KFlfLZ1OXoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QYBZgdn/pKiYbnZGwSB1xsjO7JBpyNzd4BMfo0Tn5Lk=;
 b=cUrS6gpMHcEjPs1L3vDfq8hujXOljjqbwiEboEB4oOtTUdWODCmgUQOZKHjHUADimLUIbKUjoERPxLNkWuR7KrhZ+T46+PrbVarMGhMkqMueGXrvNenkAGioHm8ZToT/4QhWvdb7Y9VYYawmZ2/WWF9K1E+Dc7/byvzj9A73oUA=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from BL4PR12MB9505.namprd12.prod.outlook.com (2603:10b6:208:591::16)
 by PH7PR12MB5951.namprd12.prod.outlook.com (2603:10b6:510:1da::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 12:45:54 +0000
Received: from BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83]) by BL4PR12MB9505.namprd12.prod.outlook.com
 ([fe80::73aa:eb8c:a86b:5a83%4]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 12:45:54 +0000
Message-ID: <021dd178-f777-4000-a2fa-08ec1f0862b7@amd.com>
Date: Thu, 17 Dec 2026 18:15:48 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iommu/amd: Reduce GALOG timeout from 20s to 100ms
To: Juan Martinez <juan.martinez@amd.com>, joro@8bytes.org
Cc: will@kernel.org, iommu@lists.linux.dev
References: <20261214081220.1418468-1-juan.martinez@amd.com>
Content-Language: en-US
From: Vasant Hegde <vasant.hegde@amd.com>
In-Reply-To: <20261214081220.1418468-1-juan.martinez@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0109.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::14) To BL4PR12MB9505.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: BL4PR12MB9505:EE_|PH7PR12MB5951:EE_
X-MS-Office365-Filtering-Correlation-Id: 5abe9c06-02a3-4a46-0938-08df5c3bb04f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|261009223027099003|261026121527099003|6133799003|11063799006|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	+7g+yU9l95MvzKlxvac3/ukvtP/VoZRndrRYQcs8Zc1ouEH0c40Q7ct5N2kETlkM0Fyriwn1gYXmDq6dSRdnOoSq2hbtYU7DECeI5EpGRhjLunMpSsBahDvL4N2dboAH1wDKmV2qW4JrFmOHbOvenPxXSJr4L1ei6G/eFvALwv17v9fw+B6DiKKF4PsafJ2RZNqybkXeO4GOimPWA6Q58NpxMiZ1SwH2vYlqFYZj+oD6ZkCv5WyYCA6Zh//e12E7UVniy1Ir44XgUBpG67QGQnIDoRbmuj1qe+8Vmg1/Y41IZJru8vvJsLkOY7Rqadv4ypDhpsHjgMpdPG+EtVdd2nFlO7Fw3lnAEqk0lmqnM2GuM3Sd5wFF79IrhZiT5xjE5+pfREwpWgg31j8CyrMvTGStdPDc5nSHeX98UoXCJBlYpMvHvaG4zjNPYWSh3HvTZFuoBxdflA3I8IcfLitX2R2GakwpzUN9SSM3hQoV4MpVcNoleo4bveZofgEWntTlQG96nxe839SzXmi0FqgaYq5nH/S8t6P+O/PYSAelBmAV7PQb/Pv1p+b6vF/gTlW37INyNbVCLn5YbXMCwihlK4OSjzNNAxE3AAeUUkJ+OCMcSQxWoxlxvH9OVBDwkoum9tGb0f/nNt3Mghurce800XYmzNq9PdWgQ9Cwtz3FEQ0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL4PR12MB9505.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(261009223027099003)(261026121527099003)(6133799003)(11063799006)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Wm9TSEh5OCsyQUt4c0FJRWg0MllRMkVWL2VYZ3pSUjhTdnd3ZndObDA1Zi95?=
 =?utf-8?B?dDdSTkFueERrbklmTnpRQXZwazh1N1Frbys4bGJEY2R4VU5DOS83NVBwQnAv?=
 =?utf-8?B?aWkxS2ltckxqYWFyM0k4eVRleTVhalRnWFcrSGZxTzkxejMyejlyOGFqSTBX?=
 =?utf-8?B?TmZzeFpqR2RJek1UcDRpa1ZUZHJkS3NXVnU3VS9iVWFic0NaUWFtenQ1aWpT?=
 =?utf-8?B?dzBKc3krcTQ0RDR4Y3I1ZmxyRklNNEl0RXJtZENRNW1WOVJtd2hOQyt5cXdn?=
 =?utf-8?B?bUxiUDZQVXY1VTgwU3JwdWhMQ2lqbWtqNmNYNlJYaUMxU1NGQXJzWHhlUlhO?=
 =?utf-8?B?NVhNVlhmU2kyQXNCUmo5L2pFd2lVV2krVzlwT21ra1JlRHdkeGtIQ21ESTIw?=
 =?utf-8?B?aFhmbHhlYXk5RDBueE8vYVJsNUpXdExaVkxkbFhPU1M1QVpiNFQ2OURuajdQ?=
 =?utf-8?B?aXg1Qm8yTzlkVTB6Z2V5WFI4a1B6S0Z5T0JFQkkzdDNZRmU4cmVpQi9hVjRL?=
 =?utf-8?B?OVQvRVQzMERkeTZLN1MrcjJyNmp4aUsvVUtmcnA0VjIvRW9lWHdDWWpzZG8w?=
 =?utf-8?B?WFppRkk5bU5QUkc0TU40TEh6T1J2TmdPajJoYXpUbDlyNmovdXhzUk1xNXJW?=
 =?utf-8?B?bnNLbDdzWG9QZFQ5bXorMXdvQ2t2OUdLUHVWYUdCRmtxTE1zUmE5TmVNWGZv?=
 =?utf-8?B?TTUxT1JzazJseUxZUE9wdktVZEVRNUIvZzNBbDZYeERDdlllOG5GdFR0Ti9Y?=
 =?utf-8?B?aVFmTTJPU2YrbEJuSlhVbXZ3SzkxNVpHRkRnT2pLcDVjc01lL29SanJXemQr?=
 =?utf-8?B?U1d6QW5JZkdEY1gxblhkUzREVXhaeXZLT3J4SGUxZ1p4bWhTbXk4dlVBZ1NC?=
 =?utf-8?B?Z3FlVVdRZXZxb01tUlBVUU1MK044Zlc2M0c1akhwYmFTVDhJb284aUF6RHZ5?=
 =?utf-8?B?MG5LbG1qUUFza3lyVnpOR1k3NFVUajNhaU94N29ZaFpGTENTcDB5SVlyd3gv?=
 =?utf-8?B?RlNaeXBhSHF1ZWFZd0pwamVlNE9CTjdpQjdlcE1lNC9ZRVY4VThEbW9IcnQ5?=
 =?utf-8?B?c25WWSs5R2ZmM1R2WjlaWlNvVkt3NjY1RlVHMzFGYjQ1MEpidFpSNGZLb09l?=
 =?utf-8?B?LzJYM3hkQk1KenBlU1VHUmhONlpRUVJ4THJyMTJYVUtsMjV0N1NMcEdYVUkr?=
 =?utf-8?B?cmNybEszU2tuY1h6TElEZWxQb0JCRmNTSFRuNDhVa3Vvd2txWGdhaGdoU3BH?=
 =?utf-8?B?ODhMV29nWXJDZHdXMTlLaW9GRHdCRVRycm9SM3BKSzQ5cmR5T3NGZXluNjVP?=
 =?utf-8?B?MWZEWG1EcHBtR2RYME1ncHllcDY4eGxpYkV1RFJhN1B1dmlPOWRZR2JCM1NW?=
 =?utf-8?B?TjNvRXl5U2FMQ1V1eEM5UGw4R1BRNVkxTnNYbzVUYnA2aklGenhhODE3ekhm?=
 =?utf-8?B?c2I1blhUV2NpOGgzTDFDZjNkM0hBUUdYM1pIZkpHbGcvay9FMzV0TXJreFg4?=
 =?utf-8?B?eENFYVJZUUtScUc5NkVqQ2toTFgyRXR3Q3J6SkFUdTQvNjJ5b2FTaUhNSXVU?=
 =?utf-8?B?eE9XSWkrV21aRk9adGlPZURGOFVsMllmWHp2MDNMUjVLK3ZMOGVsTGpDd000?=
 =?utf-8?B?enhnc1JYQVd1d2taRkNUWHpnZExIQURBbkhvTU54R3lEQ0h3SzBOM1F0MVRH?=
 =?utf-8?B?ZFJyampxc2RDazVEeVdkcVBic0VWbkp5bDRXV3VpSVoxZCtER0EzY2NSM2tB?=
 =?utf-8?B?dUg1VW5ISFp5UnlPYUI3akZXamZ4M1FLSHNlN3NIbEovdVRmSzg4a000bCs1?=
 =?utf-8?B?NkdNZG9sa2hYeEZpRy9leisxSDFIeFZ5WWdqcjRLNnNUM2tMQjdLT0M1Wnoz?=
 =?utf-8?B?VHFpdVc2ai9qVDR2R2M3R09MYUxJaXBHQnAyMExTOUhONUhxdjF0SmhOcWdl?=
 =?utf-8?B?aUk2VkplYUdkdGZOckFZUTdBU0pTVWt0SVBndWExZ0REb1BjMUM5Q3Y1T28x?=
 =?utf-8?B?ZkJmZVhIM3JSNjRwam5RNXRIbEUrL3NFYWdqd2laWVQ2eVI1RlFpVFpVVk1K?=
 =?utf-8?B?SWNoc2Rlb1NJUisxUG5qOEpjTXpQR1dOMlpJdTcwOUxsYjBNWWg5VUkwNDF6?=
 =?utf-8?B?ODhhQnFoNW1iSXBrc0NSWXF0bThUYWlWbUx2UzJyci9xT0UyL2xpS1ZrMkp3?=
 =?utf-8?B?NUFsS3VzUUQ0RTMvdElLUkxDakFROGFQNE5nWTEramF4cWV2cy9xL2E0cE5I?=
 =?utf-8?B?M3BnTEx1czdhZnU0Qlh4bVpZM25NRFFyeWFLVUxmMktUMWp0MUJYaitEa05K?=
 =?utf-8?B?ZXovTVlFeEY3WGtobXpsZkRFYVNSZVBxdFI5QjNpU1FNWHhaVDkvQT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5abe9c06-02a3-4a46-0938-08df5c3bb04f
X-MS-Exchange-CrossTenant-AuthSource: BL4PR12MB9505.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 12:45:54.3347
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: x53t1nUnynw8HTvXwjcesV6xNXX4o0lbJNMhXDqYFiqMckWbHUPk0k37ifYsRtCBxMo3BESLMrFJUWRomyVdeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB5951

On 12/14/2026 1:42 PM, Juan Martinez wrote:
> The GALOG (Guest Address Log) timeout in iommu_ga_log_enable() and
> enable_iommus_vapic() currently uses MMIO_STATUS_TIMEOUT, which results
> in a 20-second wait (2,000,000 iterations × 10μs delay). This excessive
> timeout was introduced in commit 42bb5aa043382f when the author
> attempted to create a ~2ms timeout but failed to account for an existing
> udelay(10) call. The actual timeout became 20 seconds.
> 
> This 20-second stall during S4 resume can cause cascading failures:
> the IOMMU fails to re-enable GALOG, stalls for 20s, then bails out with
> a WARN. Downstream components (GPU/display) may timeout during this
> window, resulting in blank displays or system hangs on resume from S4.
> 
> Hardware specification indicates GALOG should respond within microseconds
> to 14ms. Reduce the timeout to 100ms (7× safety margin over the 14ms
> specification) to:
> 1. Fail fast when hardware misbehaves rather than stalling 20s
> 2. Prevent cascading failures in GPU/display drivers
> 3. Still provide ample time for correctly functioning hardware
> 
> This fixes intermittent S4 resume failures with blank displays on
> Splinter-Phoenix platforms with IOMMU Dynamic Power Gating enabled.
> 
> Fixes: 42bb5aa043382f ("iommu/amd: Add support for GA log")

Wrong subject ?

> Signed-off-by: Juan Martinez <juan.martinez@amd.com>
> ---
>  drivers/iommu/amd/init.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/iommu/amd/init.c b/drivers/iommu/amd/init.c
> index c5cd92edada06..bdc54bd488b40 100644
> --- a/drivers/iommu/amd/init.c
> +++ b/drivers/iommu/amd/init.c
> @@ -898,6 +898,7 @@ static int iommu_ga_log_enable(struct amd_iommu *iommu)
>  {
>  	u32 status, i;
>  	u64 entry;
> +	const u32 GALOG_TIMEOUT = 10000;

Make it as macro instead of hardcoding it in multiple functions. Also remove now
unused MMIO_STATUS_TIMEOUT.

Otherwise this patch looks ok for now.. but on long run, I think right way is to
make timeout check parallel.  I think its not that complicated. I can add patch
on top of this patch later.

-Vasant

