Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299950;
	b=MbGaDp7YJAMRevNQvEQ60MZtJpr8UrZUMJ/mQOCK+3CBSNz153b4QETytJeNpbV9pyzh
	 uhRNHief8KJ79ptIHuiBaX7BJZuLaz7oJ48lL5g7FlOI5MiHeJZXk9t/bpkKjAVMaYkav
	 BW3bQYFJyIZRuSOdxv53VJn4+IkoC+B13d9M7gR1MpInNT/30g48G2SSMRNwRgs5grdth
	 Q3ckV//1CSm4oIn04il/DGD1aal9jeJ/csWqER0X1NBY6MA7svliB+Onec46J0dwxQOX7
	 /p+oD0229D47AZQHVRHdgDemaynd8EI38ecRwmJmjkVbnuYLl/qZuLGafzIf00b7NZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ERldOBmfm3UkGKkRzuYWQvtBwO2H7mYWpkZjjOpbvfw=;
	b=0/zuw+2KakfnvCfCUY8K8Sp6aOuoADcbwWc7qmhH8bdSDkN/SM7RBuHSZXHP3MKSEOWw
	 Zeumw198Kj1l54/SBIEaD9r6BE87Q0TXRGb9sciqbVXpK/Cy79ALHY3fPx6qbQH0c6S3z
	 yg6HmcmW8eXj+QJuXxNL/ITMmmXcqM5bkKCCHbiqaEmLY7NJXNTeCiJVn9fB0s4pltu5U
	 T6rmAGBxLY5PIPGl7l6m4GaqB3MOdXyxMBpkFi5VjcdG0yRvtJ1M6miDX28mIo2Of9egt
	 w0PfwQk+Dl8DU2KyAa9M+JXYymK9lg+cCp30iq6Ei+5rpJs3Ds6QuGTf9upNqGRhpww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRH+ZljX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bbb2E7jE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679B6606AC17
	for <iommu@lists.linux.dev>; Thu,  3 Dec 2026 12:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 679B6606AC17
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JRH+ZljX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bbb2E7jE
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG0rj346113
	for <iommu@lists.linux.dev>; Thu, 3 Dec 2026 12:12:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ERldOBmfm3UkGKkRzuYWQvtBwO2H7mYWpkZjjOpbvfw=; b=JRH+ZljXZhZubec/
	OEnPslT2fmiP1gx7hAU//qRigB1YP7uRhcSszRR5JBEqtwBKvTMCmZy+B+LmYf53
	/kEFVBzptfsQxpv2t2Lri5cChWIeduwT6AGGUzbpV0PlXac1DkPgMzCTn/h4Z4j/
	3GJOgkScOcUjKwq1FSCoFIY948nIyg6VBitsuVdgQOuwdEAgFj/eorEIGSu0rGDl
	i1XRUc6Fu9QqrrQVaVqzs1vp8v6MZu4NhOFHBWMt/Dus7yirVA+pjQuILHRQ9tq4
	MN5n8SDCx+pzYayco2U1xqlh6uIaKGhcQNhatNHYfPtE8UMZyLx94Fur41a07Lpv
	GSgqmQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqhjkr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 12:12:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9496ff065bcso650539485a.3
        for <iommu@lists.linux.dev>; Thu, 03 Dec 2026 04:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796299947; x=1796904747; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ERldOBmfm3UkGKkRzuYWQvtBwO2H7mYWpkZjjOpbvfw=;
        b=Bbb2E7jEvl/eX123BDDMfrVGTFrU8uYUyiETZ6Hg4NdeaAp7+UGJWLXrnpS3sggYdh
         7sRDk0YENX4ZLXKRyR8pkSX/bGXNaxD1dsSkYj/6YBj7t7VQ+HiYiWQHahnh6CaPalR3
         NjOvaNiCfgg983131+ARg4UE97A4ZiISkQpVwRTw/a/F08lHkJFJCUdxsM+bJzjJ2KkJ
         h5Y1CDFMilel+SgNjkBdpO2XnvDkVJBg0wkn+sMMvKQWpV1aSZbdK2wf/t82rqxuCNWY
         vbQd+ghzixh+HNeLEE6trNk+FKhzyNv7mHomnkHL1SzQXTdd8m41uhxFnMvycpxtV6MC
         oT/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299947; x=1796904747;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ERldOBmfm3UkGKkRzuYWQvtBwO2H7mYWpkZjjOpbvfw=;
        b=1Bm3bsRVCYiNhCG38OEYroZJiv0EAhcFcgsktEnvDaL8HLk1hpumLo89j9XML5OIYq
         cIeXE3CcpfyNJfXYL5ONDxXf6VQQXLUL0Kg0V9BIp1iA348P/1DGFGGKv8rjowh4w56y
         VatQik7VQKMtL06TIOVZPDbHi5/hy2kDh2zhlgU8aCOh5l1ULessa0TflP8NbI8J/+2k
         G50e1hLV2PkJoZPle+RyxcSY71HxIzvs+uQHJXSusg5JVfgStlmeu+g8xvs0RvaWjpg/
         LL9WNNp8S83NaekK6XMUD1ZlX8OgUFRf0yC5sjrAfuQrvndkd+aSaXBMNN031W9Mp7cc
         wp9w==
