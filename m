Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798683429;
	b=c5L8nzK/GGHIICacAgGKaf+xbBA73ayNhs2VSQ/pddcSJTIwy8anzj9Ar1CzVQt1FWbi
	 kA5vqW48NSyW/qqMcJmNe1pnBY2CoGNWsGmCYaZOhFAh4uT1SJpRrxvJpk7p5wEfostwK
	 cMgrjP6jZqTTe1yeYdasYXYcuaHI3Cs5T9EcLx+TD2TIakmOBTDPaU30zPoBVfzjyoE6+
	 m6ZJMCCkxpFA6NyJ+iTCdAWbm5+O3EeWSqeaUkJMI/IMh7eFsqFEoKEU6Yk9ODWnJhuJh
	 giZFej29MgqLb0FTcQf9miIJg3WNVJBbZbKftfPZxfhG/UU18Cl/0HzzMC7DGMS6LaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683429;
	h=DMARC-Filter:X-UUID:DKIM-Signature:X-CID-CACHE:X-CID-P-RULE:
	 X-CID-O-INFO:X-CID-META:X-CID-BVR:X-CID-BAS:X-CID-FACTOR:X-CID-RHF:
	 X-UUID:Received:Received:Received:DKIM-Signature:Received:Received:
	 From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-MTK;
	bh=vPN290f6F2UPNeXAguVqEmGoFF2aRy9C83DbCOOo+FM=;
	b=FE5jdE2WzI17t9IO/5nbzNb7MhXcmEmfD/wtFVI6lqFIP2NIFjIkcbcJBplich9ECOCY
	 JwEy8lf95TY8cEq15txkNXrCMLbrbLyOohrOxJA/YXAJ2MV/rgbX4K1odBJBo/q9QZcfN
	 LfI/n8gHllncH0xDUNzGtLCFAlAo6R+Dpkw7ctduLqK6/RqArW6HDG50fXNUZNveMUEN6
	 tup/PA6VwcegaGMgL4bUQ5c//W2tQ2qWG/NKSEiFDovYGcNX/xONoZxmdHNg0BB3+ywO2
	 tw21Z8/SPMwairC7obZ6r+7aeh/7xwQC4ohTTguUOGDaXKCaE+zXEK2flqEUiw9/4zg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mediatek.com;
	spf=pass smtp.mailfrom=mediatek.com;
	dkim=pass header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b="M/SfgtBe";
	dkim=pass header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b="bsn1p7/J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=60.244.123.138
