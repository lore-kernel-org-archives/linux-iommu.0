Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417205;
	b=dNHSOexlobDwN+zGc8o4vdwYB9ZOGV5+uJgxIcePTtzLSRG5U+wfBpFsEBX+KNA+WmjX
	 7Rr0X0w6DroyUQJfoOkfCCkshdKkEudv2D5bmsMpsBAkRywnJu7S2CWqVQWKIoauCOhh2
	 ubk59ELBeloslddKLf/44c6w+x4QFKsU3QB+3ZZHhaSrQCimkjDEiVpjGIigLWRI1StJV
	 aARIJ3UwSg/U9OL9JWodUuZo8TpGc7jrzmFuNtGuCv2MHX0sNKnzTmdrYm7ud4Mq3zxXH
	 wLHfJ0KIi6BTkixF3gBuXwbBypFWy1G/Q2hYofDyn3Nc3JXPLt61mHmntecR68iz4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417205;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cxuQEJMWl/qiCQCRWMmGN1lAfqh9deKGXJ0ER7cAep0=;
	b=Me2VbSkq36ZeboWaBNK6ZO/2VGAbiEfQkxWvJtNPIHvhbsSqJXBEzloG8zfKAVG0hqFj
	 dwdu93mczwuuJN0o+Mc1AuuN3K+TGJbdnrkkF3GVsEGV80RRlS/azmtvbYkUFo9Wcbx5X
	 fPbCvJq//Kv9cEvQGDziVaoMoRuLyO43AFtTkQQXxKHuBudfI7ugbFUtMmnFJmwgRipHZ
	 rkOjAG/XG83wnT438FOzMosooA0xo5Mj16Z/tX4plvdgrp1FNEeD9+QxpMMAzbfqAOhOH
	 r1PkiPOEoKATrOuMHIcJlCjOT/IpzinNLU/WVrUcLiCZZQfYN5q/teFTTVsP7m8sA4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="aGGnMz/7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pqz1QUXy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8FE3606A68F
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 10:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8FE3606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aGGnMz/7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pqz1QUXy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG9XQnF2646407
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 10:33:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cxuQEJMWl/qiCQCRWMmGN1lAfqh9deKGXJ0ER7cAep0=; b=aGGnMz/7Yx/d+cq+
	z6xY/cVNfA5mtWOYFDlU6C6KwLamiqlkDEkfTWEkJdffDA/6RQ/w5f2FTC48yobG
	Nh8kSG0GsiAj0xSHxLsg4nXqYlvMTlFi02Cp1N8QAcRClYEArxSDpX5CiOdUX7Hz
	oEx9673U3XcKHyXCmWq/HM5s9+7G1oCTtfPlE5419vJQbC9Gj2qPDXucNmO31Tf1
	8ugWp49viErLOy7g51M+rzwEvAwjEK5tBHyzAgCkCTWmpovC5k3l0oNvxjWD9m48
	mRHG4Ilk5cKlMeGkukEPsAZIhC9hOsFQHFtGkaV2UVFXO094N7kboCKrAqvaRGLV
	I7UEHg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46gb7v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 10:33:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55f803d850aso29213541cf.2
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 02:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797417202; x=1798022002; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cxuQEJMWl/qiCQCRWMmGN1lAfqh9deKGXJ0ER7cAep0=;
        b=Pqz1QUXyDu/x87nZd9yT2zCaiLQRKqEFFBpK63T4Z8CbxTMuWDk1ZcMnzbPFgIi8Ep
         VdZuV12DVTNV30hpKoQYjRjw9byY8ImYHtgx4WsTv0hXrXae7ZXPqpKAenaJdmjtzAWE
         RWDytf0oc8ZIqg20bl6GwzOVw30VPCk5wvB0fzfqjwtIFFdQpFbT7ZltrPmAm683XjcX
         9MpxAEf5MKA0rzDWN8YTduAAM7csmRvxV/YrUlh0Sp9hPO9rPB8LEw/rszoWqlEqNbD1
         B+HSP0ko+EQZdacgpz5ou5mSwAJ9LtVKieEL8IY6JMI5RcI8gtwvCJf6G7UD0HD0u0Jx
         zXDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797417202; x=1798022002;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cxuQEJMWl/qiCQCRWMmGN1lAfqh9deKGXJ0ER7cAep0=;
        b=dDMOokxM5HwzwgumeVkxmEsx0pyhePv6+GGWfP7lYdRX+AlTmLPqC0DFKwGEOXnecg
         PtkaLuaGQ8C6sUA5J03gUejljMdhKk8PGV6Y4xbGFG17fuS5SsbyLqDKRRkf6qI72E0n
         hbFzfD7ZRuMzKqMFXU1spYRt8bZ51tCOVFscjnVSNLt7tHqn7S3ADdYU8pzIS0hQhTlX
         53Z0uYj6d6fVzU3W/MtaMk+8vjFM3AHO28QpzGKo0oBG7FX8IgVv2hMWgEf0rrIJ0e08
         2y+Qx7ivlvc0nfNwRQbn3xlyj3e1W89Uiw3/ZZ1HlMSQh4nXCL2Ivw7zxKUtzN7r8fF1
         yn/Q==
