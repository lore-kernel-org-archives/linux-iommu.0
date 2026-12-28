Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459792;
	b=yugpueH8U8b1Vnkma421QyTq718YRSiYd+AXQrduU4e1IHSA5tYVprGPTCB00WnA838l
	 bPyNSniOp2pXVSQShLjJ+CmIGbttdfCmH9s8R1EdX9EdC4noc+OrBklMF7tMExWEg3lhu
	 pOSBICnx76N/m/h5ZdMbPfeprAdPI7i85oZuAwkeOFWWXVGZs1UoKFvkIXYqLUD+ipAt7
	 up1lJhsHcwvmGx5PNo90GFiU6iliyobNTw/25nvd6X4WRHYrbnKbHCSWkdms6F82hYHCh
	 GASMQMixmG3yeaCE/DW8v9qqaCEEIA8gK3/7itjxEBaq8bukV3xQn0lgz8uaqtuolGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459792;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=;
	b=fnUZVrJyctr3wwrHsXg+Jjvxwruhg4G4JORnF6SjSkTm/mhgNE7Tbp6a3Qf+1qWXcR3r
	 d7mlhQpxH3Kxv9TF2hFys+W15ityHmRrcWuXBcfHhL+5VdxGGkItiiLhQ63UbHLfFVdI9
	 //e20K+vOJbMJ/Zy8cj+vGNPC+4sY378LtSPdYFtwbuj151T/ifkI9wkeJkqF+8ERKECK
	 058RwDMwnjhANVEh9xbsqA5ziexE6IuEhRMDeVJVawx86uuOurHsiPQ/3rhSS78qpG+/t
	 c36nEh8KcePqgw+cVxnz39f6kt/zVVCG9Nw9s29LTqz56ipinPLXRPwtvxU0VIsgd1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBRPbmCH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TF38fbmK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69463606A682
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 12:09:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69463606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nBRPbmCH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TF38fbmK
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSBqlFL684046
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 12:09:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=; b=nBRPbmCHVHL+z64M
	TsFTFAc0QbDGimFf6Ik7MMLNvpqQQhjhzN5nYIjeTYPWmbVagRMN6hfn3Q456YsB
	b3VH2a+sct7Z5CCJDRv2naiNjF0OmrhWNJCjeSC8Fier8o86zWaMIhNh6tVDE2Eu
	deL1rP5aaw0iwhSK/KqxNjSD3Ved/EYS97ub8kUazz1jYM2GewjHND+9n9oacd/O
	rjcQsKGQdPLXBuprwQptcmCV1vgUs2YQWs/7hrqsy+K7Ea4Qkhi7mpAhZhjwLO3W
	Nn/tFHPPaBo0Cx2nD8kfZyrryEB/r3qlPPxs9QP82Y3feyo7yRQDkVO+ApIC4ogF
	FHts4Q==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jum1rrn6g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 12:09:50 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so3769861a91.3
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 04:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798459789; x=1799064589; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=;
        b=TF38fbmK+SFEcn0pfg49xFNjeAWjKiPk2YY1q22QaCD5v80Lb+JIDcbnqdDR1MiW3y
         xc9mC2jeOKeDerAlwE9Y+Juc/g0OJiMcCyzVVdyvTMP43upQZR7gUauK0tvrv8CI9DT1
         JyDbnjqWE5oL7xyocdkH9BPe6eTiIIwgSRlsyMeI9x+N8XEIFiZoaNP5VXwCmcY83zQa
         onrbVRGXokGHnsnnAKczRJsCaUz0VBQYp/Ab7RQUxjczUA3Xp+/Czv1irZbA/jwnv6Kl
         uWALy0mZJFkNb2j+SgrpE5gwvtm5dRDZl9ovVKD82ZIiRYqw1o8ei9t/Gjv84e0GGdLh
         KMmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459789; x=1799064589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNCD+8cSh13GnL9ijSMF0a6J3s8d0o9Y49TxoDGPgwo=;
        b=Gb0rPCFNmEdFM2a7hxCzhVUxnb5yOHtmnRu2N8ovC1oxpjKSS+FC1vS2bxF9SOPeLD
         NF0oTob2KOEZ6+19r5XwLV0nfNSTKqpQ32ZHezsvtrKndaaIi1NuwTjRaCjl/TSuDQm3
         DrHaybjBGOBqNdud8HbXSZl9ql7R9cnp3DBfBmPwbJrwee3kCY2wGWAXLHqDtlBbGRAW
         R1vvfVmoVHRcqq51DFugSoyTaSLjvtvarF8oi15nNotHZ5iBHduzDSUxchVVjX0sszzP
         jM/oZNFvxUmngQJXooYIaAR5H+sJggdQTK6903hq7rmgljGhSeFDGhvNVxoSHFXkuw0w
         YHyw==
