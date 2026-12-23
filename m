Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033562;
	b=xqeZl98AnmRnvq727+LV2Xf7zzju0RUHNLHkaJtLKzP6zEj2OmIKzKWwzmfKlnb7K/eU
	 6xB8e+TahrnSuO9IdqoWmW03jtv3qRwXzskW5Pw+HrFq8fCtqRiZOb0elPReoOgJVMQo1
	 6nw20S90Epwh+u1ozR/x9yDvwOLM4KDTMDUnwUIjZyWaOTSLUR3Ga/SqUglX+7bpceVZc
	 KqNoG6mDeGa/ydiujDV98A3XPEqWvInEIxy36flLA9a84QBfeXhQ8NKFHydVavnha5BvB
	 FG8ItMFaxDAjTNrqtXBDsZ3jkZ5GqgkFBDesRONG66ytOFRCw+uZdXNM7jhK1agbX0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033562;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
	b=VbsApVRRyaoAGIdXCJSQcExiOFmR4wBFMExbRy84kuAGH87afMow3PJCE2ceTc32CsCr
	 dWJiJ5exrEvyInDr+WJalmBGHHlLTmhgwgxYaf4VYPe24swyCttRx6Z00VNWYYoKWWsFl
	 kURrV3ttR3Doz9ggLS0oHJ63PAXQwAIRyu9wtqVFrIyqTCOH4pAr4DrYdbuQf7JiKPl5e
	 ak290NgBaBuRyH4Xa3RWtz5ELMyo58uv0+JdLj8ueUCaL/3ux6O+cT+cCfMNAnYJHFSZ0
	 DYFHHAxqPMImu2/DTStaTo+qWoONEDpgZ3bE5A5Fr8e8BTs3diqVHICNFeDNfpZZwjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbAdYbwC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC8F1606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 13:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC8F1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OU3czHt8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WbAdYbwC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCaYZd3452479
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 13:46:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=U3e5Dbj/zqgQNTQLPezCf9ZK
	b6zxL7GCfL5fecP3dEE=; b=OU3czHt8NhLqUCTlzmgrtddDshBEbByP3SeBx/kt
	3qsP3tIekYFuczKJXd7FFjTOQ7IOMwRnUb6ouep2PYVMklAfvR7MdF4AHldOPMGm
	Kib9VlOsyeSCKND0ckwuHVuN1EE/iEc0TtRvAosz9jMOVWTfd7+N5KeHGvCRyRf9
	NhrUY07u+or1SSGs9TT9DD3zpGAQ8gKlnaIzHROKFU5XEsjNe4lom0KE/LoTWMd2
	EdRGmqDhxMnJa4d85bRaRXfftdXGNUxxl73xQD4mrRZLwrwG9lEOR4vrYKLW5fzD
	E3enikSjw+ir76w+ELL5+SUx8UlSnwXhyMLs0CBXOI1Evg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr6c5t22h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 13:46:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso387665085a.1
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 05:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798033560; x=1798638360; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=WbAdYbwCxVVyampuZYZjwvYM/PIlvjaMCtYhVnJUuDnlDfj7NXldjgr2nrmHlN/5/Q
         di86pj5AG1Zkf+xl5MVp9J+0DPVf1VG+KD9YJV/CipiwZC0h4ht8xLbjbAK7R6Xp1TWX
         2BbXUyjyNqd+CQXwG+qM1TdX46zBARkcjJrWdXqWO0PUlB4uORSm3OLJx7dom7GNool1
         wzOScAdn9Xinn2LC1m+2WMO2ae43xxSOd3vraKVq2u5DLCbOLmTknpQZ7GeNE57jh0XG
         KGD7a2bA00NOINzwCBz2PxA3udUDga31jSQBM8Kwt2/B8Hklrr4xY2GkXLOzUZlulrQ9
         tf6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033560; x=1798638360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U3e5Dbj/zqgQNTQLPezCf9ZKb6zxL7GCfL5fecP3dEE=;
        b=lJqiYtwHAOEgb5kGxC5bwFk93WqQ+VmSRpipYROCEWKnIG6Ra98qVcJxSvwFjMtvQD
         VfKCFLpun1v+F24wGOkQKknZ4jFTydozQ85MD6XiOaLNRmuUqg/7MEx4LJA4A8HTC0N6
         /WTfMIm53HNBgoTYLBj2t+SVIVSX6hkgqcRmfGVLZgwUFW4GTiQJCfqUhf5gWkFSZPXS
         O/LtIp6DyzYiYW0ISUy7n+z0s0t8gk1nyFsBXOxh+FrGH+bw41aeosh06MS7ip+sl4pT
         IBfUOL+Akn+reLdKcwCQglP+C/fXixnLgVngSoQDdSfp/j8zRvcwU90is1LM1V3fIqDH
         P57w==
