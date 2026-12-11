Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011787;
	b=Hj15bb2aenZgYfuJTT1yV6XQ+2+p4AKdUK1BaPHJ5PVFawLHrGkexJBV1stg241xjI/W
	 Utvyl32hR38FycOhUz4rbVyfEx0+93W+nj2URn452DKiNkXraM+9CfXKOrZlgf40+hk5l
	 +WNmOLy8F96dIVEQ+bsMONdsma7nFJoqAmNHpreRnCnn1adwE3yMjt5QYO7g/YpGEh01R
	 XJNWnyQp9BikJKIE6/vti7gGs3Cbh7Ges0cm9AvwEVr7n29OtRKv/YVGasgEk2ctiUs/V
	 9IxvGqkRaS3IYKyvJXtN+YtUJQ8My7mDwjsvj9p7cCcPUHHjq6VKYE7HSCrklx8vEug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=;
	b=i5Ad7NQo0aPNb9SXI68tSh0UNc96qGuBzZRQazbDBVqkhTwjowrHZzQadCcIqeT5+Pd0
	 NWPdxiiNv34+jUDN12ShArt2YIaPzKjWD0DmnET9dC9GEhT1kvtU5fzQ+hSbx8BgvyyA8
	 +wchDB0pZx463sAvyJq2nnPh6afkxxv5LAWdJP2VcIUWdLK8FXcTRe4NIttLmy1BAU6bW
	 mZAR7HRvwdgs52hrV34l0gx2h3+zowicmSVKo51iygXvFXe0tcnH6tieiEV3cjs1XnKN3
	 EKJs1BxU5cDn+Ia5Km/ElCnXdz5GcO2Tva6eSxhNXv5J6ghr0Ljv7eciqEhdaXe9VrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Bjd/1y07";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="NKOq/Ai6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C93606A33E
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 17:56:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52C93606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bjd/1y07;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NKOq/Ai6
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGvREa2555230
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 17:56:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=; b=Bjd/1y07oG/o/yfR
	o0d8vnAkNrbgSR8EZtkigHtYqkweKBoPz+skqJG/zbZK8wbuy21XTN+MG8GGP017
	Ka0PgDFxo1Md1KC9juqpdG2DtAS4lQ5VgYCfOHHfSuFqE3eCPTtiwADUOxrKx7QB
	RH1kLK3bI45nLsu6df+Ud4q4n9cDLNVGvhsOzzNqU6T0wOIo87Ri7X9wni+GruhM
	owr9I/vqunwt8Ooohxc1zdI4xKkHW2LmjuEKLd69hPLcqWBTcY0olO5cdE5bi0CV
	/QVz+6rS2cosSwHqnn37gLhu3AwhfV8bvLZINu5wiLlk1Q9yy8TmjrT+4jQ/NEe1
	55596Q==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf2kfe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 17:56:24 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so729209a12.1
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 09:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011784; x=1797616584; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=;
        b=NKOq/Ai6RyLOMTDBXYeQBh/weGMt9zTWmGEoXjgAX7QgsVHZ47E4Q7Zvz9UnESO3zU
         J53vhjo1q/QFTNzXAGuTkT8UiIoCvCDzGQFd9byiyLTh1Wo/cDMHu1tbLOUeMtnnKb4Z
         OVbpGzFVQ0iGRNHBTfH8EA7tALEFlj505GA2/y497zMa1fHWR+AOHGBdcXcZ8rPxF4lK
         3NWHA/9Ck7dx3Ba69iL2pli40pz9vn9KWQuGAFzA9Vqw1a/C9g33xaWKB/YBRrrSSxdV
         P0wshnn4DfLd9Zym/GXcPcAU5A4qkI35hH+g585264paPJrCLLzAKZUnDITjgxt/BzPr
         bDJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011784; x=1797616584;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AJinQEa+eFi3389qas+4kcYJzsn93iwBT9PlxlU09sc=;
        b=N7N0EmZspE1gZ4g+moQTHtRmJmdrapQe8f37IzFtBLk8UdeW7SVyL4DkHd2rQVWRxt
         44vQISRqT0B+3nqtDw5oFS9lrNWy1KIJ/1RP/BvVFs2mdVAF2xPsN8iySwLAHRWV2ZmH
         yCATn25n0aJETWkVDfcrnMGkbLhBuSiQB/m+RHSns72vZZEhs8F7a2O7T7WJ7a4p9FaU
         EaNl/Dp+u5+JkQSGUFRppW+498NczdScx4YReZwoIakH0B5J6/U7tUUWrpH2drbCC3LH
         gG/Djw2a0hteMhIJyw47tlWhmXSwZavf4eae43r/dN2jwCId/tVUsYgUJ/GklEW5wYXp
         AW6Q==