X-Forwarded-Encrypted: i=1; AL+hErH4ScJUTqlaScbjYDGKK4zf1wUQDNF99QVr35NUimrMu9o3m176EUtiYwfwqCe2JYAFzAUFdg==@lists.linux.dev
X-Gm-Message-State: AB4q+uH+4cgTMyIOXLGlMCSAhLIUZD70JPFQ101PB/bIVRqVgQgRT0bl
	YlUZyb+YtoLIuF5fl8+Beop0sr2El6U1GnHZNuoxN/riRtOgy/JvwwzRQBlRNmTaU8PeHL0falL
	N4eRi5LpFTi1F8DXeXSoekYlRZKSYidivxebn1iaJY5Xcy8Dddk+BMvG7oA==
X-Gm-Gg: AZFdTZcf4OlOWCJACzuiikdeBz/vi0FD/A6gMYdbYh4umh8CB7TmByV72+qm3Pd5Csu
	W+KywUNKDkWQrQFOIijqgIH+KXz49ztwm6EJhxk6jNoHIYAjLedlblFkR4aiXYBq9CBoNdt3JwE
	b2WmZK+NN6082dB5ykZmJLWknzB2geLkDaNEOwrfcMbp+6wKLzMyYm3kVSnPbP0KOKA9mAixjGV
	vfIb5Q1U7iLjptZ7UMvdBzu6Fjqf+zjThtlfG2eYGfH0mwe+H+2nge5R0HS0qc4MrpldnYVUPhi
	6Fl2IDJ2h/KBpjHQtACRoPpfinOaOEUxdhyclMcdkzGE+b3IOw+ji7PAtV8TM3eBy+qfEoHAOVQ
	HDLASsiDl3bE1XaLtxDF3Ktzw6PzdxdnOe0LJxjeh8jmfxXHsg0Z2wt+SDZntwZJBdZKELwSJ35
	9hKtIDgRzyiGo30mL7EFOAdN/kN2BS/5DOsgJ41fwA5bk+bb+QE/yYjH5sfbup5QRuGfQVnPyC
X-Received: by 2002:a17:90a:51e3:b0:3bb:f75e:80af with SMTP id 98e67ed59e1d1-3bbf75e82a5mr8009337a91.52.1798459789100;
        Mon, 28 Dec 2026 04:09:49 -0800 (PST)
X-Received: by 2002:a17:90a:51e3:b0:3bb:f75e:80af with SMTP id 98e67ed59e1d1-3bbf75e82a5mr8009321a91.52.1798459788606;
        Mon, 28 Dec 2026 04:09:48 -0800 (PST)
Received: from [10.50.9.225] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm46880998a91.16.2026.12.28.04.09.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:09:48 -0800 (PST)
Message-ID: <c7e7a6c7-69b3-4e2f-b39c-df5e091acf04@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 17:39:42 +0530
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
Subject: Re: [PATCH] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL
 granule issue
To: Konrad Dybcio <konradybcio@gmail.com>, robin.clark@oss.qualcomm.com,
        will@kernel.org, robin.murphy@arm.com