X-Forwarded-Encrypted: i=1; AL+hErH2kUC2noMitBPA4KywGjllEdH2/zWN1Y0XME/6Td2x6BDGtMCSIBanMtePy1svdEbX+DMdqg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE/HcpNEUzIzFd2oZWLc1m/a36p/R65aMS7tbRtCAKzGOR3gCJ0
	kvoBflBGU9iQgSUlzVupSi3KP15t1VSgdhAOJuGU1PvwgpaA1aeEjGobnwkhAxBc7Ouq+fS0N8p
	PMHX+xxrZyuLTJWANG9Cclsq2q0atinpMFl9uzj2rIT0Ox/Vu2WCV97ApSA==
X-Gm-Gg: AZFdTZf+dv6eAHkDw3gt7Bd29Q8uy/0kQiVtFjruQ3qDN+rW0Dl4XM4GwwGW/kCy7c8
	n0Ep+6r5Vrp4oKb1y6A1CeSFHbmBFJVFSxYGF6R6+G2rgAILCfe36p7VRO3iaXQBUsnpqgYlZlN
	PSMthRK48A5846Yl1/F5TwqBwG2buyunpXL7sAQdUzZ2dQLe6MTrNPQL0KAxWjwC8StnKBTdHac
	AQE5W37qxjBYcirnMRD1LmKnjowO2LMuOJz0BO0TdXz3/+Ved2GvS9/IQcVOvAIFzaPjubJXyOU
	m3N/PbXsc1zCouQ/RxjjqXgC+zDzgbmrJWGkQICjyrGDS89JmYdCkf6lxdnQo93Ma999amqhKqE
	3JcZwhw5kv/g2xaF0iwJZkhkSlZYUyBmEtwd0yFY1p4Vka0H+WGx5WLxVGjTs8WWADXSLzEj+Hd
	vc9Seh8oJV8AagqM44cEcSSSovyAbD0+eu1n1y2KB+Z1aPUyKViIvKk+bCtVpqhg2vLlYfZbzu
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007653385a.53.1798033559750;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
X-Received: by 2002:a05:620a:45ab:b0:949:615d:c79e with SMTP id af79cd13be357-9562be12230mr1007647785a.53.1798033559237;
        Wed, 23 Dec 2026 05:45:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada1c7esm31816711fa.8.2026.12.23.05.45.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:45:56 -0800 (PST)
Date: Wed, 23 Dec 2026 15:45:54 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: EMCP333 <emcp@enser.io>
Cc: robin.clark@oss.qualcomm.com, will@kernel.org, robin.murphy@arm.com,
        joro@8bytes.org, alex@shazbot.org, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, ulfh@kernel.org,
        luca.weiss@fairphone.com, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        m.szczepaniak.000@gmail.com
Subject: Re: [PATCH v2 00/18] iommu/qcom: implement support for instances on
 MSM8974
