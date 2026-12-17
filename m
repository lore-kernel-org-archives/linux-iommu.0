Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504745;
	b=uSLgCSW4RmoJfe9Cy25d++YRSbnqeK5jBzvBCoyXmiktH+GVZvlpk2jrIMlUP1CalOS4
	 CYn6JDJgw+26+tekrhPEsuOD2K/35LhvRkcjh9nrKEGyjeBzogGAra8sA8cbHbkVfIfV7
	 341DfnauNK/WBCDo/W335d+ykuTaHyv70vIW4OPmCN0el4BWuQ7g1E1GN2VgsvMbeDq+R
	 XXGT7QA43XjMMzMR0SKhIkbQgzoyd4+02Ug3jK2Rt3pTKgmhJDs8QyqFrcIty3Zhi90zk
	 duin2K061t1uxrFLV/SRvLu83o3+gAGa1UkAjcxo+ljQuKSQ4V3trRJO0uOeo7DZkqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=;
	b=R5dzku8Uga8whbq9pDTLF4faXbw8vZQypnKiPKWflZsifzwCjWnOzaoCjChCN0uwtVPb
	 UfdKPFQPQyLpZIZtvFLGnOkca8huwIkgn0A7/GZVfS8UTtiqJ0sRmbD+PPMnBGBMT/TNG
	 6VsWLJTTvkgbgCJtWynxr58L8RD+M1U3Zf5i41MrASEQTrOCSS5xpbzjKSrjiA8H2gNZu
	 g5W5TYOopshdEQpSA1VHAX0/bEv97nYSSHedyH1wwIBhy3hIKNrpp5XjgFjcSBIGmEVz/
	 hMQUya+uhIEX/1LQ/BpJFsULhTWyhUzeakLjD2KdqeHX1lR7zYb5lnpAS2YASYnNiQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bXM1AGdj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4hwySRj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8CF606A329
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 10:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C8CF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bXM1AGdj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S4hwySRj
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHAooXs3381408
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 10:52:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=; b=bXM1AGdjIpi+OJE7
	BGGs/rCghTLRx0RAYCqU145RE4tpz4m0PFU15oX04z1mj568Nco3/HKhGg2gLMSI
	SufkyHNmn2EWQb6pRplGy5MI5HKNyXyB2Mco3Vq03gsjK7lPk3s4hsirQA5cxSAJ
	bzuwWwjl6+w0cvDNfwNcALqIeOAWy1zmagTjFEGnqMr2wXYf+ALnfp5GPIfqLX4z
	etaRZeKb9oSDRMNZRznSBNj3IBhvwhswjo0ppV6N58Xw+3VPXIm1kKlw5suSDJyS
	vBsIk99PCbEGZyXU7dgvGOeZ1NZE4w1RfZrKl332oLk3FiTksvEJ2nxP+q0pIU8y
	0W+QaQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghr67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 10:52:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b08c7a969so18314385a.3
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 02:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797504742; x=1798109542; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=;
        b=S4hwySRjxDNU62QIXPmYFrpOgVKNiFc+/wt+6emtjhlJUvbXlRQMB3S3xpBAR/AbRl
         P5oTrzeAWoeITqf/OpM7XOgU0iCvTxE+EalL1Ef3awkVEM2c3zGnu0LxBsvqTd/tHP3z
         XuZq86cqumD3NODYvpF7Xtyflm4jYN+XbRBL+4DneDWqNltyGy7uGH5jSmlsojjswACf
         uouJ/5u3T6ydbj8yH9LmfU1mD+FsamS54BbsbdbG704fe3wRVElzMtUspMQZOYVbHp94
         HL+EPBcwnXtkU00GO2JeVhRLvTK7Zpw+rmUtxamQc+L2uF2eaLAdRs3rKLqaJqsvDVhc
         0A7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504742; x=1798109542;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KqA5t6u5MNjKcFhlzVD4VUrWiY0VACrojbmwNjiJZXs=;
        b=UapFlb1HXekpHvAdDBADJF3gz0pIbrvjbJ7N6co0X2Hc2+bAdhPBsbOnpMxbAN9Bh+
         GpuHlOJt880gh1zSkiAI7TzZCgWpQq0XP/xr9RpW3w3OVblE7EcvVcddV6eCGjMlzMls
         reqJif4DR/sNFvG3SP7IPBAHJ3+LWG3wUk8FVuTLgqTuGxOBz4O1oy6GJVGIZ1Lz31iW
         KfJG32PKOWK5iAikJMEfsEVq0Sfjltla2Bpt+yqTa28O/zkcVmJwJH9zRCuO2ujhjluA
         PFjCb6M24sWU4+LiI43eV5A/zi9ppYBvVspMIFSCGmi9guCxS075wVb03ItWCiR/NWq/
         x72w==
X-Forwarded-Encrypted: i=1; AL+hErHqBlqtWkQ4zqcabYzyR2DA6aEjjVsmF6CkJWTgmLgz4Y+wxEdlddJ+XIVnqekrL2+gpz9dow==@lists.linux.dev
X-Gm-Message-State: AB4q+uEBMx56uv5fS9Q80Ec/LpU3E3mRmB5G9GgIBMRTbepERz780hKU
	KmYMI0DQNDx2p9velrnPnAkRDx4l39vyagSfCmT7OB6leIyhq53BNNR6oh8/ZBMmkgOWDc1bNmT
	rbCjya/NAyx4i7M7Fv77bC4BVztwHfcSk8EDzySZeKTKbSv2jFXiRLiRU+Q==
