Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338088;
	b=gpMCRzG1CQvKeRFjyraBJ5bDxKE98ryRlNwgS4zPdSdHQPk1QYvdTnF+2oEqJM8qQ3rs
	 wTgvy8cuYNUTcVxKT2rTJ1zQy3jc1z57v+3nbsaXi3UyEpfB4GzV2sB6xYj0dwb57FEFP
	 PP/OS5YQfh9S5VUbigQoA0f01t0XwhKqjdMbbArGDBfFm0/pv5YrK6ca2SmHdPwx+u/aG
	 MEBWnmkGgpvWUDwomoXo6IwfbfvOBKdcGcgBH8LM2QA3NzF3obiq6aia+sueyiiPz3Tb7
	 P9F5nS9i/1i5hkUhDdeUtQ3wVNm5Aet0ae4LREo6L4d59zcmKJmXRqp1rh4xsHbnk6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338088;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
	b=TftpnnznxOZKWFT0rxTBmAP74jtTjzqcNzD4T6MduFrx4GbJEQeOBeyO415TkoKGhRao
	 ZFTRLb7QjTjbbMGg712v3bZmBIretJI5O8PGEYPXBMXloXULU9Qw22cCiRtAJ/3+SE6uI
	 y8Gttvdh8ELoiR7PCogCxkN7OFeLl+csm0JwEDVOYpaaSduettqGJXYUoQeQShkYpSLnT
	 sQiHL5ttXz18gEx05/uFKZ1LfcE8DrZRNUWTeK9LFFJ2pYUWWFS01JjEajyQkY9gZiUXh
	 9trBHuy+T9L+tpsh/VfVhooj+XGuEcLKDFBR7aDf6EAA7HE7QDdm93AzsZoRWMpxlHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="J/WUKlP2";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4747606A324
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4747606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J/WUKlP2
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8kTZQ4125708
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=T1L42+60CxLy2+dXjz5TriTK
	MXs7H2WRi2rd2Dz69Hs=; b=Y+BaP+Qu0U9wOQEA3FCB06+hrx2TEMDpE0EZ0L3n
	AJylomz/bisp7RMJl47sQBoUUVNaOOJRviiwysdFWQiShoYORTW2RGeXIyKQTYmt
	WSDJn221ZufMnTa70vjXk4Stu2DZ+TsMJp18x6F0dZo83nU1BebYgNlXoy/VflV1
	W/ikzNFFbmROtGxVJEH7Nr1sLYfPgjvmfRNn3wq12T9bZTkTwFHzpKP81FVkevK2
	p+ex6mfoyKvRdWA6Zmu1MDGrJimRQh4VAk8Rm6FvUw/05E6t6fzTZfcJr4Gm22ud
	nM4HJDMXRKcqgYjzu/JO4KWkxj9rKObtwDiSdPEIBlxvcA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2tp6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 12:34:47 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602169ed7bso13583741cf.0
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 04:34:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338086; x=1797942886; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=J/WUKlP280cJdUhEQLfSHBqgpAtF6bFcTyTXf0dR6cE0z3k8ftuhPKseVYo/MgmyDO
         Q4LPRF8oSfVk4FeOarglixKeRuZ63gZg3J3HETJVLV56MBwCxFNizzO5O0NF7ZOjWHpt
         lXndOvRcQmsXOM71oNgfrVKITN18t2pU5MD7EWIs/AEW9fkvW9wJ6xYo2GG12a8dGT0U
         bKr/DdTCUrWSKvJb0KNfyyCcYvuV/Ay2gY1IY+xV+BtWgsmus3y4bArRPKcjqPkakhoa
         3TF12yg/sIxPWQ58/tSknCCKUTRe75ADnsO+OnlQ8lF/GbjYSEkSRq5dmv0rCF0i92Y7
         6TTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338086; x=1797942886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=nPc1/zYPRxBqnJYIYKTd7P2QTO7axozY28wBYIZP0Q8JyRiESzXlE+zUIOjtCjCYQO
         T7q43fOGx8Ph3vuc21giVwS/9fN0hid6QI+a1RZhkl0IC8wBcdNnHA/a+xJVzauZUAsP
         0YNQ1Ip76X3/XJrR/YilMFptFj5KfujmxefzG9ugykTt4RFe1Hv/w8qI5Eq2bFsVTJQC
         RDJfkNGovhQ5jrkFwb+9PnVWQRcBtLHj5dfqRIja9oCG5o3q9WgqWOnZy9F2EDgz9OX6
         dQSneJ2YMhxLmT7EZ2niVcPtbwhnR3QI05LdFV8MufwPUVSAQpE89RyqOdIgrP7+zTow
         On2A==