X-Forwarded-Encrypted: i=1; AL+hErFQdcQE9XF/Os9Qjmc67XuP75rsR5B9i0L6OTDzifzsdvKx5iuxM5J0/bolksG87FP9c6ApAA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8Dn2+fe0VkwnjURdp48yJJjtFDAfyNqsOIXiSkonCPJahqNiKs
	4oj8HflBt7czaVVgyt5zQ2LX4k3tYRyC78E8FLnM5Oyp/N/gSkrjAxsrA2/A33XJrqDF/Z33QJl
	z2S0FAWmMCS3a8spo0yiiZmzkGUv7W1iO2SlCZ25BIEbSsd1ncD1XKf8OFA==
X-Gm-Gg: AZFdTZcrbV1HL4jTpgWhvhsBHSBPVjWojaVR7zIPlXVT7DVA6rXr6uhS6KWj4lQcXmQ
	5Cwlw0YC64RNj4HWhUZPJfbyhrWKL5O4qmSDrUsBmBMZ1BsDLK6uRTuXFWT27CCcvIwn2zFbFiS
	AYQplQjf6uF331buSIOSz/C+dFgM9dE8jwOtZTf/nx9bY7cyPbgo/QZk1f9XIYCXVrcLRTbzhMk
	1FlZhlxy68ZkC6qRKuhqt7+yNE7Ksnq3j4yD152kkZNzxRzQx+AguTLbQCkglepS+p5fxyvaH2W
	M/nO+8LKxVnv/x+IiQyu4wtmfUqzJ7HQE2Zs4I1uKI3Fw+hsYe4n+rUdc7WoXvvRw5gzsHhHlj8
	+xtqGqNjYFhUAY94ru6rO8boaKw0WXOT6AkSOB4+gCwtJOre7ZtEpHPzvcdqniUEGI8c4GeqVTc
	tJpSCvStEqAV8Y6KRygn12Wq7PqGMVvHltfUf5E+klTqmztItyU520ba3Wykjg
X-Received: by 2002:a05:620a:4724:b0:949:5e26:e92d with SMTP id af79cd13be357-949ba99cc02mr8158072385a.31.1796299947415;
        Thu, 03 Dec 2026 04:12:27 -0800 (PST)
X-Received: by 2002:a05:620a:4724:b0:949:5e26:e92d with SMTP id af79cd13be357-949ba99cc02mr8158068585a.31.1796299946828;
        Thu, 03 Dec 2026 04:12:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3aff5f8bad8sm3052821fa.17.2026.12.03.04.12.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:12:25 -0800 (PST)
Date: Thu, 3 Dec 2026 14:12:23 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
Subject: Re: [PATCH 01/13] dt-bindings: display: msm: Add Qualcomm DCP
 bindings
