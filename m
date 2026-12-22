Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797943501;
	b=3DCtscvIZdUwGBB7Gi6t98Y2cw21BqYeyZTQNClPFGEFVTXjYAFihfAT9UxlCrMOKtbE
	 cpyhdJk3RHpz2TxJszpGXcmH9CSBYYSi6Yy2X3/CXTlKM/lJkoHMtka7efbwI0HGprj5+
	 WjaHR1WNxJfa214QDeCkcoYYVfU2AZkU95NvG/YbETONQFwBFSr7Bsos44Bx/OeMcV31z
	 cUnU0E2diMEBLIPoakg/2mLGyCnWDWC87Vvgr7mzrmjuuY33pzbXN6x+yyZTBSoPl2s7c
	 svE6msYW/zfT7MJZHsFCdVAPr+J04G+bb5NVKVWfeByYyQFRPi+g7PSCYNlPjAt20Hw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943501;
	h=DMARC-Filter:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cN49QMa/E1Ut05sT3yqAOfayM7uSTC5y4quteaR8EUI=;
	b=ncH9U8wIu1QDPgIsMCy/A/r1xDtMdwIranwr2OrVp4t1+4+mVe6Gp3n/Z1zjeaHtB4Mh
	 YKfecoDD7JxwBSaL5cpQYpuPysPCNfQEIjslPi6yqju0SPYdaph/zcCEgB6UAZvmQh6vR
	 lnfLjYnqRIXhDjuzNlKWj3VymEIdgSIkJj7MTZqNvufIZZL8ibPB1VA/Kh/fjCJcT+reC
	 3jucrOeipxkpfNhcFuY0fdfCqAObJGfiZ2gWgSzbwy8U0adfybSX7KV6S467k295k3y4e
	 En2t0iNTvTSsrzff7/NJHaOXuueUgR86r0RqzdwaMMTFaCmoH3+61MoW3Miiz8itJ5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atlr-engineering.com;
	spf=pass smtp.mailfrom=atlr-engineering.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.86
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021086.outbound.protection.outlook.com [52.101.65.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F824606A33C
	for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 12:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F824606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=atlr-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atlr-engineering.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QO/3eCjwg8nO0wYM4yAlvPYiEvMpRgtZqO8co22kj5JXjumAERcrP90jjWw6C+ulwVDPC3w/r2JXU5LX9/7r7/fEfR9fh++xhAkpGbcQtLaXrgsWpXg2+vRJyixQVMWOt+I7uKAk3rM/wM/Ko21wRyreivTdoqo7smlqLInDLuFj/Hbkz5BB3cFWTFaBasSGwpYRqbV/YtW437HBF8+Fv9E6gUooLOloQgXf95FfKf//6HiwQYdIm/JsdP/ZT77OSM9CaViX+XIJIiJcxMEWe2iUMeActP6Z68YEQOJKhmURUZgTcg8NJtpcJGTmYKK5Qeqmj6VG6VetWqV23vrpiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cN49QMa/E1Ut05sT3yqAOfayM7uSTC5y4quteaR8EUI=;
 b=SdtnEjPdATbgdk4x++TNtuCBavLLhaoaHJ7iwHCs++nQjn6u3QIxK8vPpvLPho6CavdjwvG3XI/847Trvttkl7KbArr3zUZAxy5ceykRgocO0MP8rb+R5lT5tW7xmCCwQYaWmbURNKjxZ+Id94dWDBYiJhx7Jvsjk99eakAB2s86ZNlUjT+NESDCuPjDhD3NBymfxVgZh+o47sIg2bxMf38H1yGICIlVI1euJGADm6exjlpd067IxAXA11oEI+L+epkVfY7KTGZ8ZgYEk0p2SROBm5hDslgxNqi4oD9JsdzQiEV3ZHXLwAv9jKxTOJY4Lb0VmANPty3y7K08Te28Rg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=atlr-engineering.com; dmarc=pass action=none
 header.from=atlr-engineering.com; dkim=pass header.d=atlr-engineering.com;
 arc=none
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com (2603:10a6:800:1b1::24)
 by GVXPR06MB9722.eurprd06.prod.outlook.com with HTTP via P2P; Tue, 22 Dec
 2026 12:44:54 +0000
Received: from VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704]) by VE1PR06MB7086.eurprd06.prod.outlook.com
 ([fe80::a84:ce4c:fbd1:4704%5]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 12:44:54 +0000
From: Alexandre Rapaille <arapaille@atlr-engineering.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
CC: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Konrad
 Dybcio <konradybcio@kernel.org>, Bjorn Andersson <andersson@kernel.org>, Abel
 Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
	<bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf
 Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>,
	"iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>,
	"linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>, "linux-clk@vger.kernel.org"
	<linux-clk@vger.kernel.org>, =?iso-8859-2?Q?Micha=B3_Szczepaniak?=
	<m.szczepaniak.000@gmail.com>
Subject: Re: [PATCH v2 17/18] clk: qcom: mmcc-msm8974: power cycle the Oxili
 GX GDSC at probe
Thread-Topic: [PATCH v2 17/18] clk: qcom: mmcc-msm8974: power cycle the Oxili
 GX GDSC at probe
Thread-Index: AQHdkhH9RY/p+R2XTUu/3KFD0pQ/Nw==
Date: Tue, 22 Dec 2026 12:44:54 +0000
Message-ID:
 <VE1PR06MB7086C7453F5B0A38CB0928DB8558A@VE1PR06MB7086.eurprd06.prod.outlook.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=atlr-engineering.com;
x-ms-traffictypediagnostic: VE1PR06MB7086:EE_|GVXPR06MB9722:EE_
x-ms-publictraffictype: Email
client-request-id: 0c541465-c86a-45a9-9c44-0abf6aa7913e
request-id: 55c902ab-6fd3-4ce9-d7d0-08df602960bc
x-ms-office365-filtering-correlation-id: 55c902ab-6fd3-4ce9-d7d0-08df602960bc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|7416014|376014|1800799024|366016|23010399003|18002099003|10067099003|38070700021|261021121427099003|261022105027099003|261026140227099003|261009223027099003|261102123227099003|261028144727099003|56012099006;
x-microsoft-antispam-message-info:
 8hKRyoLILSGplDc9GLxYROh3N/ZDA0hEWvYLUQHTXOEQKWrwaRSDjS8Bk2M8t1hiDiMYMa7UF14JvzGadF1R5S+vOQikOuUvKT5+Cc0BqrBHu3ow3i15yPoPeFhqNp8OC/VhNg5s8FLC0zrLJx5v3I9z/RZgEfzTZrYdI61541vDMNO529YbE6jTrSOgwHyxMu4xqdCAjR+ha6NdI2uHXVXMjHxg1De8Oj2sRgWfBs/A2vlGlkNKCXqHWqUiqGFRWX0s2Dh2XkTp7sbO5sA2pLWlt7+fIz0HSj0cf1KG8GWJiT+Lq2jIRv9KkgGsoTpdpFuMdC+RlQZEpxLzFsUcMEJ7pWx27XuETXHjgtDIkPYZXNDtGrpvR0sPPND+DZhhm9ZEjGLYYtyBq9R010shsrrAoYy5MMVX/+/h6gzI5ePfjsiMZDpqnzA8V/iBWTMnT1UTcz3Ffih/6HvLFcjJZeav6wRk4N3xZ2Ge5x1fI2SmrMqlnixze5JKObn+/CYvu0l9nzH3rDeGNwIFHDsx7f5hDp/NG70sa5AE3kQToYP7o6qnVo4jhfG//DN1Q9hQsIBJabZhobFCWZHrqMfZNprdFE63MczMgNwU2x/wlvV7+CkYOsLRR7c55HauP/tcundRIxUWACVKSmw4P9/UZOwGEoaLC39RivHJilYflqw=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(7416014)(376014)(1800799024)(366016)(23010399003)(18002099003)(10067099003)(38070700021)(261021121427099003)(261022105027099003)(261026140227099003)(261009223027099003)(261102123227099003)(261028144727099003)(56012099006);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-2?Q?fUcvCOufbSEYOFbz3EfQfVeHrdbxdy1bbixwCrD0G8CAIFCtnfoy7iYf75?=
 =?iso-8859-2?Q?PFB5MSkcrt0mvZSjysJCBotoBtm384NQaQfeYpn6Ww9jdVHeQlPWfPfj/0?=
 =?iso-8859-2?Q?VTizzvDW7FM/lXGWKKCcuGRaHHW9oiClRb36TD81LM++U5/GXIEndZEhGR?=
 =?iso-8859-2?Q?59Op9iqvrKTJXLxlsqGw/yzTiC7oJrpQiLSjfzJMBhlfu0DzjAcce9oZVF?=
 =?iso-8859-2?Q?C0uWV4eulik0rcwXKxUbcXYSeLjVoVcj7pMHPzNAuY2eUcn87dhETgFWko?=
 =?iso-8859-2?Q?60viSHF97AfayR3tOdZFpVtMHeKo+ZCpYRDhxy0NW4HbRA0rCgoJzrEE4L?=
 =?iso-8859-2?Q?ZCl3NUS+z0SFswKRNzqk6Dt1Zi1NSn0nsx/wZy3S2C6iyoWW2UG9OwhsCR?=
 =?iso-8859-2?Q?Hmd4T1MTUUxZC0zNOtaPkMwpPsslF14AcU8EIq76gfDrEVKbe8Tbuczse8?=
 =?iso-8859-2?Q?vKf76niqZ4TiAYw5sDfuXgyBpniVIl4mBWZb1ZS2PZQBKByP146U5oPlUp?=
 =?iso-8859-2?Q?1V36b5zpaGYlS4dbt46yF2v4xAOh55ANetkemJ1AbYBCOHx62/x/Y/KJ62?=
 =?iso-8859-2?Q?lIqiBdeLaVVTOXGFXHdo+OWJ7lvvsbYJmkkXJjkNI9I/xAWAB6HUS3S7l4?=
 =?iso-8859-2?Q?yz8w2BkVrT5WkE57o1BszjpM+ESn/8v0LfHtU024J9nu6MZklCdOGX5WCO?=
 =?iso-8859-2?Q?wT3QnTwYkP0wXzldpnxdy8FRxnc4M8JFjwCNONtSRagT91t0omxGyI7unk?=
 =?iso-8859-2?Q?3c6JIriTM59xY8VjNIRTH/szfwNr93PuBB7pgGu6tx1zA9yVLSbJdZ96YD?=
 =?iso-8859-2?Q?9HPuG3oOZUBEMO0nIOVSNxG1h6C2oHBr0KTXRm0vLniePoz6rOGK6mRPJV?=
 =?iso-8859-2?Q?cohBc4pLkGye6rfbnsg+0hPOcYEYVlKZ1RlcXNPpYkuEK8OXp7FPb1s4y5?=
 =?iso-8859-2?Q?Hm0rb4f2XEcmK7wwmml+lGYNqGj2s4VRv2dNYrBXSP4r9F6iMGdhO20RU7?=
 =?iso-8859-2?Q?KJFzT0Og08M5e46eyomqApxbzdtc9EwrqxtaEJWx5n0HrLMAQ+Sc5PN9Ie?=
 =?iso-8859-2?Q?Pv1aZGHKn32iyEl40f1fhro3CKbHWL3BL8nx4YWPX/jHNFq+yv2BJF17SY?=
 =?iso-8859-2?Q?OGz1GM6tuPIENq9oLZgG8sJpXQYvtMAdkyyDKOdDHI9Q5YP36B4L58FVVY?=
 =?iso-8859-2?Q?GXhILHJ7eG63heJLBTEYanzTrIvsONXMm+MJY3o7YXY7VL1vwtxoITuK42?=
 =?iso-8859-2?Q?azDYtYyqUvXVdWawC9Umy27EdVRY2B35Y8y3xRHnkLKj9Rfj+b9z/SsXlU?=
 =?iso-8859-2?Q?FT1vI/WV1FgsDHUW8n912ImctD6XhCBo3REltXZHNxGCHDJJOQx35ZOKCB?=
 =?iso-8859-2?Q?XFs3PqQ5pthb8gc7Goc19TCK1kASXjF0xty2RTMNmPZSzHLjcnCX3tCzAc?=
 =?iso-8859-2?Q?UIylWuY/IpWVfAGc8oIm1S1qpds7MeolC/jrsu+zeSxpzDaDYPHnbvLG1X?=
 =?iso-8859-2?Q?Oq1Oq33uvrNCJse65MFiuw2CgP5l3xxjITSzJ2xE4DURQma5SUWykJ7ST1?=
 =?iso-8859-2?Q?acqFeurAe2E3zVF/DEBwXX7iejeiyxm61ByIdRxjcMxXoz/cTvebpp6/8b?=
 =?iso-8859-2?Q?N6sQjcwUxVvbYjnPBfNe0cLyJDXtDDyvoANFpF+vivtPZ3LQuIxNyVfU64?=
 =?iso-8859-2?Q?q+89GkyZlayHdV97+VwT65G7ezGOcSRioNOoGQn5UlRvopve9bU15/3+Yu?=
 =?iso-8859-2?Q?Tepjm8plF1NnRae9sdR5nvz/eY2K/MXtGgs38ODV8WCWARfFK8BPTHAUQc?=
 =?iso-8859-2?Q?fEkKsOIiIjei8mSWDkfVvW0m9caeeDObeJ2v4RR2S5oKVD6sh4ROm1ehzl?=
 =?iso-8859-2?Q?rd?=
x-ms-exchange-antispam-messagedata-1:
 AMYh5iLEf1ZDo0MYN2g0X8mHNKOu6yjGxUr1cDML405g0l1zTxgT1OPR
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: atlr-engineering.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: VE1PR06MB7086.eurprd06.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 55c902ab-6fd3-4ce9-d7d0-08df602960bc
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 12:44:54.2788
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: ba695f87-644d-4185-a9a0-94d2dfd2f6c9
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: W4MaWdJlp1wKNf5yD8cRqYkOgTuwAjKWVH4g7VW52tKmZAqLeWp9xzdFVoZbLp+VdqNfNi9l+ofJRX9uE0kUzV+RcXsg4UbVnAkjQqCaXqM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR06MB9722

Needed on the Fairphone 2 too: without it every GPU init fails with=0A=
rptr/wptr =3D 0/12.=0A=
=0A=
With the whole series on next-20261218 and the GPU enabled locally, it=0A=
rendered offscreen for 30 minutes and through 20 idle/resume cycles, no=0A=
faults. Display and Venus IOMMUs only probed.=0A=
=0A=
The GPU also needs [1] to probe, otherwise mmssnoc fails with -EBUSY.=0A=
The kernel also had [2], for unrelated resets.=0A=
=0A=
Tested-by: Alexandre Rapaille <arapaille@atlr-engineering.com> # Fairphone =
2, GPU=0A=
=0A=
[1] https://lore.kernel.org/r/20261221-mmssnoc-s0-axi-v1-1-60d7b7c6b508@atl=
r-engineering.com=0A=
[2] https://lore.kernel.org/r/20261218-smem-msgram-device-v1-1-7866eb6a692d=
@atlr-engineering.com=
