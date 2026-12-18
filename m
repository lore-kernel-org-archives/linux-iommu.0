Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582222;
	b=4HwTOAGO99ep3KE80lvAtnrJ4p9rSjHxgycyDw5O3hz09cx/GYv5EPUqHeS8yZDyNYoJ
	 e8Wg6eV/OAlwkoY3GJJlT5NE9xzOR3WA4Y7u6Pzo97RFJwBXqqeFSrFXZDNanT9bXC/yV
	 tfKL1oj+hNXvVuMkvpgu+X8K96eKBDQ0I0RqhlPg6YI1WuRg8FRLKptTephiGQkhQHein
	 ksmGOaRiXAsNRXcSLYDuoj6p+/4YZOWV3S9Q2I5GD5TTZq9FPJlNHXtM0ONwuiPDNXpRl
	 1IEGn4cdhRdksiqkUpgCPtEizyNszRMNyvUcJA4zH+MTTl5rxLhLQutTAc/1M0v7LMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582222;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
	b=5N2JV4xyXx/cY87cESucJX7LXKln45syAxLPza95vjMsI3N84JBIU15GmbvNaDY8ygen
	 1jQXzrZfs9yw7B/hXiHO7I4LQX372I8eRVIys+ig2RJ4PJqYi77H44pgn0UfvsdcabBQZ
	 +BvNrbf7/ML5Tcdji6R98SskNIUK0aTo8SMg6QRiYTlZNgnN8WIQlhcxBN5mkNIrAmNcU
	 s4NOGQ70fSbmPuLA7wu5HTe/rsoo0+1Bnuppucp7iDo4mQ0vCAaDzTz8HDjaD8Phs8/ST
	 fVZSW4QfbhmV68TeCvenmiP1H0x05bb8UskuSmnaNMOApACsnxfdBsd4xQ6QcdvRYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IxoHNbjp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53513606A331
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:23:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53513606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVRRnhYC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IxoHNbjp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB092015670
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:23:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XvdkgkRlJK8QxzRJVXZClty4
	MuZUP+WjSeSKR1RWDto=; b=LVRRnhYC8TPFoTB9HW8rfEIulySn+jSmqyIRotpq
	J+d4gWysCrWbMBlWBqIRPPjsbyYqGjyx6CAe0Jh8yY4rOIrCFdcPgiOXCmLJ/S3d
	uS4eTE1QJhiCdM/tIseYnJAMzNeLreYjtVAihQYla2CqFTON60RtSLqg/y4n7WLl
	LcBHP2fuSGqVupmYTAgXZI44MkG9+Hlf42mt5tB/0ClvH91VenuKiZHYz64Bzo7U
	SMRoh4+X8MFu7WkmNC8WpsRA+9pZ5sK3t7LG7OtDuBmA3k9uSGoIGHIHuRhxst58
	0cV601f3OFI/StA93eBldXqs8rukiwooFvcpDKiwjgteIw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aaq00-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:23:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94d50bd21f9so380222685a.1
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 00:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582220; x=1798187020; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=IxoHNbjpMNV+Cwo9gw1xeV6NC3fDUPwm2Bx9Wj9uNUilF9jaTRZ/AfbDLnGbc70+Zy
         uE1UrMcYmNJtR7eaE6wPHI84QrCckTQImxmPj2F5eoSUqUonBlnzlDmDWLCNdsc85Bvz
         yMXNuhXkkW7iTWvbD5ZPlTab2g2Ahrez4JoYRgR+RTPaMt3RIg387VJESmgrIbTA3ruf
         sWkfZhFnX5eFFQUX+4HAotLHZd5ULLw7rMA/0L20++JNkgO3Byw4HQtRcais3OyEuTb5
         pEAZXn2l642KRz4gAbQAJ/rRhjwLLZjnmadd3L3Vf9ZZ2TCmo+0d/4LqwBjFNd0sras7
         PswQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582220; x=1798187020;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XvdkgkRlJK8QxzRJVXZClty4MuZUP+WjSeSKR1RWDto=;
        b=N2gPsBCduTFO8Dy5CVUMVZ4hmepAg5bJjaf4h9WI8N3BYrauiP025sBhsAr6s8sWer
         NlTZ7JLugYGAk23Dq/SmdWdwU7LZGC7jLD4Ca6k14zVAsfYszcICZe2EW5CTMktuIXbN
         zkLFwKLeXYxqzGgJYkNTVC5HnZJAElIDHU5S3ejlUEjpmeeRNS+AAP4u5nT6wCe4Snh3
         2k9ro8wbkW9eEnQaSM4ISDS80liuKQmwWbUVu57wV7uhXIAcBXiuNmqXO+8iFSv1zOVc
         1EgQkMrKsMG2DKdP056kQaz84//9zyJ/5ypJjUt/dorokwoBfsYRis2HgHLTAqp5gVj+
         /SJg==