Message-ID: <mmzytjcpyolboo6v2dabc5r7vltjfgembrtmqddkljzp3swhew@u25mfq43kl4v>
References: <20261015-jshekhar-drm-msm-dcp-v1-v1-0-48aad0fe4f72@oss.qualcomm.com>
 <20261015-jshekhar-drm-msm-dcp-v1-v1-1-48aad0fe4f72@oss.qualcomm.com>
 <hprf3vrsveovq3hwcgjrfj6uhmlxlq5u5bx4lkbswgxe476qwz@pacalsdgrjx7>
 <ea81fcc1-c7e4-4b80-b65e-f483487bd1a1@oss.qualcomm.com>
 <f7926ef7-1edf-4d74-9758-2ee0c8a795bc@oss.qualcomm.com>
 <jv334lyhqugggwmagmcsygmymzpb4aa5lncmwl2aosvpe54yr3@do4dp4dztogt>
 <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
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
In-Reply-To: <7bda5e3c-84eb-422f-b53b-9438fabe559d@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX/0k9VxgjTLoB
 ZSZ/JfpvoZkMECoEGnwHxvNn0TD9ZW2dZuY7jXawsSUEjoaAi6Vvi87UARhsKY77wjPsSJdFmHe
 5LFofp+rr+sTr2WJIM0eUnTtqDbpl0/KenITYcpn36wPVXAY5BTm0cqUYj2ofPDten0eZ4mHYji
 2ip7OPV9PJeNEK1podlIWcCuK1NMjMh4J2/tfT0S4lQt1oGtiCFEpGThxnKV0E5GWn7uEZ69Wtp
 EUkC1V8ZASVVnJs/Pm1a6zBxizJmlnOa07LUcuPMEFwPxM/US/9FTXy0jOBZB4UD42v4gRUMM6D
 ZF9w46E6KQe+KBwR+YAs3Yu/QVTKpTknAsUtxCuCGj9RU7oXyLtOr4NBQqYNVeBE2hahuH3z4WY
 PYT0Pum3lJxiVssFEpBTqI8WXEHH+NsRwsuLRwTgxixA3XbTQo8z5mFF/8T2JCtPBYYPFv341bO
 a9Z1XSMjLdthHaDlKOA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX8FyCLPuuTx9a
 uxD/sySI6CdASFkkvCEs9Fir8Q+KksXZ3NwgBSq88D7lkHWTIx0FJC6uwPqkhTjexDtR6+/pkdi
 OWhrD1gZEky//Jrf5cTr0nyXFS62Ois=
X-Proofpoint-GUID: vBh4WTNXFeSDetew9kaOY8Ti9KPemGsj
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b115cac cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=gEfo2CItAAAA:8
 a=EUspDBNiAAAA:8 a=RmnNvJUBqN6jCtmBlFoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=sptkURWiP4Gy88Gu7hUp:22
X-Proofpoint-ORIG-GUID: vBh4WTNXFeSDetew9kaOY8Ti9KPemGsj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030048