X-Forwarded-Encrypted: i=1; AL+hErFJ5qhNA0pVKqTXEw//bIjJdK0oVMVOqPtFwFq9SPF/zYdY7fv5kWQYNqfRWpF5s0yhlJksRg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG4W+khqgqv4flY/rO1JCtqMx+KnsmB5NB59iLxwhNALyC5UD/E
	VGnBHUSnim0oc8xtCTJMj/VspByIQIh9CtTm6GiHbo6T6VibUYZIJ6ASY6qTQvUWPHQRYxuIDJW
	+FSLA7E4EgzfeBr/y9Q1s2F0+5NJWdftO/WDghOyxgy026L+sEytAlJ+IaQ==
X-Gm-Gg: AZFdTZdm8X+pXsHZJ6LAD54RMtXIQU+vL5mjQev3VBi3iU8EWSBdOatJsHIognHii3F
	EQ9kCYdZ3KcrCHFhvcxZMfgiX9jm76+UTVd6bTmkPIJ9DcmRhIwnc4fYFN8oiMkCju9mP+SLPE3
	TMXC9ZFjV3fHmWuGSzLaqzZKSD+rCkLvnEHrhKoKnOZOaxGR6irbzJgISb+QKk7fQq3bbiJ3/Dg
	DFvJn85s+di3Ro1hB3g3Vw52nuNRAiAnGHqL6AdLNHjAlN8LjFqjvsE4auMmu8Vb4l/x/UJdf+Q
	kYvze+U/mOPaiTOpaXjNzGarKiQKE9/HPTOFdWdPxQ5TUt1JjrUKINJM0WCtDbhCzNf+05HXxyx
	ze8me/t7aQ2wvaTte1l0qdKGuDZUQV37A9Vzqo0vkzFpqaAiSLtdZCe+L8H58Yo+ksELBTZIy+Q
	==
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37627411cf.54.1797338086056;
        Tue, 15 Dec 2026 04:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37626581cf.54.1797338085400;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm72987875e9.3.2026.12.15.04.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:34:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:34:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Message-ID: <wo4scdztuqmsdrfuiwjkosyxo7jz3pzzg3bkpbt2nqf7f3gemb@kvf7mstd2gkc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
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
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2133e7 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: j5dazY_e92FlHZ8Z0TrJOS5iVHuTPOrH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX8g9KE88jNku/
 9cphdksYL8NH8DT4cyLZlQlzIFUeOUPe7lvH79flaKZ47icURPcpWI7dHrLIa7y6Y2BiLwSKVbE
 EbWFv/0vUK2MzZGMFStghr6XadWIHoENgUv9wAjtHQF01DId5tAoCaaXaeRoSNkOl2jaR0iD7jb
 wTSOqZ5rH422Z3squ7XPHv4kUCB3679juGC2jabFYj3eP+dM40VgvipAu8Jr+gkAUAO2PaZYdwG
 ymIhsAOS+ApIoC2CyNpeTKax/bkayPPHZLSxHf4KPoMOqKkcJs9QCJFHOMnCA5kMlAxJvW0o/7k
 2mGZYW/H6DKKGWXByZ+wookggDmb/VSEKsng8aRqPyIbHsUHscWXm1LRfJUYw/vBTOyFQ+jcSx3
 3kly3dXGK0u9M2LXCZIWnEz/gHM+Np1Ids8NjukHLekAv0lRy1jT7aGuAZr3dMhVeHvtp/5zK3n
 5dlirBPWzJ5qpADZ7MQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXwA2dJJoWFj21
 PV6JXB9L7oPiNcuc+cJswsqydaqVWxQca6M6HEyt/dCTosfwcoMU3p2WSeDFSBa+j2q4vaHhp5e
 UEB/lJewsOPqeKIjABbFOGuSLMNNnTQ=
X-Proofpoint-ORIG-GUID: j5dazY_e92FlHZ8Z0TrJOS5iVHuTPOrH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-10 14:20:49, Stanislav Aleksandrov wrote:
> Add the device tree for the Qualcomm Halliday SoC
> (SXR2250P / Snapdragon XR2+ Gen 2).
> 
> It describes the CPUs with their idle states, cpufreq and OPP tables,
> the GIC and the PDC, the timers, SCM, SMEM, RPMh with its clocks, power
> domains and interconnects, TLMM, GCC, SPMI, the apps SMMU, USB, UFS
> with ICE, TSENS with the thermal zones and the PMU.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