X-Forwarded-Encrypted: i=1; AL+hErFV72ActFFmWYlVfxoueNRgVsz2ILr9zvwZYYYFLgMzFleC2R+EX2G0Gyj9rxciM0XaJJ56JQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEGQ4o/ysu0vw5WiQElArPasRy0sfXm0V6cIZv4bUIDxHs0q80x
	qvtwDImDJ0UL27oWPvQTfftbAne1ERLH6pIRsIcIbczr2Buhp/HFaHGAY+j6OCPeWTPEKDhOnnG
	M4ULxULH7mfdG1qcE3q/I1KXlZpBEh7FlJ3q9B9Xvq/l/LuOysJkCBR2QGQ==
X-Gm-Gg: AZFdTZfOI4BFguz+YHW9pudfvA95y2SygkMMlcWSAlCCrNO3LJWcMga8REGc0EUDuaN
	zUVel7SYEnI1jGern6IPvg6Wnh/evmZ8Lqndo8xG6KK+vTyQ3z4DwMrxuEncQo/89Dw8BvsXBT+
	7wIVoLxaQnjhsYDz2VZtkaQQVq5jTLfeDKi335SyZ4pZFId8aagefCNPV2ecdS9ls2DAbtm/Iv6
	ql0lDbuHrRqVkb2jgi/orTuFLOT68E0GdRlQ+s6/3O7fJx3qrS5afCuT+8ATvsbTw9vbW+ekIcD
	raoMPRG0Z43HC67ilhwEwgkDCvrVDEr/ey8HBfX3h102URNOAou3/snZcj8+SFBqVpj2Y7hJfcX
	gztKYDQ2H4wzQbPd4rRZtHsUz7JghScZfrNqMfWZqZwygQbOS++OawHloBK6lU/zj+05x7cVU5j
	c=
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839432385a.75.1797582220362;
        Fri, 18 Dec 2026 00:23:40 -0800 (PST)
X-Received: by 2002:a05:620a:4448:b0:94c:998a:1214 with SMTP id af79cd13be357-94f13364708mr839425085a.75.1797582219706;
        Fri, 18 Dec 2026 00:23:39 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm7436836f8f.57.2026.12.18.00.23.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:23:38 -0800 (PST)
Date: Fri, 18 Dec 2026 10:23:36 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
Subject: Re: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
Message-ID: <bix4mmkbhwdfbxugu3ijaimijmgokm5lka7edplkeqfyh4xpiv@jogi7uwx5b77>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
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
In-Reply-To: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24ed8d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=2EMTYWiyvM6wCbhyeOsA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfXyBy5KassR+NJ
 +3ez2lxrdtCFlTlJEJ4C3XF5J5tM+NN1SANICh7W9lPQHwpONG6ELIg/yt0lo1iuss3aXPMcU9s
 tGBjFyMDKwIEaZynszVzk5P3v46gxzA=
X-Proofpoint-GUID: TyvQAOdUiTPDQw_iMcw9qBxRogEg99zY
X-Proofpoint-ORIG-GUID: TyvQAOdUiTPDQw_iMcw9qBxRogEg99zY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX2wXCBmT+BzJN
 ACszHN4mtgWCxtrsDAMjviEaIFIQ9/pCgC+102e3Q3Lwi6CcpYJof723966ySSihGroYmroww3g
 tsZYwc06dp6/LK5Pa3RfQs8OlOyNVNcW9xZ7btSj38yNThXYKkJbEp0PB2JROLRcSjM5KQ8oNsd
 gAzfRRwdNKS5iHKjdz3bg7ewXP15tRh8KZY3sZg1OCTC1MhdHLOkZjfRUcZmeF9fXkIuaaHYV/d
 yKFMqryTOmy5HVVlAUmMazf0Lxpam7Wch/9NwdIH4LXQspQqHs7uxMTZAeciwBMf1HAVIohB5qk
 qrDFIvgQgDbcPDpvQpYWneMEUk8Z8TnyCPgXiHb0s8MPHtAFxGOxPZSBg5FllsJscD6RVB9tdyi
 OmfliYsMShAU0hQHhWwbaAf7rIMIELYKGAKDyxiblWCZyKObVkP1FVun4xOAS5SOUFhH9wO5cDr
 AGvE1Jqz13JRnR4ADGA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180033

On 26-12-17 21:45:32, Dmitry Baryshkov wrote:
> The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
> which runs the sensors stack. Add its remoteproc node together with the
> SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