On Wed, Dec 02, 2026 at 03:04:25PM +0530, Jayant Shekhar wrote:
> 
> On 22-10-2026 18:25, Dmitry Baryshkov wrote:
> > On Wed, Oct 21, 2026 at 05:09:15PM +0530, Jayant Shekhar wrote:
> > > On 21-10-2026 14:15, Jayant Shekhar wrote:
> > > > On 15-10-2026 17:47, Dmitry Baryshkov wrote:
> > > > > On Thu, Oct 15, 2026 at 01:08:21PM +0530, Jayant Shekhar wrote:
> > > > > > DCP platforms place the display pipeline under firmware control,
> > > > > > so Linux
> > > > > > cannot discover display resources through direct register
> > > > > > access. The DRM
> > > > > > driver therefore needs device-tree descriptions of the firmware
> > > > > > transport,
> > > > > > display topology, IOMMU contexts, and panel connections.
> > > > > > 
> > > > > > Add bindings for the Qualcomm DCP VirtIO display function,
> > > > > > including the
> > > > > > INTF graph and DSI host outputs. Document the framebuffer IOMMU
> > > > > > context,
> > > > > > IPCC power-notify mailbox and interrupts, firmware display
> > > > > > topology, and
> > > > > > firmware-visible IOVA window supplied by the parent VirtIO-MMIO
> > > > > > transport.
> > > > > > 
> > > > > > Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > Assisted-by: LLM
> > > > > > ---
> > > > > >    .../bindings/display/msm/qcom,dcp-dsi.yaml         |  75
> > > > > > +++++++++++++
> > > > > >    .../bindings/display/msm/qcom,dcp-virtio.yaml      | 113
> > > > > > +++++++++++++++++++
> > > > > >    .../devicetree/bindings/display/msm/qcom,dcp.yaml  | 119
> > > > > > +++++++++++++++++++++
> > > > > >    3 files changed, 307 insertions(+)
> > > > > > 
> > > > > > diff --git
> > > > > > a/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > new file mode 100644
> > > > > > index 000000000000..f7178c66c09e
> > > > > > --- /dev/null
> > > > > > +++ b/Documentation/devicetree/bindings/display/msm/qcom,dcp-dsi.yaml
> > > > > > @@ -0,0 +1,75 @@
> > > > > > +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> > > > > > +%YAML 1.2
> > > > > > +---
> > > > > > +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-dsi.yaml#
> > > > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > > > +
> > > > > > +title: Qualcomm DCP DSI host
> > > > > > +
> > > > > > +maintainers:
> > > > > > +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > +
> > > > > > +description: |
> > > > > > +  A MIPI DSI host exposed by the Qualcomm DCP VirtIO device (see
> > > > > > +  qcom,dcp.yaml). DCP is a firmware protocol shared across multiple
> > > > > > +  Qualcomm SoCs, not specific to any one of them; Hawi is its first
> > > > > > +  platform. The DSI host and its connection to a panel are described
> > > > > > +  using the standard DSI controller and OF graph properties.
> > > > > > +
> > > > > > +allOf:
> > > > > > +  - $ref: /schemas/display/dsi-controller.yaml#
> > > > > > +
> > > > > > +properties:
> > > > > > +  reg:
> > > > > > +    maxItems: 1
> > > > > > +    description: Index of this DSI host among its siblings.
> > > > > > +
> > > > > > +  status: true
> > > > > > +
> > > > > > +  ports:
> > > > > > +    $ref: /schemas/graph.yaml#/properties/ports
> > > > > > +    description: |
> > > > > > +      port@0: Input from the DCP virtio device's DPU INTF output port.
> > > > > > +      port@1: Output to the attached panel.
> > > > > > +    properties:
> > > > > > +      port@0:
> > > > > > +        $ref: /schemas/graph.yaml#/properties/port
> > > > > > +      port@1:
> > > > > > +        $ref: /schemas/graph.yaml#/$defs/port-base
> > > > > > +        unevaluatedProperties: false
> > > > > > +        properties:
> > > > > > +          endpoint:
> > > > > > +            $ref: /schemas/media/video-interfaces.yaml#
> > > > > > +            unevaluatedProperties: false
> > > > > Why do we need OF graph here? Would it be enough to link one of the
> > > > > ports of the root node with the panel's input?
> > > > > 
> > > > > > +
> > > > > > +required:
> > > > > > +  - reg
> > > > > > +  - ports
> > > > > > +
> > > > > > +unevaluatedProperties: false
> > > > > > +
> > > > > > +examples:
> > > > > > +  - |
> > > > > > +    dcp-subsystem {
> > > > > > +        #address-cells = <1>;
> > > > > > +        #size-cells = <0>;
> > > > > > +
> > > > > > +        dsi@0 {
> > > > > > +            reg = <0>;
> > > > > > +            #address-cells = <1>;
> > > > > > +            #size-cells = <0>;
> > > > > > +
> > > > > > +            ports {
> > > > > > +                #address-cells = <1>;
> > > > > > +                #size-cells = <0>;
> > > > > > +
> > > > > > +                port@0 {
> > > > > > +                    reg = <0>;
> > > > > > +                    dcp_dsi0_in: endpoint {
> > > > > > +                        remote-endpoint = <&dcp_intf1_out>;
> > > > > > +                    };
> > > > > > +                };
> > > > > > +
> > > > > > +            };
> > > > > > +        };
> > > > > > +    };
> > > > > > diff --git
> > > > > > a/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > new file mode 100644
> > > > > > index 000000000000..018694310dfb
> > > > > > --- /dev/null
> > > > > > +++
> > > > > > b/Documentation/devicetree/bindings/display/msm/qcom,dcp-virtio.yaml
> > > > > > @@ -0,0 +1,113 @@
> > > > > > +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> > > > > > +%YAML 1.2
> > > > > > +---
> > > > > > +$id: http://devicetree.org/schemas/display/msm/qcom,dcp-virtio.yaml#
> > > > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > > > +
> > > > > > +title: Qualcomm DCP VirtIO host
> > > > > > +
> > > > > > +maintainers:
> > > > > > +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
> > > > > > +
> > > > > > +description: |
> > > > > > +  Qualcomm's DCP VirtIO host provides the generic VirtIO-MMIO
> > > > > > transport and
> > > > > > +  the host-side IPCC channel used to wake the DCP firmware.
> > > > > > +
> > > > > > +properties:
> > > > > > +  compatible:
> > > > > > +    contains:
> > > > > > +      const: qcom,dcp-virtio
> > > > > > +
> > > > > > +  reg:
> > > > > > +    maxItems: 1
> > > > > > +
> > > > > > +  iommus:
> > > > > > +    maxItems: 1
> > > > > > +
> > > > > > +  iommu-ranges:
> > > > > > +    $ref: /schemas/types.yaml#/definitions/uint32-array
> > > > > > +
> > > > > > +  interrupts-extended:
> > > > > > +    minItems: 2
> > > > > > +
> > > > > > +  interrupt-names:
> > > > > > +    items:
> > > > > > +      - const: virtio
> > > > > > +      - const: dcp_power_notify_irq
> > > > > > +
> > > > > > +  dma-coherent: true
> > > > > > +
> > > > > > +  mboxes:
> > > > > > +    maxItems: 1
> > > > > > +
> > > > > > +  mbox-names:
> > > > > > +    const: dcp-power-tx
> > > > > > +
> > > > > > +  dcp-subsystem:
> > > > > > +    $ref: qcom,dcp.yaml#
> > > > > > +
> > > > > > +required:
> > > > > > +  - compatible
> > > > > > +  - reg
> > > > > > +  - interrupts-extended
> > > > > > +  - interrupt-names
> > > > > > +  - iommus
> > > > > > +  - dcp-subsystem
> > > > > > +
> > > > > > +additionalProperties: false
> > > > > > +
> > > > > > +examples:
> > > > > > +  - |
> > > > > > +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> > > > > > +    #include <dt-bindings/mailbox/qcom-ipcc.h>
> > > > > > +
> > > > > > +    virtio@9be8000 {
> > > > > > +        compatible = "qcom,dcp-virtio", "virtio,mmio";
> > > > > Is it really compatible with virtio,mmio? Can it be handled completely
> > > > > by virtio,mmio?
> > > > 
> > > > There are two possible approaches:
> > > > 
> > > > Option 1 — Use the standard VirtIO-MMIO parent (preferred)
> > > > 
> > > > Keep the parent as:
> > > > 
> > > > compatible = "virtio,mmio";
> > > > reg = <...>;
> > > > interrupts = <...>;
> > > > iommus = <...>;
> > > > iommu-ranges = <...>;
> > > > dma-coherent;
> > > > 
> > > > The generic virtio/mmio.yaml binding would be extended only to document
> > > > the generic iommu-ranges property.
> > > > 
> > > > The DCP-specific resources would be placed on the virtio,deviceXX child:
> > > > 
> > > > dcp-subsystem {
> > > >      compatible = "virtio,deviceXX";
> > > >      iommus = <...>;
> > > >      interrupts-extended = <&ipcc ...>;
> > > >      mboxes = <&ipcc ...>;
> > > >      mbox-names = "dcp-power-tx";
> > > > };
> > > > 
> > > > The parent uses the standard VirtIO-MMIO interrupts property. The child
> > > > has one DCP-specific interrupt, so interrupt-names is unnecessary and
> > > > the driver uses interrupt index 0.
> > > > 
> > > > Option 2 — Add a Qualcomm-specific VirtIO-MMIO parent binding
> > > > 
> > > > Keep a Qualcomm-specific compatible such as:
> > > > 
> > > > compatible = "qcom,dcp-virtio", "virtio,mmio";
> > > > 
> > > > and extend the parent binding to describe iommu-ranges, the additional
> > > > IPCC interrupt, mailbox, and related DCP resources.
> > > > 
> > > > However, this approach duplicates the generic VirtIO-MMIO binding and is
> > > > only justified if the transport requires Qualcomm-specific handling.
> > > > Since the DCP transport is handled completely by the standard
> > > > VirtIO-MMIO driver.
> > > > 
> > > > Which one do you prefer?
> > > > 
> > > > I will be addressing other comments in v2.
> > > > 
> > > > 
> > > > Thanks
> > > > 
> > > > Jayant
> > > > 
> > > > 
> > > I think Option 1 is not suitable because the IPCC power-notify sequence is
> > > required before the first VirtIO-MMIO register access. The standard
> > > VirtIO-MMIO driver would otherwise probe the DT node directly and access the
> > > registers before Qualcomm-specific initialization is complete.
> > > 
> > >    Would the following Qualcomm-specific transport approach be acceptable?
> > > 
> > >    - qcom,dcp-virtio is the DT-compatible Qualcomm wrapper. It initializes
> > > IPCC and sends the required power notification before creating a synthetic
> > > virtio-mmio platform device.
> > >    - The unchanged generic VirtIO-MMIO driver probes the synthetic child,
> > > accesses the MMIO registers, creates the VirtIO queues, and registers the
> > > VirtIO device.
> > >    - The DCP VirtIO driver binds to the resulting VirtIO device through its
> > > VirtIO device/vendor ID table and initializes HFI, firmware capabilities,
> > > and DRM/KMS.
> > >    - The virtio,deviceXX DT child is discovered by the VirtIO core and
> > > describes the DCP-specific IOMMU context, DSI hosts, display graph, and
> > > panels.
> > Anyway, for the next iteration of the patches please be sure to CC
> > VirtIO maintainers and virtio-related mailing lists.
> > 
> > >    The flow is:
> > > 
> > >    qcom,dcp-virtio
> > >        → IPCC power-up
> > >        → synthetic virtio-mmio device
> > >        → generic VirtIO-MMIO driver
> > >        → virtio,deviceXX DT child
> > >        → DCP HFI/DRM driver
> > > 
> > >    Since the Qualcomm wrapper creates and owns the synthetic VirtIO-MMIO
> > > device, the parent node uses only:
> > > 
> > >    compatible = "qcom,dcp-virtio";
> > > 
> > >    It should not also advertise "virtio,mmio", because the generic driver
> > > must not probe the parent directly before IPCC initialization.
> 
> 
> Dmitry, what do you think about this. This way, we won't need a custom
> transport.
> 
> Do you see any issue?
> 
> 
> dcp: dcp-power {
> 
>         compatible = "qcom,dcp-power";
> 
>         #power-domain-cells = <0>;
> 
>         #address-cells = <2>;
> 
>         #size-cells = <2>;
> 
>         ranges;
> 
>         mboxes = <&ipcc 13 5>;
> 
>         mbox-names = "dcp-power-tx";
> 
>         interrupts-extended = <&ipcc 13 5 IRQ_TYPE_EDGE_RISING>;
> 
>         interrupt-names = "dcp-power-rx";
> 
>         dcp_virtio: virtio@9be8000 {
> 
>             compatible = "virtio,mmio";
> 
>             reg = <0x0 0x09be8000 0x0 0x1000>;
> 
>             interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
> 
>             power-domains = <&dcp>;

You haven't validated this against the schema, have you? You are
changing the virtio-mmio, so you'd need to get blessing for that anyway
from the virtio maintainers.

> 
>             iommus = <&apps_smmu 0x15a3 0x0>;
> 
>             iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
> 
>             dma-coherent;
> 

-- 
With best wishes
Dmitry
