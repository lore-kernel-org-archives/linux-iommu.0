Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503905;
	b=4sNgceouLjJ8+eX14P5Qq1kE5XzE4rIUvYd8hUsSgDL2hIj/zs4NF3myGvl/VI9Ml1dk
	 0tmSIDS0EMZGZwazyin2uqK836qntmcWjUxvl5xItU6SZQp7yzTwmq1sH93LzR+iA9wyO
	 50uehZtK6VZh9PLVCnbFLzAJmQ8KmkeijEnBTHhNVp1bcS6l2yKvSzE2AbUE7C8OI/WPA
	 lDkNTa4UIzE8CiyslK5O2OBMtGhIvZUH6NLGo6zBawNEpNaxHizZfQLLwEwgdzWzKRK9r
	 T3nAJEe/0OT5iSKa0OgXSjM/RmRypnYf+O64YuUrqMFZ5KgF9oSOZ2dn7X8Ko2L029Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503905;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=;
	b=JRyUiD7UdvO91vDwTgmjAIw7kPR+8pyfLL2WbLS0/tOiwteo1U60LAaUa/ef9/bIZ4cr
	 qLBadbS5kJ/yW4tTi7BmPtAWHIqX1gfrhznngveKVYHMX277rATC27rwaeLDrhbnbcv2a
	 XwmOJgqz8jUrfC5xVbKt9+HOOz9n/3Y1E6NeNEe7A4vo7FVpNMdM0lUemQV+uGsGSpwi5
	 bSNLItlnxQoU4/AXTT93XzBKYO7PaBbRTmZZCjSFr6O4cVkqzpVhvbatr/yVVFpGDLnAo
	 duQwK9NkgKXDHunWzUBxnwa0JlyuaEmuKEZsgC5gjJqgZLieCsTgg48CdvMUhJqll/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm55Ix57;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJ3aNLwT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98002606A329
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 10:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98002606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm55Ix57;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JJ3aNLwT
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9ANqv1013561
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 10:38:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqM
	zTJXae4Y=; b=Tm55Ix571SEm7/XfB7NsTZR5WTuSCWk7ZDlw1IY6A8+9eZmDyzy
	iU9K5qTaeru9jN3Z9JAy/3V1X5vtgW5OEysCx+OyAuOksAmsbFwU1/440C+T4Vy5
	MhScgx30dt8nRf/5ORfXBwc0USgljLVKz2ZCQvLEYOmUc1fuYmVdG09P1dDYbnyL
	bTTOsJlhmfza9D4StcAPeWjT3IKhGhnn8cPpywYAyjCTLWoPZ4aYuvcLoOPmSh0g
	noJFdd57EqY+rOs5dbxJbCVOMfMJehv2ZYfNf6lHtWjdOxurgt6+QGzYI+ldk8mJ
	vxvWDhnoKdWXE4sKz2HgSE+iItwLmMPrtsw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcvegaqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 10:38:23 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so861195eec.0
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 02:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503903; x=1798108703; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=;
        b=JJ3aNLwTstFHE9tk4GUcWRyq/Lyf33MYfTY5a2OtMGnkLUXzdKhxuApG+aU9dEQFp3
         yZ7IWSC6L03SSjGLZzjgsEz0WLZer5rRo7sAUzsLjGNskEMUVjUzoa1vM5hL7rgHtPlG
         H0Fc2Nba435BLOjXP+BICFCQvVAeWHg1nCGXWZ55hIeVkLB6vNN4YUJSVVqaSWgIThy2
         DvAu0cTLfnLMHySP0R5JNFUOSaH2rxUaZDqk//zE8vEn2sw2gd8RZEkDOJAB/SmiCQze
         qEPiFv7iOvtBmP8KynjPJ/cSMSJhZvlydiZMgI5Rxd0w33Vljx7siP2jT/9Tr473tNDO
         3UPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503903; x=1798108703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=szUYl2W5ajrXu7dnieLPJRz+l0Z61kVWUqMzTJXae4Y=;
        b=EsAKMfPoQ2iwNPyzQT8H6fp1Uk2X255x9dxFtTGUGawvT2OzHtfjP1NpNUmDMzcxxT
         oFQEbMcQa2RFkhkNjKPVCy0SVmv8iRyTe3gMB2BYm2HobCB965Brvt1djXtbnpamL1P/
         Zkm0JImyrqHP9kWYh2R/+IOqD/98UowVOj1Pg1zZbq44cXI/WdS9CO81NWOPvlgnZiT2
         KOcEmB/SslwFLemwjO70vT3vqjtdwJvldFfXDJimq1wQQuozFD35HritoFn+bcncpCl3
         a02qBTivbHEtRSW9+J5lU98xd/xOH+tDhReglikA6wmlMpjswnzCk+8Ss/M103aM62Mi
         oXdw==
X-Forwarded-Encrypted: i=1; AL+hErHaioAyOUpqAB75CyuDxZzStg+M3vIxHd7UbUuvc4KOW/0n43M3wJJK9nxC2n3+iOlnzTzdZg==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOW9RRTDNm+bMp76gktp5wMl3aO+zckhTMEYJ4uwGbk19ae4zJ
	1/7jfYdsKk1J0gqVcow/Izr6392WkMzlAHe3d6OTK9USFKVqSdI/PrIMEJlPjcRBFHbRKeoWNyc
	X73XAKynvXQmf8U+8KW6NccymRuQJdsjow6veZmHDTLg+mtLtwrOna0plyQ==
