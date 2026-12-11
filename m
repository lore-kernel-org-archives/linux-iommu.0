Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004264;
	b=Tup7rupmt9GzsmSkyONCRBw9neCiVwsrE8QM65ss5VYxRn8B93LL2OWL3giN4Yl1Q4EI
	 OJSRnvBrfQXIhpx3/FjSVerKgLliApcueGSHKmjuG4aw05qGYXv47BWcssu9fXaM+jUin
	 IxcS56s5RoaSqkfIzCU7EPvkTU5Nvgg63wHNLNvrBzfEL5/u5qUANpJzifY6ultOj7gG9
	 D/w1A8mMzGVlZjC+1qRAEeDpG+an7+upvP6v4hnIxbUub9T0BWhklRE7rfNxDxnd44yDt
	 QUTRhGo9BEx/xGauFcYxDd2Lk63v0TTktFc5ITRtBf1HzOyNRwO0w/AfmztdLzLrBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004264;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=r0puiSo5sBfPBxvA0jbfzTvWMRfQpF09jwphIc1PWhU=;
	b=3BzX0/Q5OY+V045DpANF5ERIhNXOu85N09cyTQlS6I/Uc7ZfrY5zxHBYaiWWWl8DCsQ+
	 rfTcytKLObFLkokFgwE8clkQMTtjvOZIHy69/ag7odACzLyHiiJQa+2ohgcfeocIU4pyQ
	 r1XU2Wom/pZBp59iV9mRIM5HV/8U538ShkAw8AcztTmUeQlE1HKuqT1gfHAq/eikSq15f
	 yX+/TvZKm36TcDwvLG4Ui61LI3QfIZgMTND1K0W8vbBaR9i72SHHvI9YNcXoxzXCLboc9
	 k37ZVmv2XGmdrEtrj0mAZDJ6jcD4OJWIFGZcijFhJBwp2aw5ddkr7AHcv/khOw23uZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Tzoyo7a8;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39633606A325
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 15:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39633606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Tzoyo7a8
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B7007143D;
	Fri, 11 Dec 2026 07:51:00 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A8F8D3F7B4;
	Fri, 11 Dec 2026 07:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004263; bh=XaSlHBvu1K43fibq/xuazWB4wFCGuVM1eO5nHxOiZPA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Tzoyo7a8KZ0/ljya8QFujz4ttYbG2mb/E8XfT2RMNUUlJ3H9M3492k7P/cxOXq2rB
	 R3AZddKFyfKFMENDFE+4hAZsVYjJRT6oFWmr+BKb2DVKvBCpAY7uxNR1/CkbbQbuwE
	 5/ZXYsrYrBKBMSLArSGXtdZCrm2vvNr+49FSuhNY=
Message-ID: <21ace9d0-c23a-4a6f-95e3-aa2ba8d1965b@arm.com>
Date: Fri, 11 Dec 2026 15:50:47 +0000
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
Subject: Re: [PATCH v2 1/2] iommu/arm-smmu-qcom: Program the GPU PRR again
 after a reset
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, Abhinav Kumar
 <abhinav.kumar@linux.dev>, Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Will Deacon <will@kernel.org>, "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org
References: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
 <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-1-8926bd171780@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 10/12/2026 3:30 pm, Abel Vesa wrote:
[...]
> +static void qcom_adreno_smmu_set_prr_bit(const void *cookie, bool set)
> +{
> +	struct arm_smmu_domain *smmu_domain = (void *)cookie;
> +	struct arm_smmu_device *smmu = smmu_domain->smmu;
> +	struct arm_smmu_cfg *cfg = &smmu_domain->cfg;
> +	struct qcom_smmu *qsmmu = to_qcom_smmu(smmu);
> +	int ret;
> +
> +	ret = pm_runtime_resume_and_get(smmu->dev);

Oh, and I guess you could also change this to get_if_active, as there 
would now clearly be no need to wake the SMMU up just for some register 
writes that will be done by the next resume anyway.

Cheers,
Robin.

> +	if (ret < 0) {
> +		dev_err(smmu->dev, "failed to get runtime PM: %d\n", ret);
> +		return;
> +	}
> +
> +	qsmmu->prr_cbndx = set ? cfg->cbndx : -1;
> +	qcom_adreno_smmu_write_prr_bit(smmu, cfg->cbndx, set);
> +	pm_runtime_put_autosuspend(smmu->dev);
> +}