X-Forwarded-Encrypted: i=1; AL+hErElhw8CNLsjtsqyoxExuuiG2VHPkvNalU+EedqLy/7xmKTpnhSeVazbSEm23H4hEmNKrkM59g==@lists.linux.dev
X-Gm-Message-State: AB4q+uH64+ZArk9V7hXmhMur1IRKf2AAcvC8t591gUhqdCNWg6J3auEc
	KO8nJG0WI7V1SykhmL3fLeQ7uGVuo/nSDnXwHsSI/hvMr0O5uasUv0fvAzJ+HDZM/5RzpFLx4HY
	5g4rwor7njnSu6H6y+L2Dow33weisC6qiYDjOsUgkFrdeX3ux3mTWub0C1w==
X-Gm-Gg: AZFdTZfFxUhaf/gsGAZ3z/9BJun8UTxzO8JVfnRTfozYrmbv45LxrdUbgHOwlr0nlzK
	uY//WJJ3YDmbk3LYu5MvyicdPaNPyFnHZ1wESE7YiYsDYHXPoVFixBEroHTwEWAYi+46MYxBJ9I
	+DwXt7tLNEkg6lx1PdSUn708dr0Y9hrW3R3Kyv23773N0uTqFCvcACM/YHfivXv/E3DufPNyNJk
	bQ52DaKGm4u6SNex8ZFjZm9yh244n6DNc4nLFFYsUi3H197xPvHlOgLgZzX0i4HO8WfHf7AuQlj
	xNewI+Tu7JorV6ASu+QTzhletFREqATzBSG7MAvl7SwARZhndbA28MU81MVqtJtqF2Thsd+Jlve
	uRHSaTok6Ul+77oCU52szND7uE2pzJ2EdWTrnMGua02TcQlhBpfSHnZLmNspuDl82Ojx7kahB4F
	VURxL5i3G2C8DiNKmU7gbnrvDbeit7Gh+nDq6hsIYO0xvhAm1kReSLnOsSzDx/vUDuc04bScTj
X-Received: by 2002:a05:622a:8d0c:b0:560:2f18:63bc with SMTP id d75a77b69052e-5603dd8d066mr30829861cf.16.1797417202084;
        Wed, 16 Dec 2026 02:33:22 -0800 (PST)
X-Received: by 2002:a05:622a:8d0c:b0:560:2f18:63bc with SMTP id d75a77b69052e-5603dd8d066mr30829511cf.16.1797417201452;
        Wed, 16 Dec 2026 02:33:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9de99526csm5554541fa.27.2026.12.16.02.33.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 02:33:20 -0800 (PST)
Date: Wed, 16 Dec 2026 12:33:18 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        =?utf-8?Q?Micha=C5=82?= Szczepaniak <m.szczepaniak.000@gmail.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
Message-ID: <iyus27b47mkkwmaycamr3o42xrbs5us4br57k5mzdov22pcnvf@g55sx7n7d4po>
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b2268f2 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=T1PPwgBEAM3PEUEDE-oA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: loeo26NwzSvVo3qhRMprFQnkDBdftVv6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX0wD4d49cNMMU
 L0rob+V6QH6ZWl9GXOU4Fn+EMfwfLs98fdhv9QER07W1kAimmdEwKS6O8NGGf7u2kHc2mpf3FeU
 KxPTLr+4x8uVLEktSoulTKDgh1orA9o=
X-Proofpoint-ORIG-GUID: loeo26NwzSvVo3qhRMprFQnkDBdftVv6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0MSBTYWx0ZWRfX7mstFHgAP3tn
 WafKsaoJ7GIc8nB1H5E0sg+Mt/0LAF8F0lo0LswKssPzNCzp8ds/5zLPnYKPvsCNTmtKCeagdB3
 lRCr1jTD+X7zJipg6yCtY/DFRvY7/MXJBi0D6UMvkfNytxLljO5cbYAeKFJJe9Hcic1gO99DH3n
 771ZS9MOem0m/fAXAiky6Jx8y9tbBcPSuld1K0TeGdIeulhCjF/eAE+tqw4c+8CKu7jqgpQcFgr
 O0jssQzZoTt6VJi7CF5ztk2QD/MaYBVCem/ZIT6UydDmfXtDZLrQDuzGyfqUUNQZ76yZ5pXu8og
 xG6x04XEDEcu+8j/fp9OvGcU2pVqgB83annAIFdXcum5vspTJLpnZYaecXUWHU4dEw5CxH8W6c6
 cI8kIO/14paUmOmJdXgtbdan2gfumMuZH6ZYCEpPMWw63/NTFomaY8FxNlW4zErnpe/pVwKtvAs
 hZTAZ2BbOnLtZFe91sg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160041