X-Gm-Gg: AZFdTZcI1mBx/Nn2OdxH26NdLo4H/v3V5fb3ceadnqAoeRWxp0mto/5MzTkZwTOjEnv
	B/xu1HJNSXO+LQ3jmJ2vB/JbNWtbddP3cr1ODSLDt4GxpBYyUs9ZjCw7fZ5QjxaJNSzxYEzJlbH
	iZt6slWoSKaqQfmJzZM29efM+fHG0sbCJqCzD6ZSHldvOLLPLQ8XJ4Vl1GIZ2o2q6VpBsIcEv+n
	dCLGcPCK5ZtzU3YSdPAiG2dJ0HJ+QyohzAN5yPpvovvrxKCdgn0EylsMfpnS6QaPqyE8Lk7xdMR
	YoxwY9jdRmDQb0zkVuaDxSyp99ZcQeHJceGF4ngtRwJ+DiYLQ0AoFCUHiXmw43XsUkwkjPfx5z3
	9vi45iK5uKVVkDK+4kdO6ZyKWNg8ENLMZ1+o50hvc73encVYi7iOvpziiDrRZSzQlKxPjnUxu5B
	hBKZBsvA==
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr183114085a.4.1797504742167;
        Thu, 17 Dec 2026 02:52:22 -0800 (PST)
X-Received: by 2002:a05:620a:8fc6:b0:94b:7909:b201 with SMTP id af79cd13be357-94f123e2c95mr183111685a.4.1797504741719;
        Thu, 17 Dec 2026 02:52:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf205sm157514666b.55.2026.12.17.02.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:52:20 -0800 (PST)
Message-ID: <ab5d6e55-ddb6-4c30-8078-9e3275ace3d9@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:52:18 +0100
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
Subject: Re: [PATCH] iommu/qcom: Undo the programmed contexts when domain init
 fails
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        robin.clark@oss.qualcomm.com, will@kernel.org
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, rajendra.nayak@oss.qualcomm.com,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: PhAjxuOfxLc4bF-7d7S0oOcYj7Lthq8K
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXyri0k6pCLdfs
 AFGNX0uFr6kCzvfS/3Ze62pTlzdLNe+DQ8iSZGIAlBJEi2W00ukuaQ98zP0r2CkHpg5FtrYO/jW
 GYK6QbvajOg8Two9B/DHF4k7nES8Cj0pW30+3y11D4ZhIFely8sWKFkxGLn/5pxroBsYV+qQwWt
 v73qTvRyyxvkNGLu/CbdFWGUkAp2fAorCUAcl1Y3OYLPhLd2C0XV/hzVZQdsW7BkfO70kez7fpP
 eArEEh+SZIR0EZpsy7V1Tf/NmfH/+UsDJOAr43yxlg3FQ2t/nMLfHK0KWCyN0G4cH4xWN4375c4
 1+xvjraxARIPkjaFQod8EXyaWINnuNhSXJ+l1dNteivIPEYPhU3kuc+8R1bCvJ2tVknDAZsyaG9
 AQRX5OI+GSxWKLkbp+Z73RhTSLe2OvA0R59tXCradePZKmQvKHCpzGW8ctCkIql00Et5j2pOirF
 mex5J0HpT3n5PCblmMw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX0U7mq9G+TjOa
 Ao4IocDmWKjYG9/ENoN3xKp8C8BsHMxnV4Sacb5Uf0s4XODK3jSAVoq84ZWVRxF/wZ+cjSXtlRk
 Sar3yCUukSdnZPhmdmYT6fgh3jGNctc=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23bee6 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=_2I056POfhFqIFb3TY8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: PhAjxuOfxLc4bF-7d7S0oOcYj7Lthq8K
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

On 12/17/26 11:37 AM, Gopikrishna Garmidi wrote:
> qcom_iommu_init_domain() enables the domain's context banks one by one.
> If qcom_scm_restore_sec_cfg() fails for a later context, the error path
> frees the page tables and clears qcom_domain->iommu, but the earlier
> contexts are left enabled with TTBR0 pointing at the freed tables and
> with ctx->domain still set. The hardware can then walk freed memory,
> and a later attach sees a stale ctx->domain.
> 
> Disable the contexts that were already programmed and clear their
> domain pointer before freeing the page tables.
> 
> Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
> Found by reading the code with the help of an LLM.
> 
>  drivers/iommu/arm/arm-smmu/qcom_iommu.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> index e5af6de4bda4..4652029e75a3 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> @@ -257,7 +257,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>  			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
>  			if (ret) {
>  				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
> -				goto out_clear_iommu;
> +				goto out_unwind_ctx;
>  			}
>  			ctx->secure_init = true;
>  		}
> @@ -313,6 +313,15 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
>  	mutex_unlock(&qcom_domain->init_mutex);
>  
>  	return 0;
> +out_unwind_ctx:
> +	while (i--) {
> +		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
> +
> +		if (!ctx->secured_ctx)
> +			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
> +		ctx->domain = NULL;
> +	}
> +	free_io_pgtable_ops(pgtbl_ops);

https://sashiko.dev/#/patchset/20261217103757.3764736-1-gopikrishna.garmidi%40oss.qualcomm.com

Konrad