Message-ID: <nfasbkd2ntcfafyegafovkctwozkxyxih7r4dznfq4ygnenw5l@2alxhwaks5bj>
References: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOY-3nA_eWKTXwdg2pGTOygFbOgfAgQeLeyVeXLG8C-tSp73Dg@mail.gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfX8Ro1kMK4CAev
 NSpZdYucHPf4SZadz8ybuBuf9PCX5/CNfKlk3VnyUeZ2osdlgpKyyztwdVyu+I7WkSO6JNaDhm5
 RjbGQEG0j/L7t7AvRAgp0yqwiI8l5Itx8gZBgMR+N3/zfayV/xtMnquAKLILgObZKhvLzarGlA5
 8tTTfkx2pzDf9yWMNI/JIyKADBIRb+gJMbrPf1DJDG2yrO760lgfWPjY3Gy7AMlDl698S0QMjEP
 IfiSGNR92HenM373m305HRPXhPII53vCJR2NSmlD2vlD5q2+f/zFAr0xSGD3N/bep8QyKXH3sWi
 dI+M2+Vf6cOWp47l0axG9RhKvs7dH478JNVChTlM03o3zELaIr59StxISMUXpCF3Mmn4uUWD9Pe
 U7PHmXq/k0sRH/oecXWmXBel9AUBxyVrQzlQz8NJ3g1XAQSbHupF2shsQxeS0zg1gacRxJoD0Pj
 stotzdYnN6A/v1EaVng==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1MiBTYWx0ZWRfXz7vFaREBQOa4
 jlh7zjeC0Mpv4YOjzoOc1TYX8G7f2WKy55ZclIEFs0cNvteqqYgO83qzyK4NXi/DwjKqNntRlkw
 lLxkG8KLrwNfjAiV4tn5n4FnYGozeA8=
X-Proofpoint-GUID: pFUEuP7MxL8ip_9Vu_IK-usAOdQbBtKn
X-Authority-Analysis: v=2.4 cv=RbYFmFtv c=1 sm=1 tr=0 ts=6b2bd098 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=URf5bIb_Zgx59AVafXUA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: pFUEuP7MxL8ip_9Vu_IK-usAOdQbBtKn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230052

On Tue, Dec 22, 2026 at 04:08:06PM -0800, EMCP333 wrote:
> Hi Dmitry,
> 
> I tested v2 of this series [1] on an LG Nexus 5 (MSM8974 v2.2, A330)
> with next-20261221, your a3xx CP series v2, the GPU enabled in the
> hammerhead DT, and some unrelated Nexus 5 fixes.

Thanks for the test.

> 
> Display works: the DSI panel comes up with fbcon and a Wayland
> session, and it survives s2idle (with an mdp5 resume fix, sent
> separately).
> 
> The GPU works through its SMMU, but hangs under load. 30 second rounds
> of glmark2-es2-wayland at 800x600:
> 
>   glmark2, autosuspend delay 500 ms:          0 of 4 rounds hung
>   glmark2 + mpv, autosuspend delay 500 ms:    1 of 4 (1 hang)
>   glmark2 + mpv, autosuspend delay 66 ms:     2 of 4 (3 hangs)
> 
> The GPU SMMU reported faults on two occasions, each followed by a hang
> 3 to 5 s later. The first one:
> 
>   [ 1142.074228] *** fault: iova=         6fefc00, flags=0
>   [ 1142.074285] *** fault: iova=         6df9640, flags=0
>   [ 1144.944635] hangcheck detected gpu lockup rb 0!

Please make sure that you use the latest Mesa, there have been several
important fixes for a3xx in the last few months.

> 
> The other two hangs came within 12 s of the second of these, with no
> new fault. After each recovery, adreno_idle times out:
> 
>   timeout waiting to drain ringbuffer 0 rptr/wptr = 0/1682
> 
> Runtime PM seems to make this more likely, but is not required. In
> earlier runs without the a3xx series, 6 of 10 rounds hung at 66 ms and
> 0 of 16 with power/control=on, but another boot with power/control=on
> hung twice without the GPU ever having been runtime suspended.

Interesting, I'll try taking a look.

> 
> I have not found out why the GPU accesses these addresses. I can test
> patches or collect more logs.
> 
> [1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com
> 
> Thanks,
> Erik

-- 
With best wishes
Dmitry
