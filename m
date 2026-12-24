Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798096946;
	b=Zqg4sV+tvFvtSAJFYRVfWKvRUiedPk6w0EVc4ExiQOUNBmFNtsEKD3prGEXDG19Ha6V7
	 DUdqnfpiUn2m76CWDpRUHpti2Qu1El5fX7juxom+F8LB79bws5Ys0gYEwQYzHHAqzid79
	 SsdlM3nngX5jQJbLgJTH8qQD7xdBBeP5F0fqB9D2sJK2oPy7uUBQFb3aiJ/ODeBq8ejEc
	 gMVxHdF7FmqJz/1I9vtPA5iEp4u5f7d1XUepfUeB29iBxibL1r8K6ljdYFXtlaNn1JXR8
	 dRRyAcE73JN+PHKFC9ztfXBytTstMmV8XdbTP/rWO+y1hp02WpqlwBrw8j8R9JUS4hQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PSbwqsfMtVX9Buex5kb2NYiWsIEmUaDpQ4tqLfZxs4w=;
	b=ogByd8sCstuYT8ttpKGRogSM5TqUXarALr2UGcNuBRYUKiOyZrOjcgL/jR4Z0TilRj9+
	 42je92mRD+p/RQgMf0TPPqsjy2s6ZFszWJf9gjKciBeyhBuAgW+YgM4nJgu4zZ1n699xf
	 2MYZJ9otK2c8dUpKfKMspcc8gPj8B5kdmn3IwyMoy3slkLvWGpcMfgEuxc9uogt0Jxoen
	 nX/iZbkMXJKBpUyFL/k3foJrAhouYHLMfO674YjAsbq9o15ep+r43cho99/PJHAqWvQNU
	 7czxYo9zr+kc2fNrAKoWeDpn9cg1GE5QwdACcLbPF+20A0D3aOmle7JgcunQDvj5LwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=ACa1CNV+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89532606A693
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 07:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89532606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=ACa1CNV+
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO6R7Xd1410603;
	Wed, 23 Dec 2026 23:22:01 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=PSbwqsfMtVX9Buex5kb2NYiWsIEmUaDpQ4tqLfZxs4w=; b=
	ACa1CNV+NSn9dAYhFvRWW/58F15r+g4lamZyNU9s73SfQQfD4K2Byrp1Sb6OpsMW
	QhYCb6+H2T40fGv6G//aZeqmi5KVxaCC0tuVVAu7fjvKU2W55Mr0T8MpXs5f3taN
	M/TyTr3c+/mVe1wDDkEhjGlXv+iYGZ/KC6EJupR5CatX9O7b+/lSk2dvkiM0I6w1
	+IaTT3d690wGu4tFYhrn1pjTuYNd1RQx0BZvPqxVOERW0XJdl5OPSORj53fexCeT
	2M1uPmDRWlBH6HlUJ4AnVWnsluPkmJISLFxxRuNTusdaAcWdUrDiZNtxOLv49lmo
	XDt3q+2umYY1vm5YPY7PlA==