X-Forwarded-Encrypted: i=1; AL+hErGzHSYyepNNXHvBDIjlTKIpm2yMsMh1IyQzIK8MtmvHAkSEG74GCYIz9qk5XT/bLuxN6zHdUw==@lists.linux.dev
X-Gm-Message-State: APuU4Z/h/35lAiaCP/Oon/ZkOJFl+GFEN+1zInW2xBnR+9lyoPSju6pK
	aOvz1C8j5TDzqNbBs7fIbjqA7y67KxIh1mY7zJ/f18JqyTvfaORAxjrUz/8fZEysswEU5k+XrNk
	iVycOcVtJ6DWrOdEnyx9MFkJ6FwshhY5G9cmOXKp7q+Roxz71yFlyvW2XWg==
X-Gm-Gg: AZFdTZdZQR8cLNSNxwMTu6TnboU+5gommwU2XBjd7m6XCXui7TjsawB/CU7YmVonveB
	0ZRSCwkwXtbP6jr3P320CTHwYUgwv5dAXMvrOizjkyN3aNqDt4uUSdxksqH5+pUFXoD1VwdB26r
	WBuEcQc4ZCdyJQDkIllgE2+266h9oJO9pQ+TS3vOPSJkUNLDgXcrALS/1kltkVhW3M3XabG4nef
	/l/YA/SeKz8yFGcOzWu4hy03es5+snXBxwKBHPrSMhrQ16fNHUfNRhWM5KQzqfSM4FCkDKlGxVI
	ZuPSQbK3w/n7f8P+Gt+BMwO/YzeNzQr3GdbsKNureQsDvs7V7VUKv9+oRd/5BG0XzoJfVdHcPsb
	EcWMEtIYYvFUHFa9QetFmsGux6QuCjTWS2VzAP8gmYI3yH+cKWoajYNyePA6OkRB6J7yUkbpGbg
	==
X-Received: by 2002:a05:6a20:7348:b0:3e2:57b7:4d7e with SMTP id adf61e73a8af0-41f2ed7cdd5mr3415870637.10.1797011783606;
        Fri, 11 Dec 2026 09:56:23 -0800 (PST)
X-Received: by 2002:a05:6a20:7348:b0:3e2:57b7:4d7e with SMTP id adf61e73a8af0-41f2ed7cdd5mr3415843637.10.1797011783161;
        Fri, 11 Dec 2026 09:56:23 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c861c8sm1977782a12.18.2026.12.11.09.56.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:56:22 -0800 (PST)
Date: Fri, 11 Dec 2026 09:56:18 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
Cc: linux-coco@lists.linux.dev, Alex Williamson <alex@shazbot.org>,
        Alexey
 Kardashevskiy <aik@amd.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Catalin
 Marinas <catalin.marinas@arm.com>,
        Jacob Pan
 <jacob.pan@linux.microsoft.com>,
        Jason Gunthorpe <jgg@ziepe.ca>, Joerg
 Roedel <joro@8bytes.org>,
        Jonathan Cameron <jic23@kernel.org>,
        Jonathan
 Hunter <jonathanh@nvidia.com>,
        Kevin Tian <kevin.tian@intel.com>, Krishna
 Reddy <vdumpa@nvidia.com>,
        Lukas Wunner <lukas@wunner.de>, Nicolin Chen
 <nicolinc@nvidia.com>,
        Robin Murphy <robin.murphy@arm.com>,
        Samuel Ortiz
 <sameo@rivosinc.com>,
        Shameer Kolothum
 <shameerali.kolothum.thodi@huawei.com>,
        Steven Price
 <steven.price@arm.com>,
        Suravee Suthikulpanit
 <suravee.suthikulpanit@amd.com>,
        Suzuki K Poulose <suzuki.poulose@arm.com>,
        Thierry Reding <thierry.reding@kernel.org>,
        Vasant Hegde
 <vasant.hegde@amd.com>, Will Deacon <will@kernel.org>,
        Xu Yilun
 <yilun.xu@linux.intel.com>,
        Ashish Kalra <ashish.kalra@amd.com>,
        Herbert Xu
 <herbert@gondor.apana.org.au>,
        Jonathan Cameron
 <jonathan.cameron@huawei.com>,
        Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-pci@vger.kernel.org, linux-tegra@vger.kernel.org,
        patches@lists.linux.dev