Cc: joro@8bytes.org, kees+treewide@kernel.org, gregkh@linuxfoundation.org,
        dakr@kernel.org, panchuang@vivo.com, prakash.gupta@oss.qualcomm.com,
        akaieurus@gmail.com, iommu@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
 <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Content-Language: en-US
From: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
In-Reply-To: <31ed6eab-d237-4233-9fb4-5d7a3f2be71c@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0NyBTYWx0ZWRfX2SEvs2B+rXCd
 EuQY8YxI5dvs3PX/M8BbLzAuGg5fm9oItHGZZ0hs+IqNfjv4XnoILqyQFjPbX3i8m1/AmNUYEpZ
 llKYnMla2VNMiIAFvsCUMwdh0Kjag4+gVsDDC2Ph4CNeuHpUCClGNlTqRg9BSHjuS2lKKX/0Mq4
 6M3+Ezq9eZL5CA+9/2UFPZ9UebeUDfu0wSHBoZinkcoEmUdOJOraOCZVKpA3220S+ns9BVU3xZA
 nnNLakXhzzowsB3ms/0D5i2DuHNNmwuLc8PmDdP6nXIKinp+yIcCABjDA+2BlYBkhmVOJTYn2e1
 OFRGFb5apM4HIU0ClORXY/gytBtMkQVWQcXkREqitrq0t3y0xoF5zZ92jhcKJ24t9K5Lmmf1Nwj
 Dkqg6VUgKfsGelBIzkRboTBIQos9h/5cazdVtvUnIkR2LYaWnsxDeG81+NWGWqM2pqhZS89i3Qi
 DYTQx+Ha/igclHKra9Q==
X-Proofpoint-ORIG-GUID: Z6NC7OmvIR6602Yu7OJyISZe73bICDD9
X-Proofpoint-GUID: Z6NC7OmvIR6602Yu7OJyISZe73bICDD9
X-Authority-Analysis: v=2.4 cv=c4Q+0h9l c=1 sm=1 tr=0 ts=6b32518e cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=YoVGwBRP-YAlf7rai8gA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0NyBTYWx0ZWRfX4XDognoi6/lL
 L0+O6EPlDg1RLupUxXD50N/XuFGbi7I+loUwCghHWT+WBvoY9Jn1zoj4xDEhPniR+vL6J+Hbv4I
 AhmLG+NKqjzX3/g2xPvkbW4og8LXplU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280047



On 18/12/2026 17:25, Konrad Dybcio wrote:
> On 11/9/26 11:22 PM, Sibi Sankar wrote:
>> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>>
>> Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only the
>> base-page-size entry at the base IOVA is invalidated, leaving stale
>> TLB entries for the rest of the range.
> 
> [...]
> 
>> +static const char * const qcom_smmu_500_tlbival_errata[] = {
>> +	"qcom,eliza-smmu-500",
>> +	"qcom,glymur-smmu-500",
>> +	"qcom,hawi-smmu-500",
>> +	"qcom,ipq9650-smmu-500",
>> +	"qcom,kaanapali-smmu-500",
>> +	"qcom,maili-smmu-500",
>> +	"qcom,milos-smmu-500",
>> +	"qcom,nord-smmu-500",
>> +	"qcom,sdx75-smmu-500",
>> +	"qcom,shikra-smmu-500",
>> +	"qcom,sm8550-smmu-500",
>> +	"qcom,sm8650-smmu-500",
>> +	"qcom,sm8750-smmu-500",
>> +	"qcom,x1e80100-smmu-500",
>> +	NULL,
>> +};
> 
> It's not inconceivable that this list is mightily incomplete and
> finding out whether a device is affected is difficult, or at least
> very non-obvious..
> 
> Is there a chance we should simply apply this workaround to all
> qcom platforms?

Hey Konrad,

We certainly don't want this to apply to all qcom platforms. This patch
tries to cover all SoCs affected by this errata but It would be missing
SoCs that are yet to be announced and a few IPQ SoCs which I couldn't
identify.

-Sibi


> 
> Konrad