Received: from co1pr03cu002.outbound.protection.outlook.com (mail-westus2azon11020135.outbound.protection.outlook.com [52.101.46.135])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jntajncwf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 23:22:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rs0Kbj9qUAzad6Xs0JpISWFRTaUYAgbdY9mXKYwSpl2T8clxNX2nM1pRew/ALbnhimN8eP/v1SWtnMnqo3klHP0lzyvkm01GEvzafVR5EKGaJ3df+dMQos1ojrkAjDpMXn3U0qOx2O4AjveGimFC1Q4CaImL+W2MCY3gZkV+f9OS4g8sUOlnFbxgQdkum7O+Px4ado6XgmFz70OuVxHihgyDAdR3+TtSZ+RzUKwjl54gzD/Y4BPCpCWuzpxulEn5adB8uCOm5nWxzK7DbPBujf26vWXiTtzCRtdGP364siUKhkqYLT0aHRaDsdTK005WDdO7Qdq/oS/nJlB4xYS22Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PSbwqsfMtVX9Buex5kb2NYiWsIEmUaDpQ4tqLfZxs4w=;
 b=F7uJFbow49wrKE/VUZVymHfJllEt7W0ANBCVyzQt41yK2pOzNC8dHzBqW6Pe/ZBmp/Co64IcBFbJ/jlVK5qWk0UygBNkqqEx1eKu+KQyVcTyBL4d3IeN6SRPbTZdAD4QeLxF2BsE8nAS54DGKiaG+4GtLKLHY66BpCK4vqBTu/h/qEN4dMRekyPB6pmah89NE2is7V/S5ayogw7vP7X9dQA3qVZ5XMh2wK9znPtQsKoeJc3I9EoeK1QwKSy5eCJ+YG4PiXjaHJ8fVmjGMJaQT1fpFMDVNNI9F5SBVnJOuptOsWir8kVWFbis6zGdns/qfrSrLob3QqkZLw84wi5CqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from PH3PPF4B53DB4B3.namprd11.prod.outlook.com
 (2603:10b6:518:1::d1d) by BYAPR11MB995461.namprd11.prod.outlook.com
 (2603:10b6:a02:8d::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 07:21:58 +0000
Received: from PH3PPF4B53DB4B3.namprd11.prod.outlook.com
 ([fe80::ebac:1089:5b76:b8f4]) by PH3PPF4B53DB4B3.namprd11.prod.outlook.com
 ([fe80::ebac:1089:5b76:b8f4%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 07:21:58 +0000
From: "Bogdan Codres (Wind River)" <bogdan.codres@windriver.com>
To: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
        Borislav Petkov <bp@alien8.de>,
        Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org
Cc: Bogdan Codres <bogdan.codres@windriver.com>,
        Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, iommu@lists.linux.dev,
        Baoquan He <baoquan.he@linux.dev>, kexec@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] x86/apic: Do not use virtual wire A on a non-BSP CPU in disconnect_bsp_APIC()
Date: Thu, 24 Dec 2026 09:21:34 +0200
Message-ID: <20261224072134.900033-1-bogdan.codres@windriver.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <sashiko-outbox-286649@kernel.org>
References: <sashiko-outbox-286649@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR3P281CA0163.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:a2::9) To PH3PPF4B53DB4B3.namprd11.prod.outlook.com
 (2603:10b6:518:1::d1d)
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
X-MS-TrafficTypeDiagnostic: PH3PPF4B53DB4B3:EE_|BYAPR11MB995461:EE_
X-MS-Office365-Filtering-Correlation-Id: fce23b6c-56f5-4f2b-a719-08df618e986c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|23010399003|366016|1800799024|7416014|376014|52116014|22082099003|18002099003|10067099003|38350700014|261021121427099003|261022075727099003|261026140227099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	xGLFF0RlR8vAjSuUfoG99KtRPd3Q/XPQF+slM99xTkqTOGfnrjYOVUUfTzTel0Rryu9kYlMBCIVVpWdCauBvz1st4tMjbKVpf+tgOL6md9JV0QcKwb6/jOeZnPIH8FXSmA548WWDvT3a92tMB0W1FxCaKbFjqpuawdBjypaRbpRYQJED0WU3El14BHri4kGIsjGZ8dDz7Vwt2z2qrVr/excuzn6nAfN2tpFVa81u8+mv+tBJgPnCRtR/mebFaZLOiHUWRc4X+EVbvkg63dwrAAJqseIp0YpvBecq3N0TmDTWNJrBKGqzS13rN+2Z1/JCeYaGt6+XvlhBSKOJ4uauFafVRo4sQTtxmTzu68mAEr+hr1W0PHx5Epvz/KzeLV6vaG6LXrDcxuSXhvYj9MnurE/t/hdBm6461wMwci+wLZF8w7tmmG9Kf2oIhF/4Y19dOgAPedVJmqBhmvc0vADxZYiX+6CjyKx1xB2YnHCuvXMYHSYz30Gn22T0dS2olTRG+Dk6O/uP3J2ii+ZOVdAKE9zdAnrIehThUVxwt/HAMkFlMzlEhpr4QHx4xr2avpcKZ8WctYrPFNqrCjXaF8zjDoUCAc0oQfVrE+gosnf9ZUIcmIbclUuaz9vTxg3LEhlIh1VTFOUYJe28RzX0EDo/MuPJYbWq6SMtKXBBor9vSWSFmO/rNPcJywKJS9d3iHuDZJhdEAqNWnUR5jxGOFGfDjcClnKiCCgVdbSnhQ+hYmU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH3PPF4B53DB4B3.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(23010399003)(366016)(1800799024)(7416014)(376014)(52116014)(22082099003)(18002099003)(10067099003)(38350700014)(261021121427099003)(261022075727099003)(261026140227099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pNzepqwCADWv45SH7kvihUQpWEprtFs2Kn9FS6VWKJJsXTdYtQsB6dBKfI9R?=
 =?us-ascii?Q?bBeuGdrvYXhwKReYmt71Yt7UyiqIax4y8NjGJwHuagf202pkHajyj9GgVt0A?=
 =?us-ascii?Q?FyZI4GB4OILOkIs0C5jppOZ8jBCRhgqARUgU1tQRWQ/52Pqz+x75voTDJ/MR?=
 =?us-ascii?Q?ufitYHJ7NwCfbD6IwzP3D+PsGP720d6TDnbn7POgf4gy/RBJVq+X3t9+fKv8?=
 =?us-ascii?Q?ZzYoD3fo0Ux9lfZFAbUDzSQsZ/5GflA1EGJxAHbBi1k4NEX1E+6QBEjGR1S0?=
 =?us-ascii?Q?6RqPfhWc3t96bQfdVK/je2TduJF50WxCCtqAviQe7aMvuJ0LXk2QGEGUl+Ub?=
 =?us-ascii?Q?iTMqeP7uuEMCFFNbY7MTgJCsCHpm8XDkRb0V6GIGtyurnTLNKAeIqFV53/Cf?=
 =?us-ascii?Q?nKbZRT6CH78DkzFm3wYFIwiEIHVZaTfMVJ/oaG8V41zgNDe6tjUmM7qKe2c+?=
 =?us-ascii?Q?LrHrikaYVeYpco2u6Esl146Bvs1jTF80XuqH/QZCSGxch/IXhQpimx7+IOu2?=
 =?us-ascii?Q?vbLBdrDKXb8OpkR81hE1i0UvSGg1F3YJIyn51VZUkWZAT+zAqb6UBWGlzR/I?=
 =?us-ascii?Q?ilQMA49fffNluOnzNTgwEaY1vQteI3MgcmgHP1KMB9l3O8mOeSTmYEGbxCO6?=
 =?us-ascii?Q?4R6EXICtxfyeJYKNRBYToW9a94CxMCp+dRntvFsFh5vRXbpxXpsQ+cl1jGUL?=
 =?us-ascii?Q?209n9iIROYk9wzSMX+DATz4nqW7kP1xGDicOdWHkP+E8EYdUkGVmVjrrwErH?=
 =?us-ascii?Q?mfnWlfDfQROKdz6cjgO7OeGvdoGs06IyU4W3a+07QDzvfwBG36kLyjcg7ulK?=
 =?us-ascii?Q?A4r4MEYWqh/CJVLKTXGYFfAxmfn71ft2kR8swSY87L68uRNu5FJNdnnaJwwt?=
 =?us-ascii?Q?JT19qJR1pLVQWlW8siwbP29feEkbEQHL3YCeGv5D61otto+S1ATqBHBnphHk?=
 =?us-ascii?Q?1nRYvjhUpUopGtTpl7flSYgTSt3qvIigoUykm/zSTgwVm252dCDeK0HMJqQr?=
 =?us-ascii?Q?oGSJ2lg0s1FmDYx9Lv8H9WOy/LOYWJ5Gxc85lqQtJx7A0EdCmC/T7nBnk5Av?=
 =?us-ascii?Q?X1U2CXmYayaLM13veem5Kbmt8VvMmHU+SubnyU/w7ffWbV21KEHx9RFvs4Yr?=
 =?us-ascii?Q?f5h0cH9bgZyT1GfQ+MAvQnh/SVcGJC5hvvyobg7jZ7KMCyyG//VUe3NcIXTP?=
 =?us-ascii?Q?llVmJEg1WCny0WPxEBG9nvSmN0KhI6n8pZzIU6C0iQqdrdXV8z9H3bvVcZZl?=
 =?us-ascii?Q?qmtflUsEwwJxOkGNl6X5f6Vnlzpi8LRoseBwAZRusbU1/im3XwVHEo/HcTWL?=
 =?us-ascii?Q?BHt2B3nsO8cpAOexLtdNozCPNf/rnaAznNUO9AMyWSh9EtjdhdbWEDtluQej?=
 =?us-ascii?Q?kKzwVy372VlXVcjiyKhsCetirHaU9k11l8Nxt2JuESJkyp5HSY0YnDO49ouT?=
 =?us-ascii?Q?mXQJK/JO63uTo/C4rCkaGDrNrh3NdoDAWaTzXYeVyZwRT6Y/XmqVwVDAQolD?=
 =?us-ascii?Q?mbDGjYVtVMXNkrjj+uM54BtZpPNYgGKd0WpsbPdf5bchsFbqS9zKdl/PHGtt?=
 =?us-ascii?Q?w0F7W6Pj2ZbKFG+w0ClK9T6lerdVBq61/zRxmMLKWxspd2NDDR2ZbvKiK6yD?=
 =?us-ascii?Q?4dwzMoR2XfFOGEfWu958uqEFDx+QEt7b34/6nTQs0ps0L3GZLpTUXawl/PEQ?=
 =?us-ascii?Q?1IP4q9IAljTmdyusvi0XG1G3iIyOZFiSDX5TRvOn7vpUr/Dw6XQ9syrKxtx0?=
 =?us-ascii?Q?+GdxqLi7EOilmkdp4i4UbR2M6b+CUDs=3D?=
X-Exchange-RoutingPolicyChecked:
	PfkH5dF1JIutUnWdPSCntB2pWadLVoiX1uusfHOCnPk6dvcQiz3b9O5SHZ1nimBKtNuoFYwNzNzGQ4ljNly2C5wY/D8y0oEMa9Wuk1H8JocfvA24Raleo5Nq4XmLyrwXiRC1MP6tesoDRxhn+cxEVtjJ0GGcbFvq7/s/IlVhD7r/6BmgNGkM/O2YvDfG29eo0h0tOuN1c4QZDsLxqr7FrUbpQ8PQ1ut3ftb0y25ukHHR56i278YywrqG9w390KsRQbj1QSx7i0J380GCanS8CoaYRaAUgxhLtg46u4htt1G+lRNfvSBZvcCy3l7jwFk+jAAtQBMuG3OjpsB9mIJyBA==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fce23b6c-56f5-4f2b-a719-08df618e986c
X-MS-Exchange-CrossTenant-AuthSource: PH3PPF4B53DB4B3.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 07:21:58.2782
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gCpM1evlsBjupETgcn5kplBrwQolYRV8YyQvD0hBVLMNrrJjjKwKwhYIEqHewjUad/SybQOWd+iaAe/1YkVsxMhgc1TXhMl0cGoZYeXevjE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR11MB995461
X-Proofpoint-GUID: df9nUxaZ1F4BRNU_igpztalzi2L2SeEk
X-Proofpoint-ORIG-GUID: df9nUxaZ1F4BRNU_igpztalzi2L2SeEk
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOCBTYWx0ZWRfXzJshPK9qJXiH
 z/p2atM7+jEpMADICrMxd8RyQmG8SCBChbYjk465rp3eTF+E3oBFibjTq+zbRRlYINIWLLUZU8w
 3USZ4oTDBS+cn3P533QawujdXx3bP88yJPDtuW50wiu56+AA8spy+XUugm7HGKH5yuFprnRLgks
 ThANuRKJpEhHTk6s5UD46diCt/cRk6O+uuhJZfkmJafHuE2yAkfCUyLZrIkNJZ6RQWinrYIW5TN
 n/JmkYhsLlwmdoW9dKIRKhXqdR9y4X2XTPd/EGc4h+XXa3mkVHRbq1wVBx/AgH8qder8d5nDej1
 oznjIbV1Zqc03SLn7TOIkLaOoqgYZKBsC8WV9YhHkYO2bdofsgbSVGgWtLHoh+0yR9xNdBvIL4b
 jZMsQza7v7alEe1hRlbqa/hJeQCC/cmtqMNeSclau09ZXrK7rhy1RVZ+wHzozSf35mr/eF5aP/u
 bNi0BzhM/2hZPEzpaww==
X-Authority-Analysis: v=2.4 cv=e9aT2qp/ c=1 sm=1 tr=0 ts=6b2cc819 cx=c_pps
 a=5R5l3xa2V1v4tL9kvXelng==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22 a=Kpoc_NIpmKneDFJcB8UA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOCBTYWx0ZWRfXz3d3dU/R5732
 0KSQW0JHh2hojxrQSJ8bh1rKezIXtqPvZpNcluJAoA4BH+Y8SikNsZPqNQ8VVoFk2JBB/Nx08qS
 XR6zzHx1G5QxwvT0zQNGs8LEfbK1Z+NAVLUd4inbEvcJvtuqhhuo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 malwarescore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240028

Hi,

A short reply to the automated review of v3, so that the answers are on
the list. I do not plan a v4 unless one of you asks for it.

1. nolapic on a non-BSP vCPU in a KVM guest:

   This is a real side effect, for a narrow case. The 8259A INTR line
   is wired to LINT0 of the BSP only, so unmasking LINT0 on another CPU
   gives legacy interrupts only where the PIC is emulated, as in KVM.
   There, a second kernel started on a non-BSP vCPU with nolapic, which
   sets up no local APIC of its own, would no longer get them, because
   lapic_shutdown() leaves LVT0 masked and software-enabling the local
   APIC again is what lets LVT0 be unmasked. A second kernel that uses
   the local APIC, which is the usual kdump setup, sets up LVT0 itself
   and is not affected. I have not tested KVM. If you think this
   case matters, I can add a sentence about it to the commit message.

2. 32-bit, SPIV left enabled:

   That is correct for the reboot and kexec paths on a non-BSP CPU
   when the BIOS enabled the local APIC. The crash path, which is the
   case the patch is about, calls disable_local_APIC() on the crashing
   CPU (kdump_nmi_shootdown_cpus() in crash.c), and that software-disables
   it on 32-bit and 64-bit. The patch only avoids enabling the local
   APIC again, and leaves it as lapic_shutdown() left it. It does not
   make the 32-bit reboot and kexec cases worse, but it does not fix them
   either.

3. A question about the approach:

   This patch fixes it in the crashed kernel, so it works with any
   capture kernel. The alternative is a change in the capture kernel:
   the 8259A handler for vectors 0x30-0x3f would also acknowledge the
   local APIC when the interrupt arrived through it. That would cover a
   crash on the BSP as well, which this patch does not change, and it
   would not need the BSP check or have the nolapic side effect from
   point 1. But it only helps when the capture kernel has the change,
   and it needs care not to acknowledge the wrong vector. I do not plan
   to send that unless you prefer it. Which way would you prefer?

Thanks,
Bogdan Codres