Subject: Re: [PATCH v10 15/18] iommufd/viommu: Allow PCI TSM backends to
 provide vIOMMU operations
Message-ID: <20261211095618.00004c54@oss.qualcomm.com>
In-Reply-To: <20261125081121.379481-16-aneesh.kumar@kernel.org>
References: <20261125081121.379481-1-aneesh.kumar@kernel.org>
	<20261125081121.379481-16-aneesh.kumar@kernel.org>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfX7281UlDHFm/p
 z1mtyuuIrUU8/EpwaZmMOT3ApKtjjUzShfU2rQNp0UtZWdAOskuWV7I/odE63Z/MIPzq/4GLzpU
 ifsQmcpobMR7yVb3FBTLRvF0iDn/cWs=
X-Proofpoint-ORIG-GUID: nhd96cd5vuBJk9_6aa-lB0nnqnLcxbaa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MSBTYWx0ZWRfX7e8qt6eNinzJ
 YJY5SSr/G6GOdtTWZ7GKKMfFlubtcY8HZTrhUwOOi/Zu3CuyvTsW8cecZnLHfTV8tTcQeOt2XxQ
 Fq5AUzOPy0CcBuprp0xlMvcksWRm1QW+NxpO452sJfGRcJ0Brc0KtPmsi4+hhgPlR++JYD7fFy1
 2tg1+xStIupQ8WLCWdKk8C4kAe18pQTM+Lxe1bI/jJk8uvaj+NK62L1PwRMvB1/gY1NL4yKSPaH
 +yM2om5SdW8jg3KKvlDTgZllQuIm4Oc1rZxAWeMEY40P3q1YPcjAhaKrzEcO5j2zaKYFgfu09oZ
 eo8euvcIsAlwrZ75hlyO1gLrJvn7u1PBXmQA7s+mnkajIS58KGj5RI506v6LmL7uLhsApLfHYz9
 hW+bnvdQeSUkgnH1HkK2aHfxwzpBwUlwfBQEUeh9MNbbrLGrqhC87urYdOmGzBdzSFKdMcFYXIq
 bzNjFZTahtOe70VjQYQ==
X-Proofpoint-GUID: nhd96cd5vuBJk9_6aa-lB0nnqnLcxbaa
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c3948 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=9jRdOu3wAAAA:8 a=QyXUC8HyAAAA:8 a=tA7aZXjiAAAA:8
 a=7CQSdrXTAAAA:8 a=1XWaLZrsAAAA:8 a=zd2uoN0lAAAA:8 a=n0ght_q2_fD7uda0F_AA:9
 a=CjuIK1q_8ugA:10 a=bFCP_H2QrGi7Okbo017w:22 a=ZE6KLimJVUuLrTuGpvhn:22
 a=kIIFJ0VLUOy1gFZzwZHL:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110071

On Wed, 25 Nov 2026 13:41:18 +0530
"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org> wrote:

