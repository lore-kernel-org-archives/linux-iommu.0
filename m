Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032182;
	b=md+e2xaZq8m+oTGNI9n/ykp6sioCrqsJn3ggGGMIgffbfYF6cA1O8ryyA5mjtNg/hcvW
	 Q4Bk5Incsw+l31cnDH2Kwj4m3qsMOlNk/Z5F3vwgixS+DnUY07/BoJm7nHJqmI1jR5EaI
	 0M+lE/pJCSjzJy+wKTLo1p/8hkV/4/ayIcTp4OzdgV5QF2VuGQwAFXp0BeITI714fY8Jl
	 StJfyrATgCXYM5qmZ3O7xyO/hplI6u88erQNIiQ9JrQXP70E80lezR0bLrnW8eeiPFhIU
	 7Eo81znSvom7FMD14lGgNoSkbNGD4s4S+CWgDXU3ChVvwRd7TXly/ySMP5LJWh2fShQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
	b=ey9w31jEsA8mCbs0MgEJJSSM7o5DOmBjkd1FFHdCU5Twf9uIBpyRSKhIYkxg0QiG9Qff
	 A7gY2gNIn+B5ShKmAXAN0StcZCBWh0JSqOn4ohjiQMxzvFfDMij0MUhGz024525zQe/HW
	 XyG8A9a8ju/25dqF0D5ZNr8kiAx2nz8ycNzRnmmVACipco5UhzRIzH0HqNxUINNzyM3o6
	 Dn1i7WkFqP2u9xhiMudF7SYNTndojSo5Zd9SnLyWXbuT08k1dpgcrGHXo9Ds/ieqa3hhw
	 CRf/AbV2v1N8eZXjn0zKDIGQFCZD0YyMGQrXdYXjmlizQaRWWBqgdA2H4VKJ+rtfoSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BVg/rSQK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AB5+mTtk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69EB3606A32A
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69EB3606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BVg/rSQK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AB5+mTtk
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UsnU1721304
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=; b=BVg/rSQKqeYiukEA
	CZrUZ5K24/88okoOedykaJzLRRQEd0x/aXUQuef+lEdyHIDlj0T819F8GV8EnhfN
	63aV1zIcmr5mcz8YoBqx+DTBiElnjd1r6e3h7o0SCykp2hGoir5A4+I5ERLbHp4s
	DVZpjjAuo+SydXuIAl2usCDcb6nPOBEAfFJ3TaEdlkDlqkvGNz+sYMz+W4ARR3ha
	a6mLbTJrIIY2wG5iFi/GRuS+sKfyqmmjLt1Kz/IqNQpeFjAYYWlvcszAPaVPAmcy
	ydZzpIpukHyo7f/iEWfjw7ax7c54KGaBt1sBRY07cIvTTzUrjEhwPB9vG3tDHaVA
	e+6TlA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrj2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:41 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16788881cf.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032181; x=1796636981; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=AB5+mTtk7nTpdnnuyEbg+vgsIwHEHngf8wm66Hd8yR5JNv5xaEoG1BLiCxSksRvTRK
         cOrZxU3fvwVGbexGiFWWwIJ+5dFX8Ui591ZuLOl5Bz/L+BUnFiHno97+93yzPhYY9ckk
         kf2hvbo2kNYC+wY0QUzaROOzH4XQ7FG6uJUECBCapuE3GrAQB0hFzQiybKNv+60Nbwpe
         /x8JWq9gavYGW8Crz/cj6PHZk3ebhnqrEyv3Snt5DMPOpmkgv1xLnnAaKOc8o5Dl85Tm
         AdVD7qdYliF360WaygvvAHTANCignmSoJskeggsizk78qn4BoFZTIUJzkpQY5J57hJqK
         d/tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032181; x=1796636981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOlp23YEi7mIcXCKJINQ+9lu/DiG2s/cMX9L7C5utVk=;
        b=tlIT/ygPrt6GJFFkgJs5NbQDFxGVq5t4is7YVtn8IipMm+JJVC4ICpFZCRRTE0PNT6
         RCtHw/lz32v14obzCdJGG164C9dpF4bV8VNTxyCz8IoT0J2en4Qe58D2XPZVZ3Pg4CDb
         v/ubH1I7lbuVFw6ZUfeE31egGeybbSX5ZVwPJ0sTZvpOjcqiSqXXgjhA29G+Q8rC6WZA
         vcmYBJaJacMJLCqdwWoY4UhrHX1l3W/3G4mKfnBsHh/cnwRHjJUJkmyvOiz14i5ILpGE
         mVuY7X27WKhfcqkXWSMe7ZFAyMr/+G8IHa6E6favp+uMe7fIOf8Y48W/V3k3xF7nWmhQ
         xlmw==