Received: from mailgw01.mediatek.com (unknown [60.244.123.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47E03606A31F
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 02:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47E03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mediatek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mediatek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mediatek.com header.i=@mediatek.com header.a=rsa-sha256 header.s=dk header.b=M/SfgtBe;
	dkim=pass (1024-bit key) header.d=mediateko365.onmicrosoft.com header.i=@mediateko365.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-mediateko365-onmicrosoft-com header.b=bsn1p7/J
X-UUID: 4408e9c004c011f2b9cf3d4034dccee2-20261231
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mediatek.com; s=dk;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:Message-ID:Date:Subject:CC:To:From; bh=vPN290f6F2UPNeXAguVqEmGoFF2aRy9C83DbCOOo+FM=;
	b=M/SfgtBeux+7hCEw3nbwCyJ7OwYw6D2tedHCbG8sBKZa8626nATNEDk6WvprFimQ74xdsbhG9dRNcaz/JXrc112mwo1trxaBstiA1Aj0HqvLZ6xyqdNRtNdgg8uTJ4h7BK/pXTkUKwzMoaKT4hpr3foAM42+qd1OmDwh03Lvda8=;
X-CID-CACHE: Type:Local,Time:202612311008+08,HitQuantity:1
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.22,REQID:8c20868e-671b-4483-ae4b-5871547e9da1,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:d36851b,CLOUDID:6a70713d-76a0-4503-bdfe-7d56f3d6b30c,B
	ulkID:nil,BulkQuantity:0,SF:80|83|102|110|111|160|836|865|888|898,TC:-5,Co
	ntent:0|15|51|99,EDM:-3,IP:nil,URL:0,File:130|132|133,RT:0,Bulk:nil,QS:nil
	,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 4408e9c004c011f2b9cf3d4034dccee2-20261231
Received: from mtkmbs10n1.mediatek.inc [(172.21.101.34)] by mailgw01.mediatek.com
	(envelope-from <congcong.yao@mediatek.com>)
	(Generic MTA with TLSv1.2 ECDHE-RSA-AES256-GCM-SHA384 256/256)
	with ESMTP id 822299264; Thu, 31 Dec 2026 10:17:02 +0800
Received: from mtkmbs10n1.mediatek.inc (172.21.101.34) by
 MTKMBS14N1.mediatek.inc (172.21.101.75) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 31 Dec 2026 10:17:01 +0800
Received: from SI4PR04CU002.outbound.protection.outlook.com (172.21.101.237)
 by mtkmbs10n1.mediatek.inc (172.21.101.34) with Microsoft SMTP Server id
 15.2.2562.56 via Frontend Transport; Thu, 31 Dec 2026 10:17:01 +0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IaVyZwD40MB8khI6bJIIoGBv6vAIfQpmGTx1C+JFHNPimiAXvNfHRO0LbDSNFLpu110Xyin5M13k8CjZ9f8gkwNA6UKn28t431tyGd3Wn0QMEosEXlPK/im+VdxIxJ/piSXY+UdmgyuBtbouuXZoFKF34Q4jArIHusgLjU96bgCcdaNeNlsVMvdhSDPA4iN++z3Mp3rbIaJ1MghJVOyUX9BWQiQ20zSKp8wcqJYLJYw+3Cp6PqgyM0x6UeADcduczc6GcDgbNfJkM3n3HRvuHn8CtxSaXVS3eNqIQPBF06AnhqhV3wB2RqwQSbQJ2o9hlkTt4ED5L6FbNKWcoTUpzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=vPN290f6F2UPNeXAguVqEmGoFF2aRy9C83DbCOOo+FM=;
 b=wzM83HsTdD6Jzb26o2Sxvih+vEGPc5xtzyy34tQKETvtM73IRFM10v/pM7M+Gjar7KIIrd5J8jRdSm9zDQgOubSWkBJk1X97270/q0iZGzhRcxHQaK4wl+yVQ2ddK0tnEbRwZyb+QrmvUDEvVS35pLcP3XyJvkwB+uG2eDDyNqUWXAFYDNd0D6z6ACiOtM39wSewYCs7DCbSFWaSAIy46Oav0WgCem/QSg9NPTy7Brc3ob+JAW8EjiGlBO6hY38CxoazVhAWbz4F5uILDgqNVco6oJzdId92f19y9W8AYUk4bXDZ/vDbBehXJ7y2N/CAvFjGT/rELmnEoP1wDV95tw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mediatek.com; dmarc=pass action=none header.from=mediatek.com;
 dkim=pass header.d=mediatek.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mediateko365.onmicrosoft.com; s=selector2-mediateko365-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=vPN290f6F2UPNeXAguVqEmGoFF2aRy9C83DbCOOo+FM=;
 b=bsn1p7/JYEOtWBWTIVU7//cF/gVcGc2M+8lQika3olSBqlHHCFgaFJAVyDcNI6V0XLMT0m3IgcxQwQBagqAXIle4v5n+elfe7plPdVfvjgYw0jnUa/uatTQRSkardRBlyKeEpPyzxsCrasc8igvTGAES8A2knKnDcyEURMG3zyc=
Received: from KL1PR03MB7826.apcprd03.prod.outlook.com (2603:1096:820:f2::11)
 by KU2PPFD33A87D41.apcprd03.prod.outlook.com with HTTP via P2P; Thu, 31 Dec
 2026 02:16:58 +0000
Received: from KL1PR03MB7826.apcprd03.prod.outlook.com
 ([fe80::aad3:42af:9023:583e]) by KL1PR03MB7826.apcprd03.prod.outlook.com
 ([fe80::aad3:42af:9023:583e%3]) with mapi id 15.21.0779.008; Thu, 31 Dec 2026
 02:16:58 +0000
From: =?utf-8?B?Q29uZ2NvbmcgWWFvICjlp5rogarogaop?= <Congcong.Yao@mediatek.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
CC: =?utf-8?B?WW9uZyBXdSAo5ZC05YuHKQ==?= <Yong.Wu@mediatek.com>, "Matthias
 Brugger" <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno
	<angelogioacchino.delregno@collabora.com>, Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Zhengnan Chen
	<zhengnan.chen@mediatek.com>, "linux-mediatek@lists.infradead.org"
	<linux-mediatek@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "iommu@lists.linux.dev"
	<iommu@lists.linux.dev>, "devicetree@vger.kernel.org"
	<devicetree@vger.kernel.org>
Subject: Re: [PATCH v2] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Thread-Topic: [PATCH v2] memory: mtk-smi: Use contiguous MT8189 IDs for OSTD
Thread-Index: AQHdmM0DjdIN8wv+mEKA43ydUCz0vQ==
Date: Thu, 31 Dec 2026 02:16:58 +0000
Message-ID: 2fc1868fbe8ef46a3c1fe0a96381277da7e3a65c.camel@mediatek.com
Accept-Language: zh-CN, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: KL1PR03MB7826:EE_|KU2PPFD33A87D41:EE_
x-ms-publictraffictype: Email
client-request-id: 3d9bd749-0f4f-4d00-93c8-04097ddcb45b
request-id: e0f194cf-57d4-4880-9902-08df66e425d6
x-ld-processed: a7687ede-7a6b-4ef6-bace-642f677fbe31,ExtAddr
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;ARA:13230040|261223233116899003|366016|376014|7416014|1800799024|11063799006|56012099006|6133799003|4133799003|18002099003|261102123227099003|261026130827099003|261026140227099003|261028144727099003|261026135527099003|261026121527099003|261009223027099003|261022113327099003|261022075727099003|261022105027099003|261022115727099003|261021135927099003|261021133027099003|261021130227099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: EeVqNwTZp4cA7nCL2lthwTNrA2Xj401aG8A1e+KZiHN7PikAeTYvykasZ3Ks15LILq/4BoN65cFShC6IQOW2+OV1XZCbrg96eseT4Exwhx4KgYihUTyq2Am4KDa7k+XG2HSdnZPW6sSS0+MNKDeIlTNWwjpHBSB0s/ThMVcmxYXR4j+kDcoUQOfewDMqq39v6XT+mVSxF/J0k+XvS6DRimrlBtHPq7IjITablPuXJ9lJfokUxf+yADyOaTB6o9F/39kBn5LYAiXJu63wOIMhvROPu3QhOVn3tRBmuQJhc8FTFTbWMVmbh1Bsr98ui+5Qox2rBErCJUlH3pf+UxOFJWCyBSo/8/TsQqPrvKp1+F/0YnQX4XnfSxR07W0XAOLqo9PDdw98eIJys4M4I1F7wVlO6NUu8wHDZyATDAAeKzIlLc5nQUmGL9FJDZoNmptKY+CkFPAswDVZL67w5mY/DU/6QmNUOo78Fm8e33i98n3x7XcMyvuHOYFo/X/tcoCg9gBKbMFJcEAd2y1CLoIyOy7tNzNVAVIM98GmV8tDSLB9Go4knDnm8sZtxh4RKr+BnNAFoCY9vt3RUZ1fLOZLcz6YU0XW+t45d7XkeUC+CnbdemE3MgS/0P5EezOtvbdi
x-forefront-antispam-report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(376014)(7416014)(1800799024)(11063799006)(56012099006)(6133799003)(4133799003)(18002099003)(261102123227099003)(261026130827099003)(261026140227099003)(261028144727099003)(261026135527099003)(261026121527099003)(261009223027099003)(261022113327099003)(261022075727099003)(261022105027099003)(261022115727099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021123027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?OTNNcTFaN0RaNVBudVRxcmVVTEE2eE5UckpHMW83czd5WGFCUHFWbHU2YXlP?=
 =?utf-8?B?djByd2hPV1VZMGhHMEcyMFY5ZXEzL3hMTEFpMFRTN29tRlhwMTBKeWw0Z20y?=
 =?utf-8?B?S0JDRjdOOEE0d2xSajcxbWprQ2libTNFbmdxdVJYNC9zYXR4RWhpQWM4ZmNC?=
 =?utf-8?B?TzhFRjVpdGpZNEt6Uzk1Mjh4bHFyY3pSeGhxaGhRakhFSTE3V2toUFF5azlM?=
 =?utf-8?B?eHRoQVQ3aHpYVkhnNi8ya2FlZW03OEVuT2VObU1HNDRpd2I5bGdndXNOWFcw?=
 =?utf-8?B?Q0NwVjJaek1nQVc2bVNHaHhKaExJMlg0UDhTTVBVZ2kwdjFVRGhjWGV6ZmV2?=
 =?utf-8?B?N0VEQnEzUFFsd0NJSHpjN0xyRTBuaEtnblRYR1BjSWJ3K0FOS1lKeHJBZFh2?=
 =?utf-8?B?am9ENDFHVlp5cEJhVDNsSFczRy8xVDArYUVXSUI5UEpLaXhqYmY0bFBqR2RY?=
 =?utf-8?B?U1BDdHJxbGVOVHA3NGlYdXZKeEN0VTliS3VOa21jayswVmhLaDZTTWJrdDdr?=
 =?utf-8?B?SmJISWhuWmYrcDZWR05WbGJGVHpjd1dQWStWTXFjVGlucXhPajBGRkZVN1RG?=
 =?utf-8?B?bHcrMmkreXhTRldYVGFhM2swNXBpUG50YlM0cFJKN1I5anJDVE5wNVpKdXpO?=
 =?utf-8?B?bVhuelUvbkkwang0aFIwRW5vd3hwNEo0WklUZTl4emF2RE9GUjFtYUZSUE1L?=
 =?utf-8?B?UVFlZVJBQk9CYUxTbGV6cXVJQ3Z1NU1NQ2pic0ZRdnU5blZNRjBSbUpjajhv?=
 =?utf-8?B?U25icDRPNEtLc0paZlZib3hBT0dNMzl0V205OWFSU0FKTHdsdkV3TXllUFRQ?=
 =?utf-8?B?ZGFJbXFvdXJWa0NORHFpQllsTEw0T2dBYkhvb1J4RjVkZGcvcjh4RWFxaWI1?=
 =?utf-8?B?eG0xOEl4VTZFY3Q5eXZuRDZFSUJPdHl0SU9iZjczT2tkMFpxOFFwaXlzcFJ4?=
 =?utf-8?B?MEYxaEZ2NW11OHh4c0JpMUhQSW5GaThKT3pzeURtWk5HOXh6MWkydklmNVgw?=
 =?utf-8?B?WFdsdHFUZUN3emtrUHJHTFhTWDhiY3YycWt2akNid2JOTlZ5UTYvUkUzR2hy?=
 =?utf-8?B?VXBIUlBLQVo2YjdSV2dIeFFVcWRLMHBtWDh1SGhUVWx3QjQrVzVHZm03STcy?=
 =?utf-8?B?WXo4a2hCODQ0aDBPTGxZVHdzUnppN3J4ekUwbWZVUVJLdFNySXJxd1FXd3M3?=
 =?utf-8?B?M1JPZHg4amE3TzQvUVEvS3JqaFJqVnhKdS8zRzRYYXQ2Zm1tVm9GNVFDaW54?=
 =?utf-8?B?bTJJQnBpWFZLZm8xajNJYjk3Q2k3VnlySWpBQVZyUjlsVm9wK0laMUt0ZG8z?=
 =?utf-8?B?RnUzVVo5MURhZ1ZNTGpaU3JJakg2VDJDNC9lUTlKL2lmclFpN2RrRXhBdmR6?=
 =?utf-8?B?MnpQWmlyYTJxT1c3d25HNm11c0FsTjNHeHRoYkxiVlJib241ZWJ4UC9lQXRL?=
 =?utf-8?B?Ny9iYmh2Nm8xL2l2b2JJRU1kYS9ZUC9XVGtDVzRwdSsyUDVLVDVaVEcxWi9s?=
 =?utf-8?B?ZXdTajNvU1I3eWRRN0RJOXRHbXB0bGp4YkpVQU1xTS9GekxvL1g5RUFEZFdR?=
 =?utf-8?B?UVE2dERXV1RNdk5wSE9jY0pqZlQrbHJlL1ovd2l5dUtUYXVSQUlRR2c0UW1a?=
 =?utf-8?B?Tmo1YldkdmxxM2NPcWRBNktaRzB3MVFXeFFZemlnamd6ZmQvcDY3RmRxZnVN?=
 =?utf-8?B?WGpCZkN1SzVDVis0TElCNElkUTV1dDdpcjR5SFJEVVNxV0ZpcHQva1prM2k0?=
 =?utf-8?B?YUF1a1l1ck9HSEJRVVZOeTZURUlnbENzZkdDeWJiaEdhcFZKMitqV0JMKzVs?=
 =?utf-8?B?TnpMVXdoYm9aSjRFYzZTQkhQT0R6NDJVZzNhNlVZTHBHTTlEQzRSb0Y3cmpM?=
 =?utf-8?B?b3RrN0locDBZQXIrdFlGS01rWG44bU5nWWpVaG1ZeW01c1dUZDFNVEc0QmJy?=
 =?utf-8?B?RU5xTDZiSHdWanoxYUJacktORFJiRTc3cWRQVE5GY0VHa2lzRC9talB2bkI3?=
 =?utf-8?B?RTcyd0VpWXFmWUdRMGFNUC9vTlJOd2VTU21hRTFZS3RCQ3NoMS82SGFlb2Er?=
 =?utf-8?B?UndkekJDWDJ6eDhGamVVOUIvMnpJbGdCeWxxZm1LNzQzM3FCcGFPeFFPaXhR?=
 =?utf-8?B?VlFKN2FCUGR4T0taUHUvYkFFUEoxS2Z2bFNDRzc0MnVlTGhXYnFONXZOWi9C?=
 =?utf-8?B?d3llcnp2Y3V1OTdSeklVUDM2aFZVeU5YUWpuQ3FQVVBveC9McFdwK0lDTGFa?=
 =?utf-8?B?K0RRR2YwaFQydk1PTnA0dlprcmNXNG5mNDRwNUs4SzJmano5bWNhRWZiMlhr?=
 =?utf-8?B?NGdlS0ZSNFNTSVJja0ZlMGl4b3NXSFoybWhBRWdhYnVSNXdVZENlQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Nxgcw6VP8b3ErlvRXV7IwuwEbb1zeLcP0Nk51EisrNwBrSx50F4rulnNAgsdj4uQPil8/6A2wsLA6VvP+IOM8G/uyyoDDoZqztsR1rfYodQM5GV9NXDozsddELOPNZHPJ6IPF6tksxQlIfgD3LctBjC+yFfg2e+JuZoqVAvs1GiGpdtEfEdb7SgjYda3N2oLptOhx9O7sVoj6ju7oL5bls3FPYxAkV2ykDwLX9wkp/hYrZQSyIN3ruC/cPw3t1Blvah7WXXSzFmeVNQl3EyPimisSFZWUbmAja8Rv3j+7zNdS+8Q9ovTrPu4VaXwkoPvelGfDz6On1T4CqL03DuJ/Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: KL1PR03MB7826.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e0f194cf-57d4-4880-9902-08df66e425d6
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 02:16:58.2837
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: a7687ede-7a6b-4ef6-bace-642f677fbe31
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jIAKG5sZ/TteRAHqyz5njFfJSsxAXBQfPAZgQKMgFECsn9la9fS3r2GwD5lnJkyPMjgIo2mgtD4umr94vlBinXbgsulXxtXwqM59v41ZYsU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: KU2PPFD33A87D41
X-MTK: N

T24g5LqMLCAyMDI2LTEyLTI5IGF0IDEzOjU0ICswMTAwLCBLcnp5c3p0b2YgS296bG93c2tpIHdy
b3RlOgo+IE9uIFR1ZSwgRGVjIDI5LCAyMDI2IGF0IDA1OjI2OjEzUE0gKzA4MDAsIENvbmdjb25n
IFlhbyB2aWEgQjQgUmVsYXkKPiB3cm90ZToKPiA+IEZyb206IENvbmdjb25nIFlhbyA8Y29uZ2Nv
bmcueWFvQG1lZGlhdGVrLmNvbT4KPiA+IAo+ID4gVGhlIE1UODE4OSBtZW1vcnkgcG9ydCBiaW5k
aW5nIGFzc2lnbnMgSURzIDAgdGhyb3VnaCAxMiB0byBpdHMKPiA+IDEzIFNNSSBMQVJCcywgd2hp
bGUgdGhlIE9TVEQgdGFibGUgdXNlcyBwaHlzaWNhbCBMQVJCIG51bWJlcnMuCj4gPiBUaGUgZHJp
dmVyIGluZGV4ZXMgdGhlIHRhYmxlIHdpdGggdGhlIGJpbmRpbmcgSUQsIHNvIHNvbWUgTEFSQnMK
PiA+IHJlY2VpdmUgaW5jb3JyZWN0IE9TVEQgc2V0dGluZ3MsIHdoaWxlIHRob3NlIHdpdGhvdXQg
YW4gZW50cnkKPiA+IHJldGFpbiB0aGVpciBkZWZhdWx0IHNldHRpbmdzLgo+ID4gCj4gPiBQcmVm
aXggdGhlIE1UODE4OSBTTUkgTEFSQiBJRCBtYWNyb3Mgc28gbXRrLXNtaSBjYW4gaW5jbHVkZSB0
aGUKPiA+IGhlYWRlciBhbG9uZ3NpZGUgb3RoZXIgTWVkaWFUZWsgbWVtb3J5IHBvcnQgaGVhZGVy
cy4gVXNlIHRoZXNlCj4gPiBJRHMgYXMgdGhlIE9TVEQgdGFibGUgaW5kaWNlcy4KPiA+IAo+ID4g
Rml4ZXM6IDc3MWMwMzZkNzJlZSAoIm1lbW9yeTogbXRrLXNtaTogQWRkIE1UODE4OSBzdXBwb3J0
IikKPiA+IFNpZ25lZC1vZmYtYnk6IENvbmdjb25nIFlhbyA8Y29uZ2NvbmcueWFvQG1lZGlhdGVr
LmNvbT4KPiA+IC0tLQo+ID4gVXNlIHRoZSBNVDgxODkgYmluZGluZyBJRHMgdG8gc2VsZWN0IHRo
ZSBPU1REIHZhbHVlcyBmb3IgZWFjaCBMQVJCLgo+ID4gVGhlIHBlci1wb3J0IE9TVEQgdmFsdWVz
IGFuZCB0aGUgbnVtZXJpYyBiaW5kaW5nIElEcyBhcmUgdW5jaGFuZ2VkLgo+ID4gCj4gPiBCYXNl
ZCBvbiBsaW51eC1uZXh0IGNvbW1pdCA3NDJiYzViZjFjMTIuCj4gPiAKPiA+IENoYW5nZXMgaW4g
djI6Cj4gPiAtIFVzZSBuYW1lZCBNVDgxODkgYmluZGluZyBJRHMgYXMgT1NURCB0YWJsZSBpbmRp
Y2VzLCBhcyBzdWdnZXN0ZWQKPiA+IGJ5IFlvbmcgV3UuCj4gPiAtIFByZWZpeCB0aGUgYmluZGlu
ZydzIExBUkIgSUQgbWFjcm9zIHdpdGggTVQ4MTg5XyB0byBhdm9pZCBuYW1lCj4gPiBjb2xsaXNp
b25zLgo+ID4gLSBBZGQgdGhlIEZpeGVzIHRhZy4KPiA+IC0gTGluayB0byB2MToKPiA+IGh0dHBz
Oi8vdXJsZGVmZW5zZS5jb20vdjMvX19odHRwczovL3BhdGNoLm1zZ2lkLmxpbmsvMjAyNjEyMDkt
ODE4OS1zbWktb3N0ZC1pZC1maXgtdjEtMS1lNTY1OGVmM2ViNTRAbWVkaWF0ZWsuY29tX187ISFD
VFJOS0E5d01nMEFSYnchbTFZejU4T09QWHM3aWJOMUoxNXlDWTl1OHppbHlmNVA1ZWJJV3VRRXJE
U3hhZk5xdXgxS0t6N0xGdTJZWGswMDMtSXQ2a1NRZk5na1FoSVgkCj4gPiDCoAo+ID4gCj4gPiBD
aGFuZ2VzIGluIHYxOgo+ID4gLSBSZWluZGV4IHRoZSBNVDgxODkgT1NURCBlbnRyaWVzIHRvIG1h
dGNoIHRoZSBiaW5kaW5nJ3MgTEFSQiBJRHMuCj4gPiAtLS0KPiA+IMKgZHJpdmVycy9tZW1vcnkv
bXRrLXNtaS5jwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoCB8wqAgNDYgKy0tCj4gPiDCoC4uLi9tZW1vcnkvbWVkaWF0ZWssbXQ4MTg5LW1lbW9yeS1w
b3J0LmjCoMKgwqDCoMKgwqDCoMKgwqDCoCB8IDM5NAo+ID4gKysrKysrKysrKy0tLS0tLS0tLS0t
Cj4gCj4gQmluZGluZ3MgYXJlIGFsd2F5cyBzZXBhcmF0ZSwgYWxvbmcgd2l0aCBhIHByb3BlciBl
eHBsYW5hdGlvbi9yZWFzb24KPiB3aHkKPiBkb2luZyB0aGF0Lgo+IApUaGFua3MuIEkndmUgc3Bs
aXQgb3V0IHRoZSBEVCBiaW5kaW5nIGNoYW5nZSBhcyB0aGUgZmlyc3QgcGF0Y2ggaW4gdjMuCgpU
aGUgTVQ4MTg5IERUUyB3aWxsIHVzZSB0aGUgYmluZGluZydzIExBUkIgSURzLCBhbmQgdGhlIFNN
SSBkcml2ZXIKbmVlZHMgdGhlIHNhbWUgSURzIHRvIHNlbGVjdCB0aGUgY29ycmVjdCBPU1REIHJv
d3MuIEdpdmluZyB0aGUgTVQ4MTg5CklEcyBTb0Mtc3BlY2lmaWMgbmFtZXMgbGV0cyB0aGUgRFRT
IGFuZCB0aGUgc2hhcmVkIGRyaXZlciB1c2UgdGhlIHNhbWUKZGVmaW5pdGlvbnMuCgo+IEJlc3Qg
cmVnYXJkcywKPiBLcnp5c3p0b2YKPiAKCg==