X-Gm-Gg: AZFdTZfSzijVySXaN7jyfM6ThdS8CNOJFpABzsEFhPUBw5kDLashzIhlGccwHTrYPxA
	zINrrU9P1o/iBl8cGpps4SG3waY7bYvGt45iukAYUUWbtYS4JjSMOaRNAzeTCjdFPsRQBX0xb3R
	exrMr2njVdfysaMU7T9n9DT3xTryO7YmghRLqJkiBU2AQw+OAmN+XdCiOmB0r2a8bpKdVn8WoKY
	i1z1F8p6QDWHFVrUcUEQcIhfuH1+YlSO6Dpkpwsq9q8SLCewcJwLnsQ6P4OtCDt0A7eDn9ErwQf
	+imlGnw8GZ+dbZFflBorMvwiB0XPiA+I95NtfALFJVvCj0hQcYlIks0GvCAmlLmaBLPd50SQWcb
	C7bEOjRi6ckcBImUZ5+yHh6XOlLkcSmOndnee6OCnRqLE7kAjwaeKQPcHTOy+P55mtMGjMwqmSi
	7ZUJ2P9I3y22z0yIpL4isCCbfdLT/5gV7OIpuTzbL/z0cO8Tk/
X-Received: by 2002:a05:693c:4512:20b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a726d3865mr1202297eec.31.1797503902885;
        Thu, 17 Dec 2026 02:38:22 -0800 (PST)
X-Received: by 2002:a05:693c:4512:20b0:387:4916:5f2c with SMTP id 5a478bee46e88-38a726d3865mr1202272eec.31.1797503902202;
        Thu, 17 Dec 2026 02:38:22 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm21493606eec.9.2026.12.17.02.38.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:38:21 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, will@kernel.org,
        konrad.dybcio@oss.qualcomm.com
Cc: robin.murphy@arm.com, joro@8bytes.org, jroedel@suse.de,
        sibi.sankar@oss.qualcomm.com, rajendra.nayak@oss.qualcomm.com,
        iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH] iommu/qcom: Undo the programmed contexts when domain init fails
Date: Thu, 17 Dec 2026 02:37:57 -0800
Message-Id: <20261217103757.3764736-1-gopikrishna.garmidi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfXxx/fVwEkxJFz
 IBwykoB/tzwsMg2pkONVq7tIRJrOINZqVIQH9TfIG3NQyf8imnHPjBYZIbTC+TYDl/N5TKp+TCV
 cRgdBLponRJJOntCAwouKqqTGoko5bk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MiBTYWx0ZWRfX4CsaHmNMqqfW
 xDNlhLNR0AJhnvJzv2KLywqnmKEMTs8r4rlC4grB2v/P73bpOHUjyVFGsfFTE77Km2tEbqa4FOP
 3d1WVWTq+Tp5a1PorFnfZft/2iVU407nJZS9eUjYeM/DXGpQyw1BJFkTKmeYlxML8K+1H9Z7z7i
 mBuCbApYbEn/85KDyuIxv1qEhmrLSzSRgnLKYScpVcAYTFmgYHcl3Ey6PjvekNlm6Uovydgp2n3
 OKQsmDia8N8XdceNl0byDTb/mPFztWLdTF//RJT2w5f+6ttpIsQC/tt5EoojspCqb1bVhYRfMgf
 JQDE5Bkg8UYBR+ay86mEgnjf4HIeVqDRpsKZ8rrKYrSuuLOa1ORotvIisgFp730Bd37CRmsuh/g
 9M4995yDfDY6PE0SwvKedwwuRXheMXEArISO4n58OfhvQqUtRSMhbSqi2TRRYnk/IXvOH+ihYA2
 7nwhgfD1WfPAvlJ8Heg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23bb9f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=UxMjNYCKWrB1EWhFOVcA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: JRytjEYQmQUx6iaUtaln_WEez_2eJ69o
X-Proofpoint-ORIG-GUID: JRytjEYQmQUx6iaUtaln_WEez_2eJ69o
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170042

qcom_iommu_init_domain() enables the domain's context banks one by one.
If qcom_scm_restore_sec_cfg() fails for a later context, the error path
frees the page tables and clears qcom_domain->iommu, but the earlier
contexts are left enabled with TTBR0 pointing at the freed tables and
with ctx->domain still set. The hardware can then walk freed memory,
and a later attach sees a stale ctx->domain.

Disable the contexts that were already programmed and clear their
domain pointer before freeing the page tables.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
---
Found by reading the code with the help of an LLM.

 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index e5af6de4bda4..4652029e75a3 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -257,7 +257,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
 			if (ret) {
 				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
+				goto out_unwind_ctx;
 			}
 			ctx->secure_init = true;
 		}
@@ -313,6 +313,15 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
+out_unwind_ctx:
+	while (i--) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->domain = NULL;
+	}
+	free_io_pgtable_ops(pgtbl_ops);
 out_clear_iommu:
 	free_io_pgtable_ops(pgtbl_ops);
 	qcom_domain->iommu = NULL;
-- 
2.34.1