X-Forwarded-Encrypted: i=1; AL+hErFO0CclXt3WIsZCshJmQM7M8exrSAGD8uY4cdOb/JoiB86SqwkygPOLDHCc2O7P/Z5IL/BkMQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+X4WhqH6XMUkoK3M+liDGS906EDUcWG8quil5XDONWd/bGiExU
	WemJFBNx21Q3RUGLvF2+f0YNJ3HnGhld1ouAps5bSRwXFTMkdFOls7SNaM7OoNFYahViPTXenuo
	Wku0UGu/Iu0rz9s63tjfCuy6JU7FiaTNmch6WJO3xLdujNS/HR/kzvHvp/Q==
X-Gm-Gg: AZFdTZeH4shSxL0eCsSRSPchGTV6whEKqFCS4a0xPTFUj9c1plmHoNJPNkzCWhdUcHV
	21gwGvWU3buGMSq0tDTummNYVA/KmmNqIuhocx5TvNRm5X4gnBUBSTaC3jCQTcuu31QJzOstVr6
	HkMeUgLHwgP161uZU9S25EqThCmEWOw4794/M7NczAftT0WzMpbg3e9r1ev51KF5/UK3q//XLWS
	RAMWr6mSPQ/RdjRex8NwH6k/ybtQfodqtWdWUnJILOyz7PonMqbt1+9aFx74RVx8CtXarEkkrKj
	oFdC1B7oMcKJZ0tH0JlN4eNLR2CpbxPo0yFxlmIzjryzykF3J14zQyEjINOcOGuDgSpzf8XR+lc
	U8edp8HMos4goOMVlcPhJC7sN1fKSeiP5ReLGmd73IYQ5TnqpHgJo+KgD7NnPpCvIgHp+pJg=
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276461cf.2.1796032180471;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
X-Received: by 2002:a05:622a:e409:10b0:55c:3b7a:3cb2 with SMTP id d75a77b69052e-55d768cdf01mr564276221cf.2.1796032180013;
        Mon, 30 Nov 2026 01:49:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:39 -0800 (PST)
Message-ID: <5964cde7-54ec-4782-961e-86388b6edefe@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:37 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RESEND v4 08/20] arm64: dts: qcom: sm8250: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-8-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXxB0er5EEaTY5
 NqmYKEIfyRazamZda1jyhS8US8+1Ec/JeV6Ol+0dkxzUDYraiq+8jAYvxSHQ4AleQBpgal7V59j
 VVGYY1mM1d0dtEgiWiJ2envYpNlAyPo=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d46b5 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=hjoFGZ7mZGlOR1woDgQA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: mtat-Iit3MUT-tHLqRZLPW6XoxggrBYq
X-Proofpoint-GUID: mtat-Iit3MUT-tHLqRZLPW6XoxggrBYq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX1UyzgfPhZNkw
 Na3H4ZWge8UoLr3vQlWK1WyMuU+Nbiezg7joR8i34Htww0uvlgUxw2YBQnhmFa/ZjDRcc7zPquV
 xOpAK+8Vt2fh0sRxpwhPjkazA2PUnz4BTQZ7JCRmJzv4M6MVIKNnHWDFb1rnuyR3cBPVpWD9v0z
 H8nkD+PS501mgJ/CZZFZfciZjIchcXnxr11AmEeT9JjOw+QAo+WMX1aXblvrDgmks5RYbla7OqV
 NQaA8SU78UTO4Re/gpTtFg39vz2jny+OjwH5+6IwckIu8Vqz3OS9L8p0j0Akn4khLSWZA/ihZax
 Ff2yYGzL2l2XM9dmG6UYzc3G/685jpid6ucjEajOhBIlfMk+hZ2UEkuMZSG3/11aKo1RkGHNcEa
 9pp1Z/c47E8xV1YxQ3JjVGEZWRZ54DvgrBLpXUtFojgINbDAt8Xpn0OU+HTZqRzq78kEF08/92y
 UQz5gD7EtPcSEvCZiWw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8250 the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