On Wed, Dec 16, 2026 at 10:33:37AM +0100, Luca Weiss wrote:
> Hi Konrad,
> 
> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
> > On 12/16/26 10:03 AM, Luca Weiss wrote:
> >> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
> >>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
> >>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
> >>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
> >>>>>
> >>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
> >>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
> >
> > [...]
> >
> >
> >>>> @Dmitry: I still need to try your suggestion... didn't have much time
> >>>> for this platform lately :(
> >>>
> >>> Quick self-update: tried with this diff that I made a while ago and it
> >>> works much much better! When starting up kmscube there's still a hang
> >>> but after it works.
> >> 
> >> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
> >> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
> >> that's the parent) is what's making it work (with that initial hang, but
> >> still)!
> >> 
> >> Dmitry, any clue what a proper fix would be?
> >
> > oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
> > gdsc vote on that (also on a4xx, but not on a5xx onwards)
> 
> gpu_iommu already has "power-domains = <&mmcc OXILICX_GDSC>;" in
> Dmitry's patches, so it should already be on when required.
> 
> And oxilicx has set the parent to oxili(gx), so that one should also be
> on then.
> 
> Then I'm thinking about gdsc flags but I don't see any reference in
> downstream to any flag that should be different. I think I've seen
> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
> sure...

Could you please try the following patch? If it fixes an issue for you,
I'll include it in v2.

From 41b43ccdd678687cd10a773c1c929c002fb1744f Mon Sep 17 00:00:00 2001
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 06:37:05 +0200
Subject: [PATCH] clk: qcom: mmcc-msm8974: power cycle the Oxili GX GDSC at
 probe

On msm8974 the GPU never initialises: the first hw_init already times
out waiting for the ringbuffer to drain ("rptr/wptr = F8/12") and fails
with -EINVAL, while RBBM_HW_VERSION reads back fine. All later attempts
fail the same way.

The bootloaders power the Oxili GX GDSC on and leave it on, with OXILICX
off. The core does not run from that state; it needs GX to have been
collapsed once. Downstream gets this as a side effect: KGSL drops both
rails at the end of its one-time init, before the first real start.
Upstream used to get it from genpd powering off unused domains at late
init, but since that was deferred to ->sync_state(), genpd keeps GX on,
and by then the GPU and its IOMMU already hold OXILICX, and thus GX, on.

Collapse OXILICX and GX at probe, before the GDSCs are registered, so
that the first GPU power-up starts from a power-collapsed GX. MSM8226
has no GX GDSC and is left alone.

Fixes: 13a4b7fb6260 ("pmdomain: core: Leave powered-on genpds on until late_initcall_sync")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/clk/qcom/mmcc-msm8974.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/clk/qcom/mmcc-msm8974.c b/drivers/clk/qcom/mmcc-msm8974.c
index f2e802cf6afc..c6aa7da577d7 100644
--- a/drivers/clk/qcom/mmcc-msm8974.c
+++ b/drivers/clk/qcom/mmcc-msm8974.c
@@ -2747,6 +2747,22 @@ static void msm8226_clock_override(void)
 	cpp_clk_src.freq_tbl = ftbl_camss_vfe_cpp_clk_msm8226;
 }
 
+#define GDSC_PWR_ON		BIT(31)
+#define GDSC_SW_COLLAPSE	BIT(0)
+
+static void mmcc_msm8974_collapse_gdsc(struct device *dev, struct regmap *regmap,
+				       struct gdsc *sc)
+{
+	u32 val;
+	int ret;
+
+	regmap_update_bits(regmap, sc->gdscr, GDSC_SW_COLLAPSE, GDSC_SW_COLLAPSE);
+	ret = regmap_read_poll_timeout(regmap, sc->gdscr, val,
+				       !(val & GDSC_PWR_ON), 1, 2000);
+	if (ret)
+		dev_warn(dev, "%s GDSC failed to power off\n", sc->pd.name);
+}
+
 static int mmcc_msm8974_probe(struct platform_device *pdev)
 {
 	struct regmap *regmap;
@@ -2763,6 +2779,10 @@ static int mmcc_msm8974_probe(struct platform_device *pdev)
 	if (desc == &mmcc_msm8974_desc) {
 		clk_pll_configure_sr_hpm_lp(&mmpll1, regmap, &mmpll1_config, true);
 		clk_pll_configure_sr_hpm_lp(&mmpll3, regmap, &mmpll3_config, false);
+
+		/* The bootloaders leave Oxili GX on; the GPU needs it cycled once */
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxilicx_gdsc);
+		mmcc_msm8974_collapse_gdsc(&pdev->dev, regmap, &oxili_gdsc);
 	} else {
 		msm8226_clock_override();
 	}
-- 
2.47.3


-- 
With best wishes
Dmitry