> Allow VIOMMU_ALLOC to use the TSM lookup helpers and query its vIOMMU
> operations before falling back to the physical IOMMU driver.
> 
> Add the PCI TSM viommu_get_ops callback and tsm_viommu_get_ops() helper
> to query operations for a requested vIOMMU type.
> 
> Add a TSM backing tag and store iommu_dev and tsm_dev in a union.
> 
> Cc: Jason Gunthorpe <jgg@ziepe.ca>
> Cc: Kevin Tian <kevin.tian@intel.com>
> Cc: Joerg Roedel <joro@8bytes.org>
> Cc: Will Deacon <will@kernel.org>
> Cc: Robin Murphy <robin.murphy@arm.com>
> Cc: Bjorn Helgaas <bhelgaas@google.com>
> Cc: Alexey Kardashevskiy <aik@amd.com>
> Cc: Lukas Wunner <lukas@wunner.de>
> Cc: Xu Yilun <yilun.xu@linux.intel.com>
> Cc: iommu@lists.linux.dev
> Cc: linux-pci@vger.kernel.org
> Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
> ---
>  drivers/iommu/iommufd/viommu.c | 60 +++++++++++++++++++++++++---------
>  drivers/virt/coco/tsm-core.c   | 11 +++++++
>  include/linux/iommufd.h        |  8 ++++-
>  include/linux/pci-tsm.h        | 11 +++++++
>  include/linux/tsm.h            | 11 +++++++
>  5 files changed, 84 insertions(+), 17 deletions(-)
> 
> diff --git a/drivers/iommu/iommufd/viommu.c b/drivers/iommu/iommufd/viommu.c
> index dab499d24c45..909ef86f39a9 100644
> --- a/drivers/iommu/iommufd/viommu.c
> +++ b/drivers/iommu/iommufd/viommu.c
> @@ -15,6 +15,10 @@ void iommufd_viommu_destroy(struct iommufd_object *obj)
>  
>  	if (viommu->ops && viommu->ops->destroy)
>  		viommu->ops->destroy(viommu);
> +
> +	if (viommu->backing == IOMMUFD_VIOMMU_BACKING_TSM)
> +		tsm_put_device(viommu->tsm_dev);
> +
>  	refcount_dec(&viommu->hwpt->common.obj.users);
>  	if (viommu->kvm_file)
>  		fput(viommu->kvm_file);
> @@ -32,7 +36,7 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>  	struct iommufd_hwpt_paging *hwpt_paging;
>  	struct iommufd_viommu *viommu;
>  	struct iommufd_device *idev;
> -	struct iommu_device *iommu_dev;
> +	struct iommu_device *iommu_dev = NULL;
>  	const struct iommufd_viommu_ops *ops;
>  	size_t viommu_size;
>  	int rc;
> @@ -44,20 +48,38 @@ int iommufd_viommu_alloc_ioctl(struct iommufd_ucmd *ucmd)
>  	if (IS_ERR(idev))
>  		return PTR_ERR(idev);
>  
> -	iommu_dev = iommufd_device_get_iommu_dev(idev);
> -	if (!iommu_dev) {
> -		rc = -EOPNOTSUPP;
> +	struct tsm_dev *tsm_dev __free(tsm_put_device) = tsm_get_device(idev->dev);
> +	if (IS_ERR(tsm_dev)) {
> +		rc = PTR_ERR(tsm_dev);
>  		goto out_put_idev;
>  	}
> -	if (!iommu_dev->ops->get_viommu_ops) {
> -		rc = -EOPNOTSUPP;
> +
> +	if (tsm_dev)
> +		ops = tsm_viommu_get_ops(tsm_dev, idev->dev, cmd->type);
> +	else
> +		ops = NULL;
> +
> +	if (IS_ERR(ops)) {

I haven't checked if this changes in later patches but if not, shift
this in to the if (tsm_ev) branch, and the else becomes the if (!ops)
path below.  Simpler code flow I think.

> +		rc = PTR_ERR(ops);
>  		goto out_put_idev;
>  	}
> -	ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +
>  	if (!ops) {
> -		rc = -EOPNOTSUPP;
> -		goto out_put_idev;
> +		tsm_put_device(no_free_ptr(tsm_dev));
> +
> +		iommu_dev = iommufd_device_get_iommu_dev(idev);
> +		if (!iommu_dev || !iommu_dev->ops->get_viommu_ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
> +
> +		ops = iommu_dev->ops->get_viommu_ops(idev->dev, cmd->type);
> +		if (!ops) {
> +			rc = -EOPNOTSUPP;
> +			goto out_put_idev;
> +		}
>  	}
> +


